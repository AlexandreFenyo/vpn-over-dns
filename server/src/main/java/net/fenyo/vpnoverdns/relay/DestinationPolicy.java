package net.fenyo.vpnoverdns.relay;

import java.net.Inet4Address;
import java.net.InetAddress;
import java.net.UnknownHostException;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Logger;

/**
 * Relays and v3 streams may only reach servers on the Internet: globally routable unicast addresses, never a private
 * network (RFC 1918, ULA...), loopback, link-local, nor the server's own addresses (SELF_ADDRESSES: its public IPv4
 * and IPv6 prefix; the containers reach the host through them). Jumps to private machines are done by the client
 * inside its SSH session (ProxyJump, -L), not by this server.
 */
public final class DestinationPolicy {
    private DestinationPolicy() {}

    private static final Logger log = Logger.getLogger(DestinationPolicy.class.getName());

    /** The server's own addresses (address, prefix length), from SELF_ADDRESSES ("a.b.c.d/32,2001:db8::/64"). */
    private static final List<Object[]> SELF = parseSelf(System.getenv("SELF_ADDRESSES"));

    private static List<Object[]> parseSelf(final String s) {
        final List<Object[]> l = new ArrayList<>();
        if (s == null) return l;
        for (final String e : s.split("[ ,]+")) {
            if (e.isBlank()) continue;
            try {
                final String[] p = e.split("/");
                final byte[] a = InetAddress.getByName(p[0]).getAddress();
                final int len = p.length > 1 ? Integer.parseInt(p[1]) : a.length * 8;
                l.add(new Object[] { a, len });
            } catch (final Exception ex) {
                log.severe("SELF_ADDRESSES: invalid entry " + e + ": " + ex);
            }
        }
        log.info("destinations refused as the server's own addresses: " + s);
        return l;
    }

    /** One of the server's own addresses. */
    public static boolean isSelf(final InetAddress addr) {
        final byte[] b = addr.getAddress();
        for (final Object[] e : SELF) {
            final byte[] a = (byte[]) e[0];
            final int len = (Integer) e[1];
            if (a.length != b.length) continue;
            boolean match = true;
            for (int i = 0; i < len && match; i++) {
                final int mask = 0x80 >> (i % 8);
                match = (a[i / 8] & mask) == (b[i / 8] & mask);
            }
            if (match) return true;
        }
        return false;
    }

    public static Inet4Address resolve(final String host) throws UnknownHostException {
        for (final InetAddress a : InetAddress.getAllByName(host)) if (a instanceof Inet4Address v4) return v4;
        throw new UnknownHostException("no IPv4 address for " + host);
    }

    /** Globally routable unicast address on the Internet, IPv4 or IPv6 (v3 streams), not the server itself. */
    public static boolean isPublic(final InetAddress a) {
        if (a instanceof Inet4Address v4) return isPublic(v4);
        final byte[] b = a.getAddress();
        if (b.length != 16 || a.isAnyLocalAddress() || a.isLoopbackAddress() || a.isLinkLocalAddress()
                || a.isSiteLocalAddress() || a.isMulticastAddress()) return false;
        if ((b[0] & 0xe0) != 0x20) return false;                                   // only 2000::/3 global unicast
        if ((b[0] & 0xff) == 0x20 && (b[1] & 0xff) == 0x01 && (b[2] & 0xff) == 0x0d && (b[3] & 0xff) == 0xb8)
            return false;                                                          // 2001:db8::/32 documentation
        if ((b[0] & 0xff) == 0x20 && (b[1] & 0xff) == 0x01 && b[2] == 0 && b[3] == 0) return false; // Teredo
        if ((b[0] & 0xff) == 0x20 && (b[1] & 0xff) == 0x02) return false;          // 6to4 (embeds any IPv4)
        return !isSelf(a);
    }

    public static boolean isPublic(final Inet4Address a) {
        if (a.isAnyLocalAddress() || a.isLoopbackAddress() || a.isLinkLocalAddress() || a.isSiteLocalAddress()
                || a.isMulticastAddress()) return false;                 // incl. RFC 1918 (site local)
        final byte[] b = a.getAddress();
        final int b0 = b[0] & 0xff, b1 = b[1] & 0xff, b2 = b[2] & 0xff;
        if (b0 == 0 || b0 >= 224) return false;                      // this network, multicast, reserved, broadcast
        if (b0 == 100 && (b1 & 0xc0) == 64) return false;            // 100.64.0.0/10 shared address space
        if (b0 == 192 && b1 == 0 && (b2 == 0 || b2 == 2)) return false; // 192.0.0.0/24, TEST-NET-1
        if (b0 == 198 && (b1 == 18 || b1 == 19)) return false;       // benchmarking
        if (b0 == 198 && b1 == 51 && b2 == 100) return false;        // TEST-NET-2
        if (b0 == 203 && b1 == 0 && b2 == 113) return false;         // TEST-NET-3
        return !isSelf(a);
    }
}
