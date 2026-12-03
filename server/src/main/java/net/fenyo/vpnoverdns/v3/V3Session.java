package net.fenyo.vpnoverdns.v3;

import java.io.ByteArrayOutputStream;
import java.net.InetAddress;
import java.nio.charset.StandardCharsets;
import java.util.ArrayDeque;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ExecutorService;
import java.util.logging.Logger;

import net.fenyo.vpnoverdns.relay.DestinationPolicy;

/**
 * One v3 session: reliable transport (numbered packets, cumulative acks, retransmission on timeout) carrying
 * a byte stream of multiplexing frames [type 1][stream 2][len 2][data]. All methods are called with the
 * session lock held (several DNS workers may serve queries of the same session at once).
 */
final class V3Session {
    private static final Logger log = Logger.getLogger(V3Session.class.getName());
    // retransmission timeout: 2 * smoothed RTT + 50 ms, the RTT being measured between the sending of a packet
    // and its acknowledgment (packets sent once only, Karn's algorithm)
    private static final long RTO_MIN_MS = 150, RTO_MAX_MS = 2000;
    private double srttMs = 300;
    private static final int MAX_STREAMS = 16;
    private static final int MAX_DOWN_BUFFER = 256 * 1024;
    private static final int MAX_FRAME_DATA = 8192;
    private static final int RESPONSE_CACHE = 512;

    final int sid;
    final boolean anonymous;
    final long accountId;
    final String who;                 // for logs: token id or "anonymous"
    final Set<Integer> allowedPorts;
    final boolean ipv6;
    final int enc;
    final int maxSize;
    final long created = System.currentTimeMillis();
    final long expires;               // 0 = never (anonymous sessions: V3_ANONYMOUS_SESSION_SECONDS)
    final long streamLifetimeMs;      // 0 = none (anonymous sessions: each stream is reset after V3_ANONYMOUS_SECONDS)
    long lastUse = created;
    // authentication
    final byte[] kt, nc, ns;
    byte[] key;                       // session key, set once authenticated
    int authAttempts;
    // idempotence: response strings by qid
    private final LinkedHashMap<Integer, byte[]> responses = new LinkedHashMap<>(64, 0.75f, false) {
        @Override
        protected boolean removeEldestEntry(final Map.Entry<Integer, byte[]> e) {
            return size() > RESPONSE_CACHE;
        }
    };
    // upstream
    private int upLast = 0;           // last packet received in sequence
    private final Map<Integer, byte[]> upBuffer = new HashMap<>();
    private final ByteArrayOutputStream muxIn = new ByteArrayOutputStream();
    // downstream
    private int nextDseq = 1;
    private final ArrayDeque<Packet> unacked = new ArrayDeque<>();
    private final ByteQueue muxOut = new ByteQueue();
    // streams
    private final Map<Integer, V3Stream> streams = new HashMap<>();
    long bytesUp, bytesDown;
    long reportedUp, reportedDown;    // part of bytesUp / bytesDown already added to the account usage
    boolean closed;
    // monthly quota of the account (authenticated sessions): last values known, sent to the client in QUOTA frames
    long quotaUsed = -1, quotaLimit = -1;
    long initialUsed, initialLimit;   // from the token lookup, sent once authenticated
    boolean quotaExceeded, quotaWarned;
    // token activity (authenticated sessions only): recorder, id of the session row, number of the last connection
    V3Activity activity;
    String activityId;
    V3Handler.Demo demo;              // demo SSH server of the App Store review (authenticated sessions), or null
    private int connSeq;

    private void record(final net.fenyo.vpnoverdns.db.Database.ActivityEvent e) {
        if (activity != null) activity.add(e);
    }

    private void onClose(final V3Stream s) {
        if (activity == null) return;
        final int seq = s.seq;
        s.onClose = () -> record(new net.fenyo.vpnoverdns.db.Database.ConnClose(activityId, seq, System.currentTimeMillis(), s.bytesOut, s.bytesIn));
    }

    private static final class Packet {
        final int dseq;
        final byte[] data;
        long lastSent;
        int sendCount;
        Packet(final int dseq, final byte[] data) { this.dseq = dseq; this.data = data; }
    }

    V3Session(final int sid, final boolean anonymous, final long accountId, final String who, final Set<Integer> allowedPorts,
              final boolean ipv6, final int enc, final int maxSize, final long lifetimeMs, final long streamLifetimeMs,
              final byte[] kt, final byte[] nc, final byte[] ns) {
        this.sid = sid;
        this.anonymous = anonymous;
        this.accountId = accountId;
        this.who = who;
        this.allowedPorts = allowedPorts;
        this.ipv6 = ipv6;
        this.enc = enc;
        this.maxSize = maxSize;
        this.expires = lifetimeMs > 0 ? created + lifetimeMs : 0;
        this.streamLifetimeMs = streamLifetimeMs;
        this.kt = kt;
        this.nc = nc;
        this.ns = ns;
    }

    /** Resets the streams older than their lifetime (anonymous sessions); the other streams go on. */
    void expireStreams(final long now) {
        if (streamLifetimeMs <= 0 || closed) return;
        for (final Iterator<V3Stream> it = streams.values().iterator(); it.hasNext(); ) {
            final V3Stream st = it.next();
            if (now - st.opened < streamLifetimeMs) continue;
            st.close();
            it.remove();
            frame(V3.F_RST, st.id, new byte[0]);
            log.info("TRACE: v3 stream expired;" + who + ";" + sid + ";" + st.id + ";after " + streamLifetimeMs / 1000 + " s;");
        }
    }

    boolean expired(final long now) {
        return expires != 0 && now >= expires;
    }

    byte[] cached(final int qid) {
        return responses.get(qid);
    }

    void cache(final int qid, final byte[] response) {
        responses.put(qid, response);
    }

    // ------------------------------------------------------------------ transport

    /** Handles the upstream part of a DATA query: acknowledgment and optional packet. */
    void receive(final int ack, final boolean hasPacket, final int seq, final byte[] data, final ExecutorService executor) {
        lastUse = System.currentTimeMillis();
        while (!unacked.isEmpty()) {
            final int d = V3.seqDiff(ack, unacked.peekFirst().dseq);
            if (d < 0 || d >= V3.WINDOW * 4) break;
            final Packet p = unacked.pollFirst();
            if (p.sendCount == 1) srttMs = 0.875 * srttMs + 0.125 * (lastUse - p.lastSent);
        }
        if (!hasPacket) return;
        final int d = V3.seqDiff(seq, upLast);
        if (d <= 0 || d > V3.WINDOW * 2) return;                       // duplicate or out of window
        upBuffer.putIfAbsent(seq, data);
        byte[] next;
        while ((next = upBuffer.remove((upLast + 1) & 0xffff)) != null) {
            upLast = (upLast + 1) & 0xffff;
            bytesUp += next.length;
            muxIn.writeBytes(next);
        }
        parseFrames(executor);
    }

    int upAck() {
        return upLast;
    }

    /**
     * Picks the downstream packet for this response: the oldest unacknowledged packet whose retransmission
     * timer expired and that fits, else a new packet cut from the pending frames, else nothing.
     * @return response body: [dseq 2][ack 2][flags 1][data], the mac is added by the caller
     */
    byte[] nextDown(final int room) {
        pump();
        final long now = System.currentTimeMillis();
        final long rto = Math.max(RTO_MIN_MS, Math.min(RTO_MAX_MS, (long) (2 * srttMs) + 50));
        Packet chosen = null;
        for (final Packet p : unacked) {
            if (now - p.lastSent >= rto && p.data.length <= room) {
                chosen = p;
                break;
            }
        }
        if (chosen == null && unacked.size() < V3.WINDOW && muxOut.size() > 0 && room > 0) {
            chosen = new Packet(nextDseq, muxOut.take(room));
            nextDseq = (nextDseq + 1) & 0xffff;
            unacked.addLast(chosen);
            bytesDown += chosen.data.length;
        }
        final byte[] data = chosen == null ? new byte[0] : chosen.data;
        if (chosen != null) {
            chosen.lastSent = now;
            chosen.sendCount++;
        }
        final byte[] body = new byte[5 + data.length];
        final int dseq = chosen == null ? 0 : chosen.dseq;
        body[0] = (byte) (dseq >> 8);
        body[1] = (byte) dseq;
        body[2] = (byte) (upLast >> 8);
        body[3] = (byte) upLast;
        body[4] = (byte) (chosen == null ? 0 : V3.FLAG_PACKET);
        System.arraycopy(data, 0, body, 5, data.length);
        return body;
    }

    /** Moves data received from the destinations into downstream frames, within the buffer limit. */
    private void pump() {
        for (final Iterator<V3Stream> it = streams.values().iterator(); it.hasNext(); ) {
            final V3Stream s = it.next();
            s.flush();
            if (!s.connected()) {
                if (s.closed()) {
                    frame(V3.F_FIN, s.id, new byte[0]);
                    it.remove();
                }
                continue;
            }
            while (muxOut.size() < MAX_DOWN_BUFFER) {
                final byte[] b = s.read(MAX_FRAME_DATA);
                if (b == null) {
                    frame(V3.F_FIN, s.id, new byte[0]);
                    s.close();
                    it.remove();
                    break;
                }
                if (b.length == 0) break;
                frame(V3.F_DATA, s.id, b);
            }
        }
    }

    private void frame(final int type, final int stream, final byte[] data) {
        final byte[] f = new byte[5 + data.length];
        f[0] = (byte) type;
        f[1] = (byte) (stream >> 8);
        f[2] = (byte) stream;
        f[3] = (byte) (data.length >> 8);
        f[4] = (byte) data.length;
        System.arraycopy(data, 0, f, 5, data.length);
        muxOut.add(f);
    }

    void message(final String text) {
        frame(V3.F_MSG, 0, text.getBytes(StandardCharsets.UTF_8));
    }

    private static String mb(final long bytes) {
        return String.format(java.util.Locale.ROOT, "%.1f MB", bytes / 1e6);
    }

    /**
     * New usage of the account (sessions of the same account share it): QUOTA frame when it changed, a warning
     * at 90 %, and when the quota is reached, every stream is reset and the session ends with a BYE frame
     * (the session keeps answering so that the client gets it).
     */
    void quota(final long used, final long limit) {
        if (closed) return;
        if (used != quotaUsed || limit != quotaLimit) {
            final byte[] d = new byte[16];
            for (int i = 0; i < 8; i++) {
                d[i] = (byte) (used >>> (56 - 8 * i));
                d[8 + i] = (byte) (limit >>> (56 - 8 * i));
            }
            frame(V3.F_QUOTA, 0, d);
        }
        quotaUsed = used;
        quotaLimit = limit;
        if (!quotaWarned && used < limit && used >= limit * 0.9) {
            quotaWarned = true;
            message("90 % of the monthly quota used: " + mb(used) + " of " + mb(limit));
        }
        if (used >= limit && !quotaExceeded) {
            quotaExceeded = true;
            for (final Map.Entry<Integer, V3Stream> e : streams.entrySet()) {
                e.getValue().close();
                frame(V3.F_RST, e.getKey(), new byte[0]);
            }
            streams.clear();
            frame(V3.F_BYE, 0, ("monthly quota exceeded (" + mb(used) + " of " + mb(limit)
                    + "), reset on the 1st of the month; see https://www.vpnoverdns.com").getBytes(StandardCharsets.UTF_8));
            log.info("TRACE: v3 quota exceeded;" + who + ";" + sid + ";used=" + used + ";quota=" + limit + ";");
        }
    }

    // ------------------------------------------------------------------ multiplexing

    private void parseFrames(final ExecutorService executor) {
        final byte[] buf = muxIn.toByteArray();
        int off = 0;
        while (buf.length - off >= 5) {
            final int len = V3.u16(buf, off + 3);
            if (buf.length - off < 5 + len) break;
            final int type = buf[off] & 0xff;
            final int stream = V3.u16(buf, off + 1);
            final byte[] data = java.util.Arrays.copyOfRange(buf, off + 5, off + 5 + len);
            off += 5 + len;
            handleFrame(type, stream, data, executor);
        }
        muxIn.reset();
        muxIn.write(buf, off, buf.length - off);
    }

    private void handleFrame(final int type, final int stream, final byte[] data, final ExecutorService executor) {
        switch (type) {
            case V3.F_OPEN -> open(stream, data, executor);
            case V3.F_DATA -> {
                final V3Stream s = streams.get(stream);
                if (s == null) {
                    frame(V3.F_RST, stream, new byte[0]);
                    return;
                }
                try {
                    s.write(data);
                } catch (final java.io.IOException ex) {
                    s.close();
                    streams.remove(stream);
                    frame(V3.F_RST, stream, new byte[0]);
                }
            }
            case V3.F_FIN -> {
                final V3Stream s = streams.get(stream);
                if (s != null) s.finish();
            }
            case V3.F_RST -> {
                final V3Stream s = streams.remove(stream);
                if (s != null) s.close();
            }
            case V3.F_BYE -> close("client closed the session");
            default -> {
                if (stream != 0) frame(V3.F_RST, stream, new byte[0]); // unknown frame type: refuse this stream
            }
        }
    }

    private void open(final int stream, final byte[] data, final ExecutorService executor) {
        if (stream == 0 || data.length < 3 || streams.containsKey(stream)) {
            openError(stream, V3.OPEN_ERR_DENIED, "invalid OPEN");
            return;
        }
        final int port = V3.u16(data, 0);
        final String host = new String(data, 2, data.length - 2, StandardCharsets.UTF_8);
        final int seq = ++connSeq;
        record(new net.fenyo.vpnoverdns.db.Database.ConnOpen(activityId, seq, who, accountId, stream, host, port, System.currentTimeMillis()));
        String refused = null;
        int code = V3.OPEN_ERR_DENIED;
        if (quotaExceeded) refused = "monthly quota exceeded";
        else if (!allowedPorts.contains(port)) refused = "port " + port + " not allowed";
        else if (streams.size() >= MAX_STREAMS) {
            refused = "too many streams";
            code = V3.OPEN_ERR_LIMIT;
        }
        if (refused != null) {
            record(new net.fenyo.vpnoverdns.db.Database.ConnResult(activityId, seq, null, refused));
            openError(stream, code, refused);
            return;
        }
        // placeholder until the connection is established (keeps the stream id reserved)
        final V3Stream pendingSlot = new V3Stream(stream, null, port);
        pendingSlot.seq = seq;
        onClose(pendingSlot);
        streams.put(stream, pendingSlot);
        log.info("TRACE: v3 OPEN;" + who + ";" + sid + ";" + stream + ";" + host + ";" + port + ";");
        executor.execute(() -> connect(pendingSlot, host, port));
    }

    private void connect(final V3Stream slot, final String host, final int port) {
        InetAddress chosen = null;
        int err = V3.OPEN_ERR_DNS;
        String reason = "can not resolve " + host;
        int destPort = port;
        if (demo != null && host.equalsIgnoreCase(demo.host())) {
            // the only destination on a private network: the demo server, for the review accounts
            if (!anonymous && demo.accounts().contains(accountId)) {
                try {
                    chosen = InetAddress.getByName(demo.targetHost());
                    destPort = demo.targetPort();
                } catch (final java.net.UnknownHostException ex) {
                    reason = "demo server unavailable";
                }
            } else {
                err = V3.OPEN_ERR_DENIED;
                reason = "destination not allowed: " + host;
            }
        } else try {
            final InetAddress[] all = InetAddress.getAllByName(host);
            for (final boolean wantV4 : new boolean[] { true, false }) {
                for (final InetAddress a : all) {
                    if ((a instanceof java.net.Inet4Address) != wantV4) continue;
                    if (!wantV4 && !ipv6) continue;
                    if (DestinationPolicy.isPublic(a)) {
                        chosen = a;
                        break;
                    }
                    err = V3.OPEN_ERR_DENIED;
                    reason = "destination not allowed: " + a.getHostAddress();
                }
                if (chosen != null) break;
            }
        } catch (final java.net.UnknownHostException ex) {
            // err / reason already set
        }
        V3Stream s = null;
        if (chosen != null) {
            s = new V3Stream(slot.id, chosen, destPort);
            try {
                s.connect();
            } catch (final java.io.IOException ex) {
                err = V3.OPEN_ERR_UNREACHABLE;
                reason = chosen.getHostAddress() + ":" + port + ": " + ex.getMessage();
                s = null;
            }
        }
        synchronized (this) {
            if (closed || streams.get(slot.id) != slot) {      // session closed or stream reset meanwhile
                if (s != null) s.close();
                return;
            }
            if (s == null) {
                streams.remove(slot.id);
                record(new net.fenyo.vpnoverdns.db.Database.ConnResult(activityId, slot.seq, null, reason));
                openError(slot.id, err, reason);
                slot.close();
                return;
            }
            s.opened = slot.opened;                            // the lifetime counts from the OPEN
            s.seq = slot.seq;
            onClose(s);
            record(new net.fenyo.vpnoverdns.db.Database.ConnResult(activityId, slot.seq, chosen.getHostAddress(), "OK"));
            streams.put(slot.id, s);
            frame(V3.F_OPEN_OK, slot.id, new byte[0]);
            log.info("TRACE: v3 OPEN_OK;" + who + ";" + sid + ";" + slot.id + ";" + chosen.getHostAddress() + ";" + port + ";");
        }
    }

    private void openError(final int stream, final int code, final String reason) {
        final byte[] r = reason.getBytes(StandardCharsets.UTF_8);
        final byte[] d = new byte[1 + Math.min(r.length, 200)];
        d[0] = (byte) code;
        System.arraycopy(r, 0, d, 1, d.length - 1);
        frame(V3.F_OPEN_ERR, stream, d);
        log.info("TRACE: v3 OPEN_ERR;" + who + ";" + sid + ";" + stream + ";" + reason + ";");
    }

    /** The token was revoked or its account deleted: streams reset, BYE (the session answers until the client gets it). */
    void revoke() {
        if (quotaExceeded || closed) return;
        quotaExceeded = true;                          // refuses new streams
        for (final Map.Entry<Integer, V3Stream> e : streams.entrySet()) {
            e.getValue().close();
            frame(V3.F_RST, e.getKey(), new byte[0]);
        }
        streams.clear();
        frame(V3.F_BYE, 0, "token revoked or account closed; see https://www.vpnoverdns.com".getBytes(StandardCharsets.UTF_8));
        log.info("TRACE: v3 token revoked;" + who + ";" + sid + ";");
        record(new net.fenyo.vpnoverdns.db.Database.SessionEnd(activityId, System.currentTimeMillis(), "token revoked or account closed", bytesUp, bytesDown));
    }

    void close(final String reason) {
        if (closed) return;
        closed = true;
        for (final V3Stream s : streams.values()) s.close();
        streams.clear();
        record(new net.fenyo.vpnoverdns.db.Database.SessionEnd(activityId, System.currentTimeMillis(), reason, bytesUp, bytesDown));
        log.info("TRACE: v3 session closed;" + who + ";" + sid + ";" + reason + ";up=" + bytesUp + ";down=" + bytesDown + ";");
    }

    /** FIFO of bytes, taken in chunks of any size. */
    private static final class ByteQueue {
        private final ArrayDeque<byte[]> chunks = new ArrayDeque<>();
        private int headOff;
        private int size;

        void add(final byte[] b) {
            if (b.length == 0) return;
            chunks.addLast(b);
            size += b.length;
        }

        int size() {
            return size;
        }

        byte[] take(final int max) {
            final int n = Math.min(max, size);
            final byte[] out = new byte[n];
            int pos = 0;
            while (pos < n) {
                final byte[] head = chunks.peekFirst();
                final int k = Math.min(n - pos, head.length - headOff);
                System.arraycopy(head, headOff, out, pos, k);
                pos += k;
                headOff += k;
                if (headOff == head.length) {
                    chunks.pollFirst();
                    headOff = 0;
                }
            }
            size -= n;
            return out;
        }
    }
}
