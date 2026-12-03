package net.fenyo.vpnoverdns.v3;

import java.net.InetAddress;
import java.nio.charset.StandardCharsets;
import java.security.SecureRandom;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ExecutorService;
import java.util.logging.Logger;

import net.fenyo.vpnoverdns.db.Database;
import net.fenyo.vpnoverdns.dns.DnsQuery;

/**
 * Protocol v3 entry point: {@code <data labels>.<header label>.v3.<tunnel domain>}, data and header in base32.
 * Header (13 bytes): sid 3, kind 1, qid 2, seq 2, ack 2, mac 3. Answers carry [len 2][rcode 1][body].
 */
public final class V3Handler {
    private static final Logger log = Logger.getLogger(V3Handler.class.getName());
    private static final long PENDING_AUTH_MS = 30_000;
    private static final long IDLE_MS = 5 * 60_000;
    private static final int MAX_SESSIONS = 2000;
    private static final int MAX_ANON_SESSIONS = 300;

    /**
     * anonymousSeconds: lifetime of each connection (stream) of an anonymous session, from its OPEN (as the 2012
     * server did per connection); anonymousSessionSeconds: lifetime of the anonymous session itself.
     */
    public record Settings(boolean anonymousEnabled, long anonymousSeconds, long anonymousSessionSeconds, boolean ipv6, String motd, Demo demo) {}

    /**
     * Exception to the destination policy for the App Store reviewers: the reserved name {@code host} (no public DNS record)
     * leads to {@code targetHost:targetPort}, a demo SSH server on an internal Docker network, for these accounts only. For
     * every other account the name is refused like any destination that is not allowed.
     */
    public record Demo(String host, String targetHost, int targetPort, Set<Long> accounts) {}

    private final String suffix;
    private final Database db;
    private final ExecutorService executor;
    private final Settings settings;
    private final V3Activity activity;
    private final SecureRandom random = new SecureRandom();
    private final ConcurrentHashMap<Integer, V3Session> sessions = new ConcurrentHashMap<>();
    /** HELLO / ANON answers by client nonce, so that a query repeated by a resolver gets the same session. */
    private final ConcurrentHashMap<String, Integer> byNonce = new ConcurrentHashMap<>();

    public V3Handler(final String tunnelDomain, final Database db, final ExecutorService executor, final Settings settings,
                     final V3Activity activity) {
        this.suffix = ".v3." + tunnelDomain;
        this.db = db;
        this.executor = executor;
        this.settings = settings;
        this.activity = activity;
    }

    public boolean accepts(final DnsQuery q) {
        return q.qnameLower.endsWith(suffix)
                && (q.qtype == DnsQuery.TYPE_TXT || q.qtype == DnsQuery.TYPE_A || q.qtype == DnsQuery.TYPE_AAAA);
    }

    public int sessionCount() {
        return sessions.size();
    }

    /** @return the DNS answer, or null to stay silent (malformed query). */
    public byte[] handle(final DnsQuery q, final InetAddress client, final boolean overTcp) {
        final String labels = q.qnameLower.substring(0, q.qnameLower.length() - suffix.length());
        final int lastDot = labels.lastIndexOf('.');
        final String headerLabel = labels.substring(lastDot + 1);
        final byte[] hdr;
        final byte[] data;
        try {
            hdr = V3.unbase32(headerLabel);
            data = lastDot < 0 ? new byte[0] : V3.unbase32(labels.substring(0, lastDot).replace(".", ""));
        } catch (final IllegalArgumentException ex) {
            return null;
        }
        if (hdr.length != V3.HEADER_LEN) return null;
        final int sid = V3.u24(hdr, 0);
        final int kind = (hdr[3] & 0xf0) >> 4;
        final int flags = hdr[3] & 0x0f;
        final int qid = V3.u16(hdr, 4);

        return switch (kind) {
            case V3.KIND_PROBE -> probe(q, overTcp, data);
            case V3.KIND_HELLO -> hello(q, overTcp, data, client);
            case V3.KIND_ANON -> anon(q, overTcp, data, client);
            case V3.KIND_AUTH -> auth(q, overTcp, sid, qid, data);
            case V3.KIND_DATA -> data(q, overTcp, hdr, sid, flags, qid, data);
            default -> answer(q, overTcp, V3.ENC_TXT_B64, 1232, V3Answer.payload(V3.RC_BAD_REQUEST, new byte[0]));
        };
    }

    private byte[] answer(final DnsQuery q, final boolean overTcp, final int sessionEnc, final int sessionMax, final byte[] payload) {
        final int enc = V3Answer.encodingFor(q.qtype, sessionEnc);
        final int cap = V3Answer.capacity(q, enc, V3Answer.maxMessage(q, overTcp, sessionMax));
        if (payload.length > cap) return V3Answer.build(q, enc, V3Answer.payload(V3.RC_BAD_REQUEST, new byte[0]));
        return V3Answer.build(q, enc, payload);
    }

    // ------------------------------------------------------------------ PROBE

    /** [enc 1][size 2] -> body [count 2][count bytes: i & 0xff], filling a message of `size` bytes. */
    private byte[] probe(final DnsQuery q, final boolean overTcp, final byte[] data) {
        if (data.length < 3) return null;
        final int enc = data[0] & 0xff;
        final int size = Math.max(512, Math.min(1232, V3.u16(data, 1)));
        final int cap = V3Answer.capacity(q, V3Answer.encodingFor(q.qtype, enc), V3Answer.maxMessage(q, overTcp, size));
        final int count = Math.max(0, cap - 3 - 2);
        final byte[] body = new byte[2 + count];
        body[0] = (byte) (count >> 8);
        body[1] = (byte) count;
        for (int i = 0; i < count; i++) body[2 + i] = (byte) i;
        return V3Answer.build(q, V3Answer.encodingFor(q.qtype, enc), V3Answer.payload(V3.RC_OK, body));
    }

    // ------------------------------------------------------------------ session setup

    private int newSid() {
        for (;;) {
            final int sid = 1 + random.nextInt(0xfffffe);
            if (!sessions.containsKey(sid)) return sid;
        }
    }

    /** HELLO: [token id 5][Nc 8][enc 1][max size 2][caps 2][software version] -> [sid 3][Ns 8] */
    private byte[] hello(final DnsQuery q, final boolean overTcp, final byte[] data, final InetAddress client) {
        if (data.length < 18) return null;
        final int enc = data[13] & 0xff;
        final int max = Math.max(512, Math.min(1232, V3.u16(data, 14)));
        if (enc > V3.ENC_A) return answer(q, overTcp, V3.ENC_TXT_B64, 512, V3Answer.payload(V3.RC_BAD_REQUEST, new byte[0]));
        final String tokenId = V3.base32(Arrays.copyOfRange(data, 0, 5));
        final byte[] nc = Arrays.copyOfRange(data, 5, 13);
        final String software = new String(data, 18, data.length - 18, StandardCharsets.UTF_8);

        final String nonceKey = "h" + tokenId + V3.base32(nc);
        Integer existing = byNonce.get(nonceKey);
        V3Session s = existing == null ? null : sessions.get(existing);
        if (s == null) {
            final Database.V3Token token;
            try {
                token = db.v3Token(tokenId);
            } catch (final Exception ex) {
                log.warning("v3 token lookup failed: " + ex);
                return answer(q, overTcp, enc, max, V3Answer.payload(V3.RC_BUSY, new byte[0]));
            }
            if (token == null || !token.usable()) {
                log.info("TRACE: v3 HELLO refused;" + tokenId + ";" + (token == null ? "unknown token" : "token revoked or account blocked") + ";" + client.getHostAddress() + ";");
                return answer(q, overTcp, enc, max, V3Answer.payload(token == null ? V3.RC_AUTH_FAILED : V3.RC_DENIED, new byte[0]));
            }
            if (token.overQuota()) {
                log.info("TRACE: v3 HELLO refused;" + tokenId + ";monthly quota exceeded;" + client.getHostAddress() + ";");
                return answer(q, overTcp, enc, max, V3Answer.payload(V3.RC_QUOTA, new byte[0]));
            }
            if (sessions.size() >= MAX_SESSIONS) return answer(q, overTcp, enc, max, V3Answer.payload(V3.RC_BUSY, new byte[0]));
            final byte[] ns = new byte[8];
            random.nextBytes(ns);
            s = new V3Session(newSid(), false, token.accountId(), tokenId, token.allowedPorts(), settings.ipv6(), enc, max, 0, 0,
                    token.kt(), nc, ns);
            s.demo = settings.demo();
            s.initialUsed = token.usedBytes();
            s.initialLimit = token.quotaBytes();
            final byte[] aid = new byte[10];
            random.nextBytes(aid);
            s.activity = activity;
            s.activityId = V3.base32(aid);
            activity.add(new Database.SessionStart(s.activityId, s.sid, tokenId, token.accountId(), client.getHostAddress(), software, s.created));
            sessions.put(s.sid, s);
            byNonce.put(nonceKey, s.sid);
            log.info("TRACE: v3 HELLO;" + tokenId + ";" + s.sid + ";enc=" + enc + ";max=" + max + ";" + software.replaceAll("\\p{Cntrl}", "?") + ";" + client.getHostAddress() + ";");
        }
        final byte[] body = new byte[11];
        System.arraycopy(V3.u24(s.sid), 0, body, 0, 3);
        System.arraycopy(s.ns, 0, body, 3, 8);
        return answer(q, overTcp, enc, max, V3Answer.payload(V3.RC_OK, body));
    }

    /** AUTH (sid set): [proof 16] -> [server proof 16][n ports 1][ports 2 * n][message] */
    private byte[] auth(final DnsQuery q, final boolean overTcp, final int sid, final int qid, final byte[] data) {
        final V3Session s = sessions.get(sid);
        if (s == null || s.anonymous) return answer(q, overTcp, V3.ENC_TXT_B64, 512, V3Answer.payload(V3.RC_BAD_SESSION, new byte[0]));
        synchronized (s) {
            final byte[] cached = s.cached(qid);
            if (cached != null) return answer(q, overTcp, s.enc, s.maxSize, cached);
            if (data.length < 16) return null;
            final byte[] sidb = V3.u24(sid);
            final byte[] expected = V3.first(V3.hmac(s.kt, V3.ascii("auth"), sidb, s.nc, s.ns), 16);
            byte[] response;
            if (s.key == null && (++s.authAttempts > 2 || !V3.macEquals(expected, Arrays.copyOf(data, 16)))) {
                log.info("TRACE: v3 AUTH failed;" + s.who + ";" + sid + ";attempt " + s.authAttempts + ";");
                response = V3Answer.payload(V3.RC_AUTH_FAILED, new byte[0]);
                if (s.authAttempts >= 2) remove(s, "authentication failed");
            } else {
                if (s.key == null) {
                    s.key = V3.hmac(s.kt, V3.ascii("key"), sidb, s.nc, s.ns);
                    log.info("TRACE: v3 AUTH ok;" + s.who + ";" + sid + ";");
                    activity.add(new Database.SessionAuth(s.activityId, System.currentTimeMillis()));
                    s.quota(s.initialUsed, s.initialLimit);   // first QUOTA frame, in the first DATA answers
                    try {
                        db.v3TokenUsed(s.who);
                    } catch (final Exception ex) {
                        log.fine("can not update token last use: " + ex);
                    }
                }
                final byte[] srv = V3.first(V3.hmac(s.kt, V3.ascii("srv"), sidb, s.nc, s.ns), 16);
                final byte[] motd = settings.motd().getBytes(StandardCharsets.UTF_8);
                final Integer[] ports = s.allowedPorts.stream().sorted().limit(64).toArray(Integer[]::new);
                final byte[] body = new byte[16 + 1 + ports.length * 2 + Math.min(motd.length, 300)];
                System.arraycopy(srv, 0, body, 0, 16);
                body[16] = (byte) ports.length;
                for (int i = 0; i < ports.length; i++) System.arraycopy(V3.u16(ports[i]), 0, body, 17 + 2 * i, 2);
                System.arraycopy(motd, 0, body, 17 + ports.length * 2, body.length - 17 - ports.length * 2);
                response = V3Answer.payload(V3.RC_OK, body);
            }
            s.cache(qid, response);
            return answer(q, overTcp, s.enc, s.maxSize, response);
        }
    }

    /** ANON: [Nc 8][enc 1][max size 2][caps 2][software] -> [sid 3][Ns 8][lifetime s 2][message] */
    private byte[] anon(final DnsQuery q, final boolean overTcp, final byte[] data, final InetAddress client) {
        if (data.length < 13) return null;
        final int enc = data[8] & 0xff;
        final int max = Math.max(512, Math.min(1232, V3.u16(data, 9)));
        if (enc > V3.ENC_A) return answer(q, overTcp, V3.ENC_TXT_B64, 512, V3Answer.payload(V3.RC_BAD_REQUEST, new byte[0]));
        if (!settings.anonymousEnabled()) return answer(q, overTcp, enc, max, V3Answer.payload(V3.RC_DENIED, new byte[0]));
        final byte[] nc = Arrays.copyOfRange(data, 0, 8);
        final String software = new String(data, 13, data.length - 13, StandardCharsets.UTF_8);
        final String nonceKey = "a" + V3.base32(nc);
        final Integer existing = byNonce.get(nonceKey);
        V3Session s = existing == null ? null : sessions.get(existing);
        if (s == null) {
            final long anonCount = sessions.values().stream().filter(x -> x.anonymous).count();
            if (sessions.size() >= MAX_SESSIONS || anonCount >= MAX_ANON_SESSIONS)
                return answer(q, overTcp, enc, max, V3Answer.payload(V3.RC_BUSY, new byte[0]));
            final byte[] ns = new byte[8];
            random.nextBytes(ns);
            s = new V3Session(newSid(), true, 0, "anonymous", Set.of(22), settings.ipv6(), enc, max,
                    settings.anonymousSessionSeconds() * 1000, settings.anonymousSeconds() * 1000, null, nc, ns);
            s.key = V3.hmac(V3.ascii(V3.ANON_KEY), V3.ascii("key"), V3.u24(s.sid), nc, ns);
            sessions.put(s.sid, s);
            byNonce.put(nonceKey, s.sid);
            log.info("TRACE: v3 ANON;" + s.sid + ";enc=" + enc + ";max=" + max + ";" + software.replaceAll("\\p{Cntrl}", "?") + ";" + client.getHostAddress() + ";");
        }
        final byte[] motd = settings.motd().getBytes(StandardCharsets.UTF_8);
        final byte[] body = new byte[13 + Math.min(motd.length, 300)];
        System.arraycopy(V3.u24(s.sid), 0, body, 0, 3);
        System.arraycopy(s.ns, 0, body, 3, 8);
        System.arraycopy(V3.u16((int) settings.anonymousSeconds()), 0, body, 11, 2);
        System.arraycopy(motd, 0, body, 13, body.length - 13);
        return answer(q, overTcp, enc, max, V3Answer.payload(V3.RC_OK, body));
    }

    // ------------------------------------------------------------------ DATA

    /**
     * DATA: query mac = HMAC(K, "C" ‖ header[0..10) ‖ data)[0..3). Body of the answer:
     * [mac 3][dseq 2][ack 2][flags 1][data], mac = HMAC(K, "S" ‖ qid ‖ rcode ‖ rest)[0..3).
     */
    private byte[] data(final DnsQuery q, final boolean overTcp, final byte[] hdr, final int sid, final int flags,
                        final int qid, final byte[] data) {
        final V3Session s = sessions.get(sid);
        if (s == null || s.key == null) return answer(q, overTcp, V3.ENC_TXT_B64, 512, V3Answer.payload(V3.RC_BAD_SESSION, new byte[0]));
        synchronized (s) {
            final byte[] cached = s.cached(qid);
            if (cached != null) return answer(q, overTcp, s.enc, s.maxSize, cached);
            if (s.closed) return answer(q, overTcp, s.enc, s.maxSize, V3Answer.payload(s.expired(System.currentTimeMillis()) ? V3.RC_EXPIRED : V3.RC_BAD_SESSION, new byte[0]));
            final byte[] mac = V3.first(V3.hmac(s.key, V3.ascii("C"), Arrays.copyOf(hdr, 10), data), 3);
            if (!V3.macEquals(mac, Arrays.copyOfRange(hdr, 10, 13)))
                return answer(q, overTcp, s.enc, s.maxSize, V3Answer.payload(V3.RC_BAD_MAC, new byte[0]));
            if (s.expired(System.currentTimeMillis())) {
                remove(s, "anonymous session expired after " + settings.anonymousSessionSeconds() + " s");
                final byte[] r = V3Answer.payload(V3.RC_EXPIRED, new byte[0]);
                s.cache(qid, r);
                return answer(q, overTcp, s.enc, s.maxSize, r);
            }
            s.expireStreams(System.currentTimeMillis());
            s.receive(V3.u16(hdr, 8), (flags & V3.FLAG_PACKET) != 0, V3.u16(hdr, 6), data, executor);
            final int enc = V3Answer.encodingFor(q.qtype, s.enc);
            final int cap = V3Answer.capacity(q, enc, V3Answer.maxMessage(q, overTcp, s.maxSize));
            final int room = cap - 3 - 3 - 5;                  // len + rcode, mac, dseq/ack/flags
            final byte[] rest = s.nextDown(Math.max(0, room));
            final byte[] smac = V3.first(V3.hmac(s.key, V3.ascii("S"), V3.u16(qid), new byte[] { V3.RC_OK }, rest), 3);
            final byte[] body = new byte[3 + rest.length];
            System.arraycopy(smac, 0, body, 0, 3);
            System.arraycopy(rest, 0, body, 3, rest.length);
            final byte[] response = V3Answer.payload(V3.RC_OK, body);
            s.cache(qid, response);
            if (s.closed) remove(s, "client closed the session");
            return V3Answer.build(q, enc, response);
        }
    }

    private void remove(final V3Session s, final String reason) {
        s.close(reason);
        // the closed session is kept until the sweep, to answer EXPIRED / BAD_SESSION consistently
    }

    /**
     * Adds the traffic of the authenticated sessions to their accounts and gives every session the new usage of
     * its account (QUOTA frames, quota enforcement). The database is the reference: a reset by cron or a quota
     * changed with manage.sh is taken into account at the next call.
     */
    public void flushUsage() {
        final Map<Long, long[]> deltas = new HashMap<>();
        final Map<V3Session, long[]> taken = new HashMap<>();
        for (final V3Session s : sessions.values()) synchronized (s) {
            if (s.anonymous || s.key == null) continue;
            final long du = s.bytesUp - s.reportedUp, dd = s.bytesDown - s.reportedDown;
            if (s.closed && du == 0 && dd == 0) continue;
            final long[] d = deltas.computeIfAbsent(s.accountId, k -> new long[2]);
            d[0] += du;
            d[1] += dd;
            s.reportedUp = s.bytesUp;
            s.reportedDown = s.bytesDown;
            taken.put(s, new long[] { du, dd });
        }
        if (deltas.isEmpty()) return;
        final Map<Long, Database.V3Usage> usage;
        try {
            usage = db.v3AddUsage(deltas);
        } catch (final Exception ex) {
            log.warning("v3 usage flush failed: " + ex);
            for (final Map.Entry<V3Session, long[]> e : taken.entrySet()) synchronized (e.getKey()) {   // counted next time
                e.getKey().reportedUp -= e.getValue()[0];
                e.getKey().reportedDown -= e.getValue()[1];
            }
            return;
        }
        for (final V3Session s : taken.keySet()) synchronized (s) {
            final Database.V3Usage u = usage.get(s.accountId);
            if (u != null) s.quota(u.usedBytes(), u.quotaBytes());
        }
    }

    /**
     * Ends the sessions of tokens revoked meanwhile (portal, manage.sh) or of accounts no longer active (deleted, blocked):
     * a BYE frame tells the client why.
     */
    public void closeRevoked() {
        final Set<String> ids = new java.util.HashSet<>();
        for (final V3Session s : sessions.values()) synchronized (s) {
            if (!s.anonymous && s.key != null && !s.closed) ids.add(s.who);
        }
        if (ids.isEmpty()) return;
        final Set<String> revoked;
        try {
            revoked = db.v3Unusable(ids);
        } catch (final Exception ex) {
            log.warning("v3 revocation check failed: " + ex);
            return;
        }
        if (revoked.isEmpty()) return;
        for (final V3Session s : sessions.values()) synchronized (s) {
            if (!s.anonymous && !s.closed && revoked.contains(s.who)) s.revoke();
        }
    }

    /** Purges idle, closed and never-authenticated sessions. */
    public void sweep() {
        final long now = System.currentTimeMillis();
        sessions.values().removeIf(s -> {
            synchronized (s) {
                final boolean drop = (s.key == null && now - s.created > PENDING_AUTH_MS)
                        || now - s.lastUse > IDLE_MS
                        || (s.closed && now - s.lastUse > 60_000)
                        || (s.expires != 0 && now > s.expires + 60_000);
                if (drop) s.close(s.expired(now) ? "expired" : "idle");
                return drop;
            }
        });
        byNonce.values().removeIf(sid -> !sessions.containsKey(sid));
        // anonymous sessions past their lifetime are closed right away, even without traffic
        for (final V3Session s : sessions.values()) synchronized (s) {
            if (s.expired(now) && !s.closed) s.close("anonymous session expired after " + settings.anonymousSessionSeconds() + " s");
            else s.expireStreams(now);
        }
    }
}
