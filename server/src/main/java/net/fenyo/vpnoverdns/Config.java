package net.fenyo.vpnoverdns;

import java.io.IOException;
import java.io.UncheckedIOException;
import java.net.InetAddress;
import java.net.UnknownHostException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Arrays;
import java.util.Locale;
import java.util.Set;
import java.util.stream.Collectors;

/** Runtime configuration, read from environment variables (see docker-compose.yml). */
public record Config(
        String zoneApex,
        String tunnelDomain,
        String bindAddress,
        int dnsPort,
        String dbUrl,
        String dbUser,
        String dbPassword,
        Path zoneFile,
        Set<Integer> allowedPorts,
        boolean anonymousEnabled,
        int anonymousMaxSeconds,
        int maxRelaysPerUser,
        int workers,
        /** secondary name servers: allowed to transfer the zone (AXFR over TCP) and sent a NOTIFY at startup */
        Set<InetAddress> secondaries,
        /** port of the account web service (getuuid, mobile-get-user), reverse-proxied by the web container */
        int webPort,
        /** loopback port of the CONNECT proxy used by "vpnoverdns.pl -i" (INITIALIZE uuid) */
        int connectProxyPort,
        /** TLS web server reached by the CONNECT proxy, host:port */
        String webBackendHost,
        int webBackendPort,
        /** protocol v3: sessions without token (port 22 only, limited lifetime) */
        boolean v3Anonymous,
        int v3AnonymousSeconds,
        int v3AnonymousSessionSeconds,
        /** protocol v3: allow IPv6 destinations (needs IPv6 egress for the container) */
        boolean v3Ipv6,
        /** protocol v3: message shown by clients when a session opens */
        String v3Motd) {

    public static Config fromEnv() {
        final String apex = env("DNS_ZONE", "vpnoverdns.com").toLowerCase(Locale.ROOT);
        final String tunnel = env("TUNNEL_DOMAIN", "tun." + apex).toLowerCase(Locale.ROOT);
        if (!tunnel.endsWith("." + apex)) throw new IllegalArgumentException("TUNNEL_DOMAIN must be inside DNS_ZONE");
        return new Config(
                apex,
                tunnel,
                env("DNS_BIND", "0.0.0.0"),
                Integer.parseInt(env("DNS_PORT", "53")),
                env("DB_URL", "jdbc:postgresql://db:5432/vpnoverdns"),
                env("DB_USER", "vpnoverdns"),
                secret("DB_PASSWORD"),
                Path.of(env("ZONE_FILE", "/etc/vpnoverdns/zone.txt")),
                Arrays.stream(env("ALLOWED_PORTS", "22").split("[ ,]+"))
                        .filter(s -> !s.isBlank()).map(Integer::valueOf).collect(Collectors.toUnmodifiableSet()),
                Boolean.parseBoolean(env("ANONYMOUS_ENABLED", "false")),
                Integer.parseInt(env("ANONYMOUS_MAX_SECONDS", "120")),
                Integer.parseInt(env("MAX_RELAYS_PER_USER", "16")),
                Integer.parseInt(env("DNS_WORKERS", "32")),
                Arrays.stream(env("SECONDARIES", "").split("[ ,]+"))
                        .filter(s -> !s.isBlank()).map(Config::address).collect(Collectors.toUnmodifiableSet()),
                Integer.parseInt(env("WEB_PORT", "8080")),
                Integer.parseInt(env("CONNECT_PROXY_PORT", "3130")),
                env("WEB_BACKEND", "web:443").replaceAll(":\\d+$", ""),
                Integer.parseInt(env("WEB_BACKEND", "web:443").replaceAll("^.*:", "")),
                Boolean.parseBoolean(env("V3_ANONYMOUS", "true")),
                Integer.parseInt(env("V3_ANONYMOUS_SECONDS", "120")),
                Integer.parseInt(env("V3_ANONYMOUS_SESSION_SECONDS", "900")),
                Boolean.parseBoolean(env("V3_IPV6", "false")),
                env("V3_MOTD", ""));
    }

    private static InetAddress address(final String literal) {
        try {
            return InetAddress.getByName(literal);
        } catch (final UnknownHostException ex) {
            throw new IllegalArgumentException("bad address in SECONDARIES: " + literal, ex);
        }
    }

    private static String env(final String key, final String def) {
        final String v = System.getenv(key);
        return v == null || v.isBlank() ? def : v.trim();
    }

    /** Reads KEY from the file named by KEY_FILE (docker secret) or, failing that, from KEY. */
    private static String secret(final String key) {
        final String file = System.getenv(key + "_FILE");
        if (file != null && !file.isBlank()) {
            try {
                return Files.readString(Path.of(file)).trim();
            } catch (final IOException ex) {
                throw new UncheckedIOException("can not read " + file, ex);
            }
        }
        return env(key, "");
    }
}
