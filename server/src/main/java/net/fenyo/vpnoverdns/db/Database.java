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
            // Portal (Google sign-in, OIDC): identity given by Google, kept for GDPR requests. A deleted account keeps
            // all its rows (status DELETED, tokens revoked); its google_sub moves to deleted_google_sub so that the same
            // Google identity may create a new account later.
            st.execute("ALTER TABLE v3_accounts DROP CONSTRAINT IF EXISTS v3_accounts_status_check");
            st.execute("ALTER TABLE v3_accounts ADD CONSTRAINT v3_accounts_status_check CHECK (status IN ('ACTIVE', 'BLOCKED', 'DELETED'))");
            for (final String col : new String[] { "email_verified BOOLEAN", "given_name TEXT", "family_name TEXT", "picture TEXT",
                    "locale TEXT", "hosted_domain TEXT", "created_ip TEXT", "created_user_agent TEXT", "terms_accepted_at TIMESTAMPTZ",
                    "deleted_at TIMESTAMPTZ", "deleted_google_sub TEXT", "last_login TIMESTAMPTZ" })
                st.execute("ALTER TABLE v3_accounts ADD COLUMN IF NOT EXISTS " + col);
            st.execute("ALTER TABLE v3_tokens ADD COLUMN IF NOT EXISTS created_ip TEXT");
            st.execute("ALTER TABLE v3_tokens ADD COLUMN IF NOT EXISTS revoked_by TEXT");
            st.execute("""
                    CREATE TABLE IF NOT EXISTS v3_logins (
                        id          BIGSERIAL PRIMARY KEY,
                        account_id  BIGINT REFERENCES v3_accounts (id),
                        google_sub  TEXT,
                        email       TEXT,
                        at          TIMESTAMPTZ NOT NULL DEFAULT now(),
                        ip          TEXT,
                        user_agent  TEXT,
                        event       TEXT NOT NULL)""");
            st.execute("""
                    CREATE TABLE IF NOT EXISTS v3_portal_sessions (
                        id_hash     BYTEA PRIMARY KEY,
                        account_id  BIGINT NOT NULL REFERENCES v3_accounts (id),
                        csrf        TEXT NOT NULL,
                        created_at  TIMESTAMPTZ NOT NULL DEFAULT now(),
                        expires_at  TIMESTAMPTZ NOT NULL,
                        ip          TEXT,
                        user_agent  TEXT)""");
            // What each token was used for: DNS sessions (resolver that relayed the HELLO, software) and the connections
            // (streams) opened through them. Never deleted (GDPR requests, abuse reports).
            st.execute("""
                    CREATE TABLE IF NOT EXISTS v3_sessions (
                        id                TEXT PRIMARY KEY,
                        sid               INTEGER NOT NULL,
                        token_id          TEXT NOT NULL,
                        account_id        BIGINT NOT NULL,
                        resolver          TEXT,
                        software          TEXT,
                        started_at        TIMESTAMPTZ NOT NULL,
                        authenticated_at  TIMESTAMPTZ,
                        ended_at          TIMESTAMPTZ,
                        end_reason        TEXT,
                        bytes_up          BIGINT NOT NULL DEFAULT 0,
                        bytes_down        BIGINT NOT NULL DEFAULT 0)""");
            st.execute("CREATE INDEX IF NOT EXISTS v3_sessions_token ON v3_sessions (token_id, started_at)");
            st.execute("""
                    CREATE TABLE IF NOT EXISTS v3_connections (
                        session_id  TEXT NOT NULL REFERENCES v3_sessions (id),
                        seq         INTEGER NOT NULL,
                        token_id    TEXT NOT NULL,
                        account_id  BIGINT NOT NULL,
                        stream      INTEGER NOT NULL,
                        host        TEXT NOT NULL,
                        port        INTEGER NOT NULL,
                        address     TEXT,
                        opened_at   TIMESTAMPTZ NOT NULL,
                        result      TEXT,
                        closed_at   TIMESTAMPTZ,
                        bytes_up    BIGINT NOT NULL DEFAULT 0,
                        bytes_down  BIGINT NOT NULL DEFAULT 0,
                        PRIMARY KEY (session_id, seq))""");
            st.execute("CREATE INDEX IF NOT EXISTS v3_connections_token ON v3_connections (token_id, opened_at)");
        }
    }

    // ------------------------------------------------------------------ token activity (v3_sessions, v3_connections)

    /** One change of the activity of a token, written in order by {@link #writeActivity}. */
    public sealed interface ActivityEvent permits SessionStart, SessionAuth, SessionEnd, ConnOpen, ConnResult, ConnClose {}
    public record SessionStart(String id, int sid, String tokenId, long accountId, String resolver, String software, long at) implements ActivityEvent {}
    public record SessionAuth(String id, long at) implements ActivityEvent {}
    public record SessionEnd(String id, long at, String reason, long up, long down) implements ActivityEvent {}
    public record ConnOpen(String sessionId, int seq, String tokenId, long accountId, int stream, String host, int port, long at) implements ActivityEvent {}
    public record ConnResult(String sessionId, int seq, String address, String result) implements ActivityEvent {}
    public record ConnClose(String sessionId, int seq, long at, long up, long down) implements ActivityEvent {}

    private static java.sql.Timestamp ts(final long ms) {
        return new java.sql.Timestamp(ms);
    }

    private static String cut(final String s, final int max) {
        if (s == null) return null;
        final String c = s.replaceAll("\\p{Cntrl}", "?");
        return c.length() > max ? c.substring(0, max) : c;
    }

    /** Writes the events in their order (a session row exists before its connections, an open before its close). */
    public synchronized void writeActivity(final java.util.List<ActivityEvent> events) throws SQLException {
        final Connection c = connection();
        c.setAutoCommit(false);
        try {
            for (final ActivityEvent e : events) {
                switch (e) {
                    case SessionStart s -> {
                        try (PreparedStatement ps = c.prepareStatement("INSERT INTO v3_sessions (id, sid, token_id, account_id, resolver, software, started_at) "
                                + "VALUES (?, ?, ?, ?, ?, ?, ?) ON CONFLICT DO NOTHING")) {
                            ps.setString(1, s.id());
                            ps.setInt(2, s.sid());
                            ps.setString(3, s.tokenId());
                            ps.setLong(4, s.accountId());
                            ps.setString(5, s.resolver());
                            ps.setString(6, cut(s.software(), 200));
                            ps.setTimestamp(7, ts(s.at()));
                            ps.executeUpdate();
                        }
                    }
                    case SessionAuth s -> {
                        try (PreparedStatement ps = c.prepareStatement("UPDATE v3_sessions SET authenticated_at = ? WHERE id = ?")) {
                            ps.setTimestamp(1, ts(s.at()));
                            ps.setString(2, s.id());
                            ps.executeUpdate();
                        }
                    }
                    case SessionEnd s -> {
                        try (PreparedStatement ps = c.prepareStatement("UPDATE v3_sessions SET ended_at = ?, end_reason = ?, bytes_up = ?, bytes_down = ? "
                                + "WHERE id = ? AND ended_at IS NULL")) {
                            ps.setTimestamp(1, ts(s.at()));
                            ps.setString(2, cut(s.reason(), 200));
                            ps.setLong(3, s.up());
                            ps.setLong(4, s.down());
                            ps.setString(5, s.id());
                            ps.executeUpdate();
                        }
                    }
                    case ConnOpen o -> {
                        try (PreparedStatement ps = c.prepareStatement("INSERT INTO v3_connections (session_id, seq, token_id, account_id, stream, host, port, opened_at) "
                                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?) ON CONFLICT DO NOTHING")) {
                            ps.setString(1, o.sessionId());
                            ps.setInt(2, o.seq());
                            ps.setString(3, o.tokenId());
                            ps.setLong(4, o.accountId());
                            ps.setInt(5, o.stream());
                            ps.setString(6, cut(o.host(), 255));
                            ps.setInt(7, o.port());
                            ps.setTimestamp(8, ts(o.at()));
                            ps.executeUpdate();
                        }
                    }
                    case ConnResult r -> {
                        try (PreparedStatement ps = c.prepareStatement("UPDATE v3_connections SET address = ?, result = ? WHERE session_id = ? AND seq = ?")) {
                            ps.setString(1, r.address());
                            ps.setString(2, cut(r.result(), 200));
                            ps.setString(3, r.sessionId());
                            ps.setInt(4, r.seq());
                            ps.executeUpdate();
                        }
                    }
                    case ConnClose cl -> {
                        try (PreparedStatement ps = c.prepareStatement("UPDATE v3_connections SET closed_at = ?, bytes_up = ?, bytes_down = ? "
                                + "WHERE session_id = ? AND seq = ? AND closed_at IS NULL")) {
                            ps.setTimestamp(1, ts(cl.at()));
                            ps.setLong(2, cl.up());
                            ps.setLong(3, cl.down());
                            ps.setString(4, cl.sessionId());
                            ps.setInt(5, cl.seq());
                            ps.executeUpdate();
                        }
                    }
                }
            }
            c.commit();
        } catch (final SQLException ex) {
            c.rollback();
            throw ex;
        } finally {
            c.setAutoCommit(true);
        }
    }

    // ------------------------------------------------------------------ portal

    /** The identity given by Google (claims of the ID token). */
    public record GoogleIdentity(String sub, String email, boolean emailVerified, String name, String givenName, String familyName,
                                 String picture, String locale, String hostedDomain) {}

    public record Account(long id, String email, String displayName, String status, String allowedPorts, long usedBytes, long quotaBytes,
                          java.time.Instant createdAt) {}

    public record TokenInfo(String id, String name, java.time.Instant createdAt, java.time.Instant lastUsed, java.time.Instant revokedAt,
                            long sessions, long connections) {}

    public record SessionRow(String id, String resolver, String software, java.time.Instant startedAt, java.time.Instant endedAt,
                             String endReason, long up, long down) {}

    public record ConnectionRow(String sessionId, int seq, String host, int port, String address, java.time.Instant openedAt,
                                String result, java.time.Instant closedAt, long up, long down) {}

    private static java.time.Instant instant(final ResultSet rs, final int col) throws SQLException {
        final java.sql.Timestamp t = rs.getTimestamp(col);
        return t == null ? null : t.toInstant();
    }

    private static Account account(final ResultSet rs) throws SQLException {
        return new Account(rs.getLong(1), rs.getString(2), rs.getString(3), rs.getString(4), rs.getString(5), rs.getLong(6), rs.getLong(7),
                instant(rs, 8));
    }

    private static final String ACCOUNT_COLUMNS = "id, email, display_name, status, allowed_ports, used_bytes, quota_bytes, created_at";

    /** The account (not deleted) of this Google identity, or null. */
    public synchronized Account accountByGoogleSub(final String sub) throws SQLException {
        try (PreparedStatement ps = connection().prepareStatement("SELECT " + ACCOUNT_COLUMNS + " FROM v3_accounts WHERE google_sub = ?")) {
            ps.setString(1, sub);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? account(rs) : null;
            }
        }
    }

    public synchronized Account account(final long id) throws SQLException {
        try (PreparedStatement ps = connection().prepareStatement("SELECT " + ACCOUNT_COLUMNS + " FROM v3_accounts WHERE id = ?")) {
            ps.setLong(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? account(rs) : null;
            }
        }
    }

    /** Creates the account of a Google identity (the user accepted the terms) and returns its id. */
    public synchronized long createAccount(final GoogleIdentity g, final String ip, final String userAgent) throws SQLException {
        try (PreparedStatement ps = connection().prepareStatement("INSERT INTO v3_accounts (google_sub, email, email_verified, display_name, given_name, "
                + "family_name, picture, locale, hosted_domain, created_ip, created_user_agent, terms_accepted_at, last_login) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, now(), now()) RETURNING id")) {
            ps.setString(1, g.sub());
            ps.setString(2, cut(g.email(), 320));
            ps.setBoolean(3, g.emailVerified());
            ps.setString(4, cut(g.name(), 200));
            ps.setString(5, cut(g.givenName(), 200));
            ps.setString(6, cut(g.familyName(), 200));
            ps.setString(7, cut(g.picture(), 1000));
            ps.setString(8, cut(g.locale(), 35));
            ps.setString(9, cut(g.hostedDomain(), 255));
            ps.setString(10, ip);
            ps.setString(11, cut(userAgent, 500));
            try (ResultSet rs = ps.executeQuery()) {
                rs.next();
                return rs.getLong(1);
            }
        }
    }

    /** At each sign-in, the account follows the identity given by Google (email, name...). */
    public synchronized void refreshIdentity(final long accountId, final GoogleIdentity g) throws SQLException {
        try (PreparedStatement ps = connection().prepareStatement("UPDATE v3_accounts SET email = ?, email_verified = ?, display_name = ?, given_name = ?, "
                + "family_name = ?, picture = ?, locale = ?, hosted_domain = ?, last_login = now() WHERE id = ?")) {
            ps.setString(1, cut(g.email(), 320));
            ps.setBoolean(2, g.emailVerified());
            ps.setString(3, cut(g.name(), 200));
            ps.setString(4, cut(g.givenName(), 200));
            ps.setString(5, cut(g.familyName(), 200));
            ps.setString(6, cut(g.picture(), 1000));
            ps.setString(7, cut(g.locale(), 35));
            ps.setString(8, cut(g.hostedDomain(), 255));
            ps.setLong(9, accountId);
            ps.executeUpdate();
        }
    }

    /** Journal of the portal: sign-in, sign-up, sign-out, deletion... (never deleted). */
    public synchronized void logPortal(final Long accountId, final String sub, final String email, final String ip, final String userAgent,
                                       final String event) throws SQLException {
        try (PreparedStatement ps = connection().prepareStatement("INSERT INTO v3_logins (account_id, google_sub, email, ip, user_agent, event) VALUES (?, ?, ?, ?, ?, ?)")) {
            if (accountId == null) ps.setNull(1, java.sql.Types.BIGINT); else ps.setLong(1, accountId);
            ps.setString(2, sub);
            ps.setString(3, cut(email, 320));
            ps.setString(4, ip);
            ps.setString(5, cut(userAgent, 500));
            ps.setString(6, event);
            ps.executeUpdate();
        }
    }

    public record PortalSession(long accountId, String csrf) {}

    public synchronized void createPortalSession(final byte[] idHash, final long accountId, final String csrf, final long lifetimeSeconds,
                                                 final String ip, final String userAgent) throws SQLException {
        try (PreparedStatement ps = connection().prepareStatement("INSERT INTO v3_portal_sessions (id_hash, account_id, csrf, expires_at, ip, user_agent) "
                + "VALUES (?, ?, ?, now() + make_interval(secs => ?), ?, ?)")) {
            ps.setBytes(1, idHash);
            ps.setLong(2, accountId);
            ps.setString(3, csrf);
            ps.setLong(4, lifetimeSeconds);
            ps.setString(5, ip);
            ps.setString(6, cut(userAgent, 500));
            ps.executeUpdate();
        }
    }

    /** The portal session (of an active account), or null. */
    public synchronized PortalSession portalSession(final byte[] idHash) throws SQLException {
        try (PreparedStatement ps = connection().prepareStatement("SELECT s.account_id, s.csrf FROM v3_portal_sessions s JOIN v3_accounts a ON a.id = s.account_id "
                + "WHERE s.id_hash = ? AND s.expires_at > now() AND a.status <> 'DELETED'")) {
            ps.setBytes(1, idHash);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? new PortalSession(rs.getLong(1), rs.getString(2)) : null;
            }
        }
    }

    public synchronized void deletePortalSession(final byte[] idHash) throws SQLException {
        try (PreparedStatement ps = connection().prepareStatement("DELETE FROM v3_portal_sessions WHERE id_hash = ? OR expires_at < now()")) {
            ps.setBytes(1, idHash);
            ps.executeUpdate();
        }
    }

    /**
     * Deletes an account the GDPR way asked by the operator: the account can no longer be used (status DELETED, every token
     * revoked, portal sessions closed) but every row is kept, to answer later requests about it.
     */
    public synchronized void deleteAccount(final long accountId) throws SQLException {
        final Connection c = connection();
        c.setAutoCommit(false);
        try {
            try (PreparedStatement ps = c.prepareStatement("UPDATE v3_accounts SET status = 'DELETED', deleted_at = now(), "
                    + "deleted_google_sub = google_sub, google_sub = NULL WHERE id = ? AND status <> 'DELETED'")) {
                ps.setLong(1, accountId);
                ps.executeUpdate();
            }
            try (PreparedStatement ps = c.prepareStatement("UPDATE v3_tokens SET revoked_at = now(), revoked_by = 'account deleted' "
                    + "WHERE account_id = ? AND revoked_at IS NULL")) {
                ps.setLong(1, accountId);
                ps.executeUpdate();
            }
            try (PreparedStatement ps = c.prepareStatement("DELETE FROM v3_portal_sessions WHERE account_id = ?")) {
                ps.setLong(1, accountId);
                ps.executeUpdate();
            }
            c.commit();
        } catch (final SQLException ex) {
            c.rollback();
            throw ex;
        } finally {
            c.setAutoCommit(true);
        }
    }

    public synchronized java.util.List<TokenInfo> tokens(final long accountId) throws SQLException {
        final java.util.List<TokenInfo> out = new java.util.ArrayList<>();
        try (PreparedStatement ps = connection().prepareStatement("SELECT t.id, t.name, t.created_at, t.last_used, t.revoked_at, "
                + "(SELECT count(*) FROM v3_sessions s WHERE s.token_id = t.id), (SELECT count(*) FROM v3_connections c WHERE c.token_id = t.id) "
                + "FROM v3_tokens t WHERE t.account_id = ? ORDER BY t.revoked_at IS NOT NULL, t.created_at DESC")) {
            ps.setLong(1, accountId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) out.add(new TokenInfo(rs.getString(1), rs.getString(2), instant(rs, 3), instant(rs, 4), instant(rs, 5),
                        rs.getLong(6), rs.getLong(7)));
            }
        }
        return out;
    }

    public synchronized int activeTokenCount(final long accountId) throws SQLException {
        try (PreparedStatement ps = connection().prepareStatement("SELECT count(*) FROM v3_tokens WHERE account_id = ? AND revoked_at IS NULL")) {
            ps.setLong(1, accountId);
            try (ResultSet rs = ps.executeQuery()) {
                rs.next();
                return rs.getInt(1);
            }
        }
    }

    public synchronized void createToken(final String id, final long accountId, final String name, final byte[] kt, final String ip) throws SQLException {
        try (PreparedStatement ps = connection().prepareStatement("INSERT INTO v3_tokens (id, account_id, name, kt, created_ip) VALUES (?, ?, ?, ?, ?)")) {
            ps.setString(1, id);
            ps.setLong(2, accountId);
            ps.setString(3, cut(name, 100));
            ps.setBytes(4, kt);
            ps.setString(5, ip);
            ps.executeUpdate();
        }
    }

    /** Revokes a token of this account; false if it is not one of its active tokens. Running sessions stop at their next HELLO. */
    public synchronized boolean revokeToken(final long accountId, final String id) throws SQLException {
        try (PreparedStatement ps = connection().prepareStatement("UPDATE v3_tokens SET revoked_at = now(), revoked_by = 'user' "
                + "WHERE id = ? AND account_id = ? AND revoked_at IS NULL")) {
            ps.setString(1, id);
            ps.setLong(2, accountId);
            return ps.executeUpdate() == 1;
        }
    }

    public synchronized TokenInfo token(final long accountId, final String id) throws SQLException {
        for (final TokenInfo t : tokens(accountId)) if (t.id().equals(id)) return t;
        return null;
    }

    public synchronized java.util.List<SessionRow> sessions(final String tokenId, final int limit) throws SQLException {
        final java.util.List<SessionRow> out = new java.util.ArrayList<>();
        try (PreparedStatement ps = connection().prepareStatement("SELECT id, resolver, software, started_at, ended_at, end_reason, bytes_up, bytes_down "
                + "FROM v3_sessions WHERE token_id = ? ORDER BY started_at DESC LIMIT ?")) {
            ps.setString(1, tokenId);
            ps.setInt(2, limit);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) out.add(new SessionRow(rs.getString(1), rs.getString(2), rs.getString(3), instant(rs, 4), instant(rs, 5),
                        rs.getString(6), rs.getLong(7), rs.getLong(8)));
            }
        }
        return out;
    }

    public synchronized java.util.List<ConnectionRow> connections(final String tokenId, final int limit) throws SQLException {
        final java.util.List<ConnectionRow> out = new java.util.ArrayList<>();
        try (PreparedStatement ps = connection().prepareStatement("SELECT session_id, seq, host, port, address, opened_at, result, closed_at, bytes_up, bytes_down "
                + "FROM v3_connections WHERE token_id = ? ORDER BY opened_at DESC LIMIT ?")) {
            ps.setString(1, tokenId);
            ps.setInt(2, limit);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) out.add(new ConnectionRow(rs.getString(1), rs.getInt(2), rs.getString(3), rs.getInt(4), rs.getString(5),
                        instant(rs, 6), rs.getString(7), instant(rs, 8), rs.getLong(9), rs.getLong(10)));
            }
        }
        return out;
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

    /** Among these token ids, those that can no longer be used (revoked, or account not active). */
    public synchronized java.util.Set<String> v3Unusable(final java.util.Collection<String> ids) throws SQLException {
        final java.util.Set<String> out = new java.util.HashSet<>();
        try (PreparedStatement ps = connection().prepareStatement("SELECT t.id FROM v3_tokens t JOIN v3_accounts a ON a.id = t.account_id "
                + "WHERE t.id = ANY (?) AND (t.revoked_at IS NOT NULL OR a.status <> 'ACTIVE')")) {
            ps.setArray(1, connection().createArrayOf("text", ids.toArray()));
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) out.add(rs.getString(1));
            }
        }
        return out;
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
