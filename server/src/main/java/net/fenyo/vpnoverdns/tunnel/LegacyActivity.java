package net.fenyo.vpnoverdns.tunnel;

import java.net.InetAddress;
import java.time.LocalDate;
import java.time.ZoneOffset;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

/**
 * Activity of the legacy protocol (v0-v2), to find out which old clients are still in use. Counted in memory
 * and flushed periodically to the database (tables legacy_queries and legacy_clients, see Database):
 * <ul>
 * <li>every query, by day, resolver address, protocol version and kind (ping, book, write, check, read, ack);</li>
 * <li>every complete message processed, by client uuid (a scanner replaying isolated queries never gets
 *     there: an uuid seen here is a real client, known or not in the current accounts).</li>
 * </ul>
 */
public final class LegacyActivity {
    public record QueryKey(LocalDate day, String resolver, String version, String kind) {}

    public static final class ClientStats {
        public final String uuid;
        public volatile String username;   // null: uuid unknown in the current users table
        public volatile String resolver;
        public volatile String lastCommand;
        public final long firstSeen = System.currentTimeMillis();
        public volatile long lastSeen;
        public long messages;

        ClientStats(final String uuid) { this.uuid = uuid; }
    }

    private final ConcurrentHashMap<QueryKey, long[]> queries = new ConcurrentHashMap<>();
    private final ConcurrentHashMap<String, ClientStats> clients = new ConcurrentHashMap<>();

    /** Kind of a legacy query, from its labels (label0 = id-..., label1 = operation). */
    static String kind(final String label0, final String label1) {
        if (label0 == null) return "other";
        if (label0.equals("id-00000000")) return "ping";
        if (label0.equals("id-00000001")) return "book";
        if (label1 == null) return "other";
        if (label1.startsWith("wr-")) return "write";
        if (label1.startsWith("ck-")) return "check";
        if (label1.startsWith("rd-") || label1.startsWith("rx-") || label1.startsWith("ry-")) return "read";
        if (label1.equals("ac")) return "ack";            // rn-XXXXXXXX.ac.id-XXXXXXXX
        return "other";
    }

    void query(final InetAddress resolver, final String version, final String kind) {
        if (queries.size() > 50_000) return;   // flood protection, until the next flush
        final QueryKey k = new QueryKey(LocalDate.now(ZoneOffset.UTC), resolver.getHostAddress(), version, kind);
        queries.computeIfAbsent(k, x -> new long[1])[0]++;
    }

    /** A complete message from a client has been processed. */
    public void message(final String uuid, final String username, final InetAddress resolver, final String command) {
        if (uuid == null || uuid.isEmpty() || uuid.length() > 64 || clients.size() > 10_000) return;
        final String clean = uuid.replaceAll("[^\\x21-\\x7e]", "?");
        final ClientStats c = clients.computeIfAbsent(clean, ClientStats::new);
        synchronized (c) {
            c.username = username;
            c.resolver = resolver.getHostAddress();
            c.lastCommand = command.length() > 200 ? command.substring(0, 200) : command;
            c.lastSeen = System.currentTimeMillis();
            c.messages++;
        }
    }

    /** Takes the counters accumulated since the last call. */
    public Map<QueryKey, Long> drainQueries() {
        final Map<QueryKey, Long> out = new HashMap<>();
        for (final QueryKey k : queries.keySet()) {
            final long[] v = queries.remove(k);
            if (v != null) out.put(k, v[0]);
        }
        return out;
    }

    public Map<String, ClientStats> drainClients() {
        final Map<String, ClientStats> out = new HashMap<>();
        for (final String k : clients.keySet()) {
            final ClientStats v = clients.remove(k);
            if (v != null) out.put(k, v);
        }
        return out;
    }
}
