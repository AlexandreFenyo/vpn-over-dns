package net.fenyo.vpnoverdns.v3;

import java.io.ByteArrayOutputStream;
import java.util.Base64;

import net.fenyo.vpnoverdns.dns.DnsQuery;

/**
 * Builds the DNS answer carrying a v3 response string ([len 2][rcode 1][body]) in the negotiated encoding,
 * and computes how many bytes of response string fit in a message of a given size.
 * <ul>
 * <li>txt-raw: one TXT RR, the string cut in character-strings of up to 255 bytes;</li>
 * <li>txt-b64: same, base64 text;</li>
 * <li>aaaa / a: one RR per 15 / 3 bytes, each prefixed with its index (resolvers may reorder RRs).</li>
 * </ul>
 */
public final class V3Answer {
    private V3Answer() {}

    private static final int RR_OVERHEAD = 12;   // name pointer 2, type 2, class 2, ttl 4, rdlength 2
    private static final int OPT_LEN = 11;

    public static int qtypeFor(final int enc) {
        return switch (enc) {
            case V3.ENC_AAAA -> DnsQuery.TYPE_AAAA;
            case V3.ENC_A -> DnsQuery.TYPE_A;
            default -> DnsQuery.TYPE_TXT;
        };
    }

    /** Encoding to use for this query: the session encoding when it matches the query type. */
    public static int encodingFor(final int qtype, final int sessionEnc) {
        return switch (qtype) {
            case DnsQuery.TYPE_AAAA -> V3.ENC_AAAA;
            case DnsQuery.TYPE_A -> V3.ENC_A;
            default -> sessionEnc == V3.ENC_TXT_RAW ? V3.ENC_TXT_RAW : V3.ENC_TXT_B64;
        };
    }

    /** Largest response string (len + rcode + body) that fits in a message of maxMessage bytes. */
    public static int capacity(final DnsQuery q, final int enc, final int maxMessage) {
        final int room = maxMessage - q.questionEnd - (q.edns ? OPT_LEN : 0);
        return switch (enc) {
            case V3.ENC_TXT_RAW -> Math.max(0, txtChars(room - RR_OVERHEAD));
            case V3.ENC_TXT_B64 -> Math.max(0, txtChars(room - RR_OVERHEAD) / 4 * 3);
            case V3.ENC_AAAA -> Math.min(256, Math.max(0, room) / (RR_OVERHEAD + 16)) * 15;
            default -> Math.min(256, Math.max(0, room) / (RR_OVERHEAD + 4)) * 3;
        };
    }

    /** Characters that fit in a TXT rdata of rdlen bytes (one length byte per 255 characters). */
    private static int txtChars(final int rdlen) {
        if (rdlen <= 1) return 0;
        return Math.min(65000, rdlen - (rdlen + 255) / 256);
    }

    /** Maximum message size for the answer to this query: session limit and what the resolver accepts. */
    public static int maxMessage(final DnsQuery q, final boolean overTcp, final int sessionMax) {
        final int resolver = overTcp ? 65535 : q.edns ? Math.min(q.ednsUdpSize, 1232) : 512;
        return Math.min(sessionMax, resolver);
    }

    public static byte[] build(final DnsQuery q, final int enc, final byte[] payload) {
        final ByteArrayOutputStream rrs = new ByteArrayOutputStream(payload.length * 2 + 64);
        int count = 0;
        final int type = qtypeFor(enc);
        switch (enc) {
            case V3.ENC_TXT_RAW, V3.ENC_TXT_B64 -> {
                final byte[] text = enc == V3.ENC_TXT_RAW ? payload : Base64.getEncoder().encode(payload);
                final ByteArrayOutputStream rdata = new ByteArrayOutputStream(text.length + text.length / 255 + 2);
                for (int off = 0; off < text.length || off == 0; off += 255) {
                    final int n = Math.min(255, text.length - off);
                    rdata.write(n);
                    rdata.write(text, off, n);
                    if (text.length == 0) break;
                }
                rr(rrs, type, rdata.toByteArray());
                count = 1;
            }
            default -> {
                final int chunk = enc == V3.ENC_AAAA ? 15 : 3;
                for (int off = 0, idx = 0; off < payload.length; off += chunk, idx++) {
                    final byte[] rdata = new byte[chunk + 1];
                    rdata[0] = (byte) idx;
                    System.arraycopy(payload, off, rdata, 1, Math.min(chunk, payload.length - off));
                    rr(rrs, type, rdata);
                    count++;
                }
            }
        }
        final ByteArrayOutputStream out = new ByteArrayOutputStream(q.questionEnd + rrs.size() + OPT_LEN);
        out.write(q.data, 0, 2);                                  // id
        out.write(0x84 | (q.data[2] & 0x01));                     // QR, opcode 0, AA, RD copied
        out.write(0);                                             // RA 0, rcode NOERROR
        out.writeBytes(new byte[] { 0, 1, (byte) (count >> 8), (byte) count, 0, 0, 0, (byte) (q.edns ? 1 : 0) });
        out.write(q.data, 12, q.questionEnd - 12);                // question, as received (case kept)
        out.writeBytes(rrs.toByteArray());
        if (q.edns) out.writeBytes(new byte[] { 0, 0, (byte) DnsQuery.TYPE_OPT, 0x04, (byte) 0xd0, 0, 0, 0, 0, 0, 0 });
        return out.toByteArray();
    }

    private static void rr(final ByteArrayOutputStream out, final int type, final byte[] rdata) {
        out.writeBytes(new byte[] { (byte) 0xc0, 0x0c, (byte) (type >> 8), (byte) type, 0, 1, 0, 0, 0, 0,
                (byte) (rdata.length >> 8), (byte) rdata.length });
        out.writeBytes(rdata);
    }

    /** Response string: [len 2][rcode 1][body]. */
    public static byte[] payload(final int rcode, final byte[] body) {
        final int len = 1 + body.length;
        final byte[] out = new byte[2 + len];
        out[0] = (byte) (len >> 8);
        out[1] = (byte) len;
        out[2] = (byte) rcode;
        System.arraycopy(body, 0, out, 3, body.length);
        return out;
    }
}
