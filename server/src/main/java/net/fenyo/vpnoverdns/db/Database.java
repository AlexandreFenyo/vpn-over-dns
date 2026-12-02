package net.fenyo.vpnoverdns.db;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.HashMap;
import java.util.Map;
import java.util.Optional;
import java.util.concurrent.ConcurrentHashMap;
import java.util.logging.Level;
import java.util.logging.Logger;

import net.fenyo.vpnoverdns.Config;

/**
 * PostgreSQL access through one shared connection. Users are cached for a short time (a tunnel sends
 * several DNS messages per second), traffic counters are accumulated in memory and flushed periodically.
 */
public final class Database {
    private static final Logger log = Logger.getLogger(Database.class.getName());
    private static final long USER_CACHE_MS = 30_000;

    public enum UserType { NORMAL, TRIAL, BLOCKED, INITIALIZE, ANONYMOUS }
    public enum IpType { NORMAL, SLOWDOWN, BLOCKED }

    public record User(long id, String username, String uuid, UserType type, String message, boolean watch, boolean slowdown) {}
    public record Ip(String ip, IpType type, String message, boolean watch) {}

    private record Cached(Optional<User> user, long expires) {}

    private final Config config;
    private Connection connection;
    private final ConcurrentHashMap<String, Cached> users = new ConcurrentHashMap<>();
    private volatile Map<String, Ip> ips = Map.of();
    private final ConcurrentHashMap<Long, long[]> userStats = new ConcurrentHashMap<>();
    private final ConcurrentHashMap<String, long[]> ipStats = new ConcurrentHashMap<>();

    public Database(final Config config) {
        this.config = config;
    }

    private synchronized Connection connection() throws SQLException {
        if (connection == null || !connection.isValid(2)) {
            if (connection != null) try { connection.close(); } catch (final SQLException ignored) { }
            connection = DriverManager.getConnection(config.dbUrl(), config.dbUser(), config.dbPassword());
            connection.setAutoCommit(true);
        }
        return connection;
    }

    public void waitUntilReady() throws InterruptedException {
        for (int i = 1; ; i++) {
            try {
                connection();
                log.info("database connection established");
                return;
            } catch (final SQLException ex) {
                if (i >= 60) throw new IllegalStateException("database unavailable", ex);
                log.warning("waiting for database: " + ex.getMessage());
                Thread.sleep(2000);
            }
        }
    }

    /**
     * Idempotent schema upgrades for databases created by an older db/init.sql (init.sql only runs when
     * the volume is created). Passwords are hashed by pgcrypto: crypt(password, gen_salt('bf')).
     */
    public synchronized void ensureSchema() throws SQLException {
        try (Statement st = connection().createStatement()) {
            st.execute("CREATE EXTENSION IF NOT EXISTS pgcrypto");
            st.execute("ALTER TABLE users ADD COLUMN IF NOT EXISTS password_hash TEXT");
            // Well-known uuid used by "vpnoverdns.pl -i": it may only reach the web site, to fetch a uuid.
            st.execute("INSERT INTO users (username, uuid, type) VALUES ('initialize', 'initiali', 'INITIALIZE') ON CONFLICT DO NOTHING");
            // Legacy protocol activity (v0-v2), to find the old clients still in use (manage.sh legacy).
            st.execute("""
                    CREATE TABLE IF NOT EXISTS legacy_queries (
                        day        DATE NOT NULL,
                        resolver   TEXT NOT NULL,
                        version    TEXT NOT NULL,
                        kind       TEXT NOT NULL,
                        count      BIGINT NOT NULL DEFAULT 0,
                        first_seen TIMESTAMPTZ NOT NULL DEFAULT now(),
                        last_seen  TIMESTAMPTZ NOT NULL DEFAULT now(),
                        PRIMARY KEY (day, resolver, version, kind))""");
            st.execute("""
                    CREATE TABLE IF NOT EXISTS legacy_clients (
                        uuid          TEXT PRIMARY KEY,
                        username      TEXT,
                        first_seen    TIMESTAMPTZ NOT NULL DEFAULT now(),
                        last_seen     TIMESTAMPTZ NOT NULL DEFAULT now(),
                        last_resolver TEXT,
                        last_command  TEXT,
                        messages      BIGINT NOT NULL DEFAULT 0)""");
            // Protocol v3: accounts (created by the portal, Google sign-in) and their API tokens, separate from users.
            st.execute("""
                    CREATE TABLE IF NOT EXISTS v3_accounts (
                        id            BIGSERIAL PRIMARY KEY,
                        google_sub    TEXT UNIQUE,
                        email         TEXT,
                        display_name  TEXT,
                        status        TEXT NOT NULL DEFAULT 'ACTIVE' CHECK (status IN ('ACTIVE', 'BLOCKED')),
                        allowed_ports TEXT NOT NULL DEFAULT '22',
                        created_at    TIMESTAMPTZ NOT NULL DEFAULT now(),
                        last_seen     TIMESTAMPTZ,
                        bytes_up      BIGINT NOT NULL DEFAULT 0,
                        bytes_down    BIGINT NOT NULL DEFAULT 0)""");
            st.execute("""
                    CREATE TABLE IF NOT EXISTS v3_tokens (
                        id          TEXT PRIMARY KEY,
                        account_id  BIGINT NOT NULL REFERENCES v3_accounts (id) ON DELETE CASCADE,
                        name        TEXT NOT NULL,
                        kt          BYTEA NOT NULL,
                        created_at  TIMESTAMPTZ NOT NULL DEFAULT now(),
                        last_used   TIMESTAMPTZ,
                        revoked_at  TIMESTAMPTZ)""");
            // monthly quota of traffic through the DNS tunnel (upstream + downstream payload), reset by cron
            // (manage.sh v3resetusage) on the 1st of each month; 100 MB for every new account
            st.execute("ALTER TABLE v3_accounts ADD COLUMN IF NOT EXISTS quota_bytes BIGINT NOT NULL DEFAULT 100000000");
            st.execute("ALTER TABLE v3_accounts ADD COLUMN IF NOT EXISTS used_bytes BIGINT NOT NULL DEFAULT 0");
            st.execute("ALTER TABLE v3_accounts ADD COLUMN IF NOT EXISTS usage_reset_at TIMESTAMPTZ");
        }
    }

    /** v3 API token: kt = HMAC-SHA256(secret, "vpnoverdns-v3-token"); the secret itself is never stored. */
    public record V3Token(String id, long accountId, byte[] kt, java.util.Set<Integer> allowedPorts, boolean revoked, boolean accountActive,
                          long usedBytes, long quotaBytes) {
        public boolean usable() {
            return !revoked && accountActive;
        }
        public boolean overQuota() {
            return usedBytes >= quotaBytes;
        }
    }

    public record V3Usage(long usedBytes, long quotaBytes) {}

    /**
     * Adds the traffic of the v3 sessions to their accounts (deltas: account id -> {up, down}, zero deltas allowed
     * to refresh) and returns the current usage and quota of each of these accounts.
     */
    public synchronized Map<Long, V3Usage> v3AddUsage(final Map<Long, long[]> deltas) throws SQLException {
        final Map<Long, V3Usage> out = new HashMap<>();
        try (PreparedStatement ps = connection().prepareStatement(
                "UPDATE v3_accounts SET used_bytes = used_bytes + ?, bytes_up = bytes_up + ?, bytes_down = bytes_down + ? "
                        + "WHERE id = ? RETURNING used_bytes, quota_bytes")) {
            for (final Map.Entry<Long, long[]> e : deltas.entrySet()) {
                final long up = e.getValue()[0], down = e.getValue()[1];
                ps.setLong(1, up + down);
                ps.setLong(2, up);
                ps.setLong(3, down);
                ps.setLong(4, e.getKey());
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) out.put(e.getKey(), new V3Usage(rs.getLong(1), rs.getLong(2)));
                }
            }
        }
        return out;
    }

    public synchronized V3Token v3Token(final String id) throws SQLException {
        try (PreparedStatement ps = connection().prepareStatement(
                "SELECT t.id, t.account_id, t.kt, a.allowed_ports, t.revoked_at IS NOT NULL, a.status = 'ACTIVE', a.used_bytes, a.quota_bytes "
                        + "FROM v3_tokens t JOIN v3_accounts a ON a.id = t.account_id WHERE t.id = ?")) {
            ps.setString(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (!rs.next()) return null;
                final java.util.Set<Integer> ports = new java.util.TreeSet<>();
                for (final String p : rs.getString(4).split("[ ,]+")) if (!p.isBlank()) ports.add(Integer.valueOf(p));
                return new V3Token(rs.getString(1), rs.getLong(2), rs.getBytes(3), ports, rs.getBoolean(5), rs.getBoolean(6),
                        rs.getLong(7), rs.getLong(8));
            }
        }
    }

    public synchronized void v3TokenUsed(final String id) throws SQLException {
        try (PreparedStatement ps = connection().prepareStatement(
                "WITH t AS (UPDATE v3_tokens SET last_used = now() WHERE id = ? RETURNING account_id) "
                        + "UPDATE v3_accounts SET last_seen = now() WHERE id IN (SELECT account_id FROM t)")) {
            ps.setString(1, id);
            ps.executeUpdate();
        }
    }

    public enum AuthStatus { OK, BAD_PASSWORD, NO_SUCH_USER }
    public record AuthResult(AuthStatus status, String uuid) {}

    /** Checks a username / password pair; only NORMAL and TRIAL accounts with a password can log in. */
    public synchronized AuthResult authenticate(final String username, final String password) throws SQLException {
        try (PreparedStatement ps = connection().prepareStatement(
                "SELECT uuid, type, password_hash IS NOT NULL AND password_hash = crypt(?, password_hash) FROM users WHERE username = ?")) {
            ps.setString(1, password);
            ps.setString(2, username);
            try (ResultSet rs = ps.executeQuery()) {
                if (!rs.next()) return new AuthResult(AuthStatus.NO_SUCH_USER, null);
                final UserType type = UserType.valueOf(rs.getString(2));
                if (type != UserType.NORMAL && type != UserType.TRIAL) return new AuthResult(AuthStatus.NO_SUCH_USER, null);
                return rs.getBoolean(3) ? new AuthResult(AuthStatus.OK, rs.getString(1)) : new AuthResult(AuthStatus.BAD_PASSWORD, null);
            }
        }
    }

    /** @return the user owning this uuid, or null. */
    public User userByUuid(final String uuid) throws SQLException {
        final long now = System.currentTimeMillis();
        final Cached c = users.get(uuid);
        if (c != null && c.expires > now) return c.user.orElse(null);
        User user = null;
        synchronized (this) {
            try (PreparedStatement ps = connection().prepareStatement(
                    "SELECT id, username, uuid, type, message, watch, slowdown FROM users WHERE uuid = ?")) {
                ps.setString(1, uuid);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) user = new User(rs.getLong(1), rs.getString(2), rs.getString(3),
                            UserType.valueOf(rs.getString(4)), rs.getString(5), rs.getBoolean(6), rs.getBoolean(7));
                }
            }
        }
        if (users.size() > 10_000) users.clear();
        users.put(uuid, new Cached(Optional.ofNullable(user), now + USER_CACHE_MS));
        return user;
    }

    /** @return the special settings for this client address (blocked, slowdown, watch, message), or null. */
    public Ip ip(final String address) {
        return ips.get(address);
    }

    public void refreshIps() {
        final Map<String, Ip> map = new HashMap<>();
        synchronized (this) {
            try (PreparedStatement ps = connection().prepareStatement(
                    "SELECT ip, type, message, watch FROM ips WHERE type <> 'NORMAL' OR watch OR message IS NOT NULL");
                 ResultSet rs = ps.executeQuery()) {
                while (rs.next()) map.put(rs.getString(1), new Ip(rs.getString(1), IpType.valueOf(rs.getString(2)), rs.getString(3), rs.getBoolean(4)));
            } catch (final SQLException ex) {
                log.log(Level.WARNING, "can not refresh ips", ex);
                return;
            }
        }
        ips = Map.copyOf(map);
    }

    private static long[] add(final long[] a, final long[] b) {
        a[0] += b[0];
        a[1] += b[1];
        return a;
    }

    /** in = bytes received from the remote host, out = bytes sent to it (same meaning as the legacy counters). */
    public void addUserBytes(final long userId, final long in, final long out) {
        userStats.merge(userId, new long[] { in, out }, Database::add);
    }

    public void addIpBytes(final String address, final long in, final long out) {
        ipStats.merge(address, new long[] { in, out }, Database::add);
    }

    /** Writes the legacy activity counters (kept 90 days for the queries). */
    public synchronized void flushLegacy(final net.fenyo.vpnoverdns.tunnel.LegacyActivity activity) {
        final var queries = activity.drainQueries();
        final var clients = activity.drainClients();
        if (queries.isEmpty() && clients.isEmpty()) return;
        try {
            final Connection c = connection();
            try (PreparedStatement ps = c.prepareStatement(
                    "INSERT INTO legacy_queries (day, resolver, version, kind, count) VALUES (?, ?, ?, ?, ?) "
                            + "ON CONFLICT (day, resolver, version, kind) DO UPDATE SET count = legacy_queries.count + EXCLUDED.count, last_seen = now()")) {
                for (final var e : queries.entrySet()) {
                    ps.setObject(1, e.getKey().day());
                    ps.setString(2, e.getKey().resolver());
                    ps.setString(3, e.getKey().version());
                    ps.setString(4, e.getKey().kind());
                    ps.setLong(5, e.getValue());
                    ps.addBatch();
                }
                ps.executeBatch();
            }
            try (PreparedStatement ps = c.prepareStatement(
                    "INSERT INTO legacy_clients (uuid, username, first_seen, last_seen, last_resolver, last_command, messages) "
                            + "VALUES (?, ?, to_timestamp(? / 1000.0), to_timestamp(? / 1000.0), ?, ?, ?) ON CONFLICT (uuid) DO UPDATE SET "
                            + "username = EXCLUDED.username, last_seen = EXCLUDED.last_seen, last_resolver = EXCLUDED.last_resolver, "
                            + "last_command = EXCLUDED.last_command, messages = legacy_clients.messages + EXCLUDED.messages")) {
                for (final var cs : clients.values()) {
                    synchronized (cs) {
                        ps.setString(1, cs.uuid);
                        ps.setString(2, cs.username);
                        ps.setLong(3, cs.firstSeen);
                        ps.setLong(4, cs.lastSeen);
                        ps.setString(5, cs.resolver);
                        ps.setString(6, cs.lastCommand);
                        ps.setLong(7, cs.messages);
                    }
                    ps.addBatch();
                }
                ps.executeBatch();
            }
            try (Statement st = c.createStatement()) {
                st.execute("DELETE FROM legacy_queries WHERE day < current_date - 90");
            }
        } catch (final SQLException ex) {
            log.log(Level.WARNING, "can not flush legacy activity", ex);
        }
    }

    public synchronized void flushStats() {
        if (userStats.isEmpty() && ipStats.isEmpty()) return;
        final Map<Long, long[]> u = new HashMap<>();
        for (final Long k : userStats.keySet()) { final long[] v = userStats.remove(k); if (v != null) u.put(k, v); }
        final Map<String, long[]> i = new HashMap<>();
        for (final String k : ipStats.keySet()) { final long[] v = ipStats.remove(k); if (v != null) i.put(k, v); }
        try {
            final Connection c = connection();
            try (PreparedStatement ps = c.prepareStatement(
                    "UPDATE users SET bytes_in = bytes_in + ?, bytes_out = bytes_out + ?, last_seen = now() WHERE id = ?")) {
                for (final Map.Entry<Long, long[]> e : u.entrySet()) {
                    ps.setLong(1, e.getValue()[0]);
                    ps.setLong(2, e.getValue()[1]);
                    ps.setLong(3, e.getKey());
                    ps.addBatch();
                }
                ps.executeBatch();
            }
            try (PreparedStatement ps = c.prepareStatement(
                    "INSERT INTO ips (ip, bytes_in, bytes_out) VALUES (?, ?, ?) ON CONFLICT (ip) DO UPDATE SET "
                            + "bytes_in = ips.bytes_in + EXCLUDED.bytes_in, bytes_out = ips.bytes_out + EXCLUDED.bytes_out, last_seen = now()")) {
                for (final Map.Entry<String, long[]> e : i.entrySet()) {
                    ps.setString(1, e.getKey());
                    ps.setLong(2, e.getValue()[0]);
                    ps.setLong(3, e.getValue()[1]);
                    ps.addBatch();
                }
                ps.executeBatch();
            }
        } catch (final SQLException ex) {
            log.log(Level.WARNING, "can not flush traffic counters, will retry", ex);
            u.forEach((k, v) -> userStats.merge(k, v, Database::add));
            i.forEach((k, v) -> ipStats.merge(k, v, Database::add));
        }
    }
}
