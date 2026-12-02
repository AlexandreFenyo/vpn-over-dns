package net.fenyo.vpnoverdns.tunnel;

import java.net.InetAddress;
import java.util.Base64;
import java.util.concurrent.Executor;
import java.util.regex.Pattern;

import net.fenyo.vpnoverdns.dns.DnsQuery;

/**
 * Low-level tunnel protocol on top of DNS queries for {@code <labels>.v<N>.<tunnel domain>}.
 * This is a faithful port of DnsListener.handle() from the original server, so that existing clients
 * keep working: same labels, same error codes ('E' + number), same A / TXT answer encodings.
 */
public final class TunnelHandler {
    private static final Pattern CN = Pattern.compile("^cn-[0-9]{8}$");
    private static final Pattern RN = Pattern.compile("^rn-[0-9]{8}$");
    private static final Pattern SZ = Pattern.compile("^sz-[0-9]{8}$");
    private static final Pattern ID = Pattern.compile("^id-[0-9]{8}$");
    private static final Pattern WR = Pattern.compile("^wr-[0-9]{8}$");
    private static final Pattern BF = Pattern.compile("^bf-([0-9a-f][0-9a-f])+$");
    private static final Pattern CK = Pattern.compile("^ck-[0-9]{8}$");
    private static final Pattern RD = Pattern.compile("^r[dxy]-[0-9]{8}$");
    private static final Pattern LN = Pattern.compile("^ln-[0-9]{3}$");

    private final String tunnelDomain;
    private final MsgStore store;
    private final Msg.Processor processor;
    private final Executor executor;

    private final LegacyActivity activity;

    public TunnelHandler(final String tunnelDomain, final MsgStore store, final Msg.Processor processor, final Executor executor,
                         final LegacyActivity activity) {
        this.activity = activity;
        this.tunnelDomain = tunnelDomain;
        this.store = store;
        this.processor = processor;
        this.executor = executor;
    }

    /** Parsed tunnel name: version label ("v2") and the labels before it, lower-cased. */
    private record Parsed(String version, String[] labels) {
        /** index 0 = label just before the version label (legacy getLabel semantics). */
        String label(final int index) {
            return index > labels.length - 1 ? null : labels[labels.length - index - 1];
        }
    }

    private Parsed parse(final DnsQuery q) {
        final String n = q.qnameLower;
        if (!n.endsWith("." + tunnelDomain)) return null;
        final String rest = n.substring(0, n.length() - tunnelDomain.length() - 1);
        final int dot = rest.lastIndexOf('.');
        if (dot <= 0) return null;
        final String version = rest.substring(dot + 1);
        if (version.length() != 2 || version.charAt(0) != 'v') return null;
        return new Parsed(version, rest.substring(0, dot).split("\\."));
    }

    /** True if this query is a tunnel request (otherwise the static zone answers it, with NODATA). */
    public boolean accepts(final DnsQuery q) {
        return (q.qtype == DnsQuery.TYPE_A || q.qtype == DnsQuery.TYPE_TXT || q.qtype == DnsQuery.TYPE_ANY) && parse(q) != null;
    }

    public byte[] handle(final DnsQuery q, final InetAddress address) throws TunnelException {
        final Parsed p = parse(q);
        if (p == null) throw new TunnelException("not a tunnel query");
        activity.query(address, p.version, LegacyActivity.kind(p.label(0), p.label(1)));
        boolean txt = false;
        boolean txtWithB64 = false;
        byte[] retvalues;

        final String label0 = p.label(0);
        if (label0.equals("id-00000000")) {
            // ping / rtt measure
            final String label1 = p.label(1);
            if (label1 != null && CN.matcher(label1).matches()) {
                final int cnt = Integer.parseInt(label1.substring(3));
                if (cnt > 192) throw new TunnelException("ping request too long");
                retvalues = new byte[cnt];
                for (int i = 0; i < cnt; i++) retvalues[i] = (byte) i;
            } else retvalues = new byte[] { 'E', 1 };

        } else if (label0.equals("id-00000001")) {
            // ticket: book a new message buffer
            final String label1 = p.label(1);
            if (label1 != null && RN.matcher(label1).matches()) {
                final String label2 = p.label(2);
                if (label2 != null && SZ.matcher(label2).matches()) {
                    final int size = Integer.parseInt(label2.substring(3));
                    if (size <= 0 || size > store.maxMessageSize()) retvalues = new byte[] { 'E', 15 };
                    else {
                        final int msgId = store.create(size);
                        if (msgId < 0) retvalues = new byte[] { 'E', 16 };
                        else retvalues = new byte[] { (byte) (msgId >> 16), (byte) (msgId >> 8), (byte) msgId };
                    }
                } else retvalues = new byte[] { 'E', 2 };
            } else retvalues = new byte[] { 'E', 3 };

        } else if (ID.matcher(label0).matches()) {
            final int msgId = Integer.parseInt(label0.substring(3));
            final String label1 = p.label(1);

            if (label1 != null && WR.matcher(label1).matches()) {
                // write: up to three bf- labels (fast protocol), at pos, pos + 30 and pos + 60
                final int pos = Integer.parseInt(label1.substring(3));
                final String label2 = p.label(2);
                if (label2 != null && BF.matcher(label2).matches()) retvalues = write(msgId, pos, label2.substring(3), address);
                else retvalues = new byte[] { 'E', 4 };
                for (int extra = 1; extra <= 2 && retvalues != null; extra++) {
                    final String label = p.label(2 + extra);
                    if (label != null && BF.matcher(label).matches())
                        retvalues = write(msgId, pos + 30 * extra, label.substring(3), address);
                }

            } else if (label1 != null && CK.matcher(label1).matches()) {
                // check: is the reply ready?
                final Msg msg = store.get(msgId);
                if (msg == null) retvalues = new byte[] { 'E', 9 };
                else if (!msg.isProcessed()) retvalues = new byte[] { 'E', 10 };
                else {
                    final int len = msg.outputLength();
                    retvalues = new byte[] { 'L', (byte) (len >> 16), (byte) ((len >> 8) & 255), (byte) (len & 255) };
                }

            } else if (label1 != null && RD.matcher(label1).matches()) {
                // read a part of the compressed reply
                if (label1.startsWith("rx") || label1.startsWith("ry")) txt = true;
                if (label1.startsWith("ry")) txtWithB64 = true;
                final String label2 = p.label(2);
                final int pos = Integer.parseInt(label1.substring(3));
                if (label2 != null && LN.matcher(label2).matches()) {
                    final int size = Integer.parseInt(label2.substring(3));
                    final Msg msg = store.get(msgId);
                    if (msg == null) retvalues = new byte[] { 'E', 11 };
                    else if (!msg.isProcessed()) retvalues = new byte[] { 'E', 12 };
                    else if (p.version.equals("v0") || p.version.equals("v1")) retvalues = msg.read(pos, size);
                    else {
                        final byte[] content = msg.read(pos, size);
                        if (txtWithB64) {
                            final byte[] b64 = Base64.getEncoder().encode(content);
                            retvalues = new byte[b64.length + 1];
                            retvalues[0] = '0';
                            System.arraycopy(b64, 0, retvalues, 1, b64.length);
                        } else {
                            // leading 0 so that the reply can never be mistaken for an 'E' error
                            retvalues = new byte[size + 1];
                            System.arraycopy(content, 0, retvalues, 1, size);
                        }
                    }
                } else retvalues = new byte[] { 'E', 13 };

            } else if (label1 != null && label1.equals("ac")) {
                // acknowledge: the client got the reply
                if (store.get(msgId) == null) retvalues = new byte[] { 'E', 14 };
                else {
                    store.remove(msgId);
                    retvalues = new byte[] { 'E', 0 };
                }

            } else retvalues = new byte[] { 'E', 5 };

        } else retvalues = new byte[] { 'E', 6 };

        if (retvalues == null) retvalues = new byte[] { 'E', 7 };
        return txt ? buildTxt(q, retvalues) : buildA(q, retvalues);
    }

    private byte[] write(final int msgId, final int pos, final String hex, final InetAddress address) throws TunnelException {
        final Msg msg = store.get(msgId);
        if (msg == null) return new byte[] { 'E', 8 };
        return msg.write(pos, hex, address, processor, executor);
    }

    private static void header(final DnsQuery q, final byte[] answer, final int ancount) {
        answer[0] = q.data[0];
        answer[1] = q.data[1];
        answer[2] = (byte) ((q.data[2] | 0x80 /* QR */ | 0x04 /* AA */) & ~0x02 /* TC */);
        answer[3] = 0;
        answer[4] = 0;
        answer[5] = 1;
        answer[6] = (byte) (ancount >> 8);
        answer[7] = (byte) ancount;
        System.arraycopy(q.data, 12, answer, 12, q.questionEnd - 12);
    }

    /** One TXT RR holding the bytes, split in strings of at most 255 bytes. */
    private static byte[] buildTxt(final DnsQuery q, final byte[] retvalues) {
        final int nstrings = 1 + (retvalues.length - 1) / 255;
        final int rdlength = nstrings + retvalues.length;
        final byte[] answer = new byte[q.questionEnd + 12 + rdlength];
        header(q, answer, 1);
        int off = q.questionEnd;
        answer[off++] = (byte) 0xc0; // pointer to the question name
        answer[off++] = 12;
        answer[off++] = 0;
        answer[off++] = 16;          // TXT
        answer[off++] = 0;
        answer[off++] = 1;           // IN
        off += 4;                    // TTL 0
        answer[off++] = (byte) (rdlength >> 8);
        answer[off++] = (byte) rdlength;
        for (int i = 0; i < retvalues.length; i++) {
            if (i % 255 == 0) answer[off++] = (byte) Math.min(255, retvalues.length - i);
            answer[off++] = retvalues[i];
        }
        return answer;
    }

    /**
     * 3 payload bytes per A RR: X.Y.Z.T where the 6 low bits of X are the RR index (resolvers may shuffle
     * RRs) and its 2 high bits the number of valid bytes among Y, Z, T.
     */
    private static byte[] buildA(final DnsQuery q, final byte[] retvalues) throws TunnelException {
        final int nanswers = (retvalues.length + 2) / 3;
        if (nanswers > 64) throw new TunnelException("too many answers (" + nanswers + ")");
        final byte[] answer = new byte[q.questionEnd + 16 * nanswers];
        header(q, answer, nanswers);
        int off = q.questionEnd;
        int idx = 0;
        for (int a = 0; a < nanswers; a++) {
            answer[off++] = (byte) 0xc0;
            answer[off++] = 12;
            answer[off++] = 0;
            answer[off++] = 1;       // A
            answer[off++] = 0;
            answer[off++] = 1;       // IN
            off += 4;                // TTL 0
            answer[off++] = 0;
            answer[off++] = 4;
            final int first = off++;
            int ncar = 0;
            for (int k = 0; k < 3; k++, idx++) {
                if (idx < retvalues.length) {
                    answer[off] = retvalues[idx];
                    ncar++;
                } else answer[off] = (byte) 0xff;
                off++;
            }
            answer[first] = (byte) (a | (ncar << 6));
        }
        return answer;
    }
}
