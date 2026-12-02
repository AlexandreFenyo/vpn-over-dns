package net.fenyo.vpnoverdns;

import java.io.IOException;
import java.net.Inet4Address;
import java.net.InetAddress;
import java.nio.charset.StandardCharsets;
import java.util.Arrays;
import java.util.logging.Level;
import java.util.logging.Logger;

import net.fenyo.vpnoverdns.db.Database;
import net.fenyo.vpnoverdns.db.Database.Ip;
import net.fenyo.vpnoverdns.db.Database.IpType;
import net.fenyo.vpnoverdns.db.Database.User;
import net.fenyo.vpnoverdns.db.Database.UserType;
import net.fenyo.vpnoverdns.relay.DestinationPolicy;
import net.fenyo.vpnoverdns.relay.Relay;
import net.fenyo.vpnoverdns.relay.RelayRegistry;
import net.fenyo.vpnoverdns.tunnel.Msg;

/**
 * Message-level commands, ported from AdvancedServicesImpl and restricted to TCP tunneling:
 * GetMessage, ConnectSocket, SocketData, ClosedSocket. Mail commands are no longer served.
 * <p>
 * A text message is [0][UTF-8 "uuid§Command§args..."]. A binary message is [n][n bytes of UTF-8 header][data].
 */
public final class Commands implements Msg.Processor {
    private static final Logger log = Logger.getLogger(Commands.class.getName());
    private static final String SEP = "§";
    /** the INITIALIZE uuid is shared by all clients running "vpnoverdns.pl -i" */
    private static final int MAX_INITIALIZE_RELAYS = 64;

    // reply codes (VpnCode.java)
    static final int SRV2CLT_OK = 0, SRV2CLT_NO_SUCH_COMMAND = 1, SRV2CLT_EXCEPTION = 2, SRV2CLT_ERROR = 6,
            SRV2CLT_SOCKET_ID = 8, SRV2CLT_BAD_USER = 9;

    private final Config config;
    private final Database db;
    private final RelayRegistry relays;

    private final net.fenyo.vpnoverdns.tunnel.LegacyActivity activity;

    public Commands(final Config config, final Database db, final RelayRegistry relays,
                    final net.fenyo.vpnoverdns.tunnel.LegacyActivity activity) {
        this.activity = activity;
        this.config = config;
        this.db = db;
        this.relays = relays;
    }

    private record BinaryReply(String text, byte[] data) {}

    @Override
    public byte[] process(final byte[] input, final InetAddress address) {
        if (input.length == 0) throw new IllegalArgumentException("empty message");
        if (input[0] == 0) {
            final String query = new String(input, 1, input.length - 1, StandardCharsets.UTF_8);
            return processQuery(query, address).getBytes(StandardCharsets.UTF_8);
        }
        final int headerLen = input[0] & 0xff;
        if (1 + headerLen > input.length) throw new IllegalArgumentException("invalid binary header length");
        final String query = new String(input, 1, headerLen, StandardCharsets.UTF_8);
        final BinaryReply reply = processBinary(query, Arrays.copyOfRange(input, 1 + headerLen, input.length), address);
        final byte[] text = reply.text.getBytes(StandardCharsets.UTF_8);
        if (text.length > 255) throw new IllegalStateException("reply string too long");
        final byte[] out = new byte[1 + text.length + reply.data.length];
        out[0] = (byte) text.length;
        System.arraycopy(text, 0, out, 1, text.length);
        System.arraycopy(reply.data, 0, out, 1 + text.length, reply.data.length);
        return out;
    }

    private static boolean anonymousLike(final User user) {
        return user.type() == UserType.ANONYMOUS || user.type() == UserType.INITIALIZE;
    }

    String processQuery(final String query, final InetAddress address) {
        final String addr = address.getHostAddress();
        try {
            final Ip ip = db.ip(addr);
            if (ip != null && ip.watch()) log.info("TRACE: watch ip;process query;" + addr + ";");

            final String[] fields = query.split(SEP);
            if (fields.length < 2) throw new IllegalArgumentException("malformed query");
            final String uuid = fields[0];
            final User user = db.userByUuid(uuid);
            activity.message(uuid, user == null ? null : user.username(), address,
                    fields[1] + (fields[1].equals("ConnectSocket") && fields.length >= 4 ? " " + fields[3] + ":" + fields[2] : ""));
            if (user == null) throw new IllegalArgumentException("unknown uuid " + uuid.replaceAll("[^\\x21-\\x7e]", "?"));
            final String username = user.username();
            if (user.watch()) log.info("TRACE: watch user;process query;" + username + ";" + addr + ";");

            if (fields[1].equals("GetMessage")) {
                if (!anonymousLike(user) && user.message() != null && !user.message().isEmpty())
                    return SRV2CLT_OK + SEP + "message for user " + username + ": " + user.message();
                if (ip != null && ip.message() != null && !ip.message().isEmpty())
                    return SRV2CLT_OK + SEP + "message for anonymous user from IP " + ip.ip() + ": " + ip.message();
                return SRV2CLT_OK + SEP;
            }

            if (user.type() == UserType.BLOCKED) throw new SecurityException("query from blocked user " + username);
            if (anonymousLike(user) && ip != null && ip.type() == IpType.BLOCKED) throw new SecurityException("query from blocked ip " + addr);

            switch (fields[1]) {
                case "ConnectSocket": {
                    if (fields.length < 4) throw new IllegalArgumentException("malformed ConnectSocket");
                    final int port = Integer.parseInt(fields[2]);
                    final String host = fields[3];
                    log.info("TRACE: ConnectSocket;" + username + ";" + port + ";" + host + ";" + addr + ";");
                    if (user.type() == UserType.INITIALIZE) return connectInitialize(uuid, host, port, addr);
                    switch (user.type()) {
                        case ANONYMOUS -> {
                            if (!config.anonymousEnabled()) throw new SecurityException("anonymous access disabled");
                            if (port != 22) throw new SecurityException("invalid remote port " + port + " for anonymous user");
                        }
                        case NORMAL, TRIAL -> {
                            if (!config.allowedPorts().contains(port)) throw new SecurityException("invalid remote port " + port + " for " + username);
                        }
                        default -> throw new SecurityException("account type " + user.type() + " can not open sockets");
                    }
                    final Inet4Address dest = DestinationPolicy.resolve(host);
                    if (!DestinationPolicy.isPublic(dest)) throw new SecurityException("destination not allowed: " + dest.getHostAddress());
                    if (relays.countFor(uuid) >= config.maxRelaysPerUser()) throw new SecurityException("too many sockets for " + username);
                    final Relay relay = relays.create(uuid, dest, port);
                    log.info("TRACE: ConnectSocket id;" + username + ";" + port + ";" + dest.getHostAddress() + ";" + relay.id() + ";" + addr + ";");
                    return SRV2CLT_SOCKET_ID + SEP + relay.id();
                }
                case "ClosedSocket": {
                    final int id = Integer.parseInt(fields[2]);
                    log.info("TRACE: ClosedSocket;" + username + ";" + id + ";" + addr + ";");
                    final Relay relay = relays.get(id);
                    if (relay == null || !relay.uuid().equals(uuid)) return SRV2CLT_ERROR + SEP + "Error: no such id";
                    relays.remove(id);
                    return SRV2CLT_OK + SEP + "OK";
                }
                case "CheckMails", "SendMail", "GetNMails", "GetNewMail":
                    return SRV2CLT_NO_SUCH_COMMAND + SEP + "Error: mail service not available";
                default:
                    return SRV2CLT_NO_SUCH_COMMAND + SEP + "Error: no such command";
            }
        } catch (final Exception ex) {
            log.warning("query from " + addr + " failed: " + ex);
            return SRV2CLT_EXCEPTION + SEP + "Error: exception";
        }
    }

    /**
     * "vpnoverdns.pl -i" (INITIALIZE uuid, shared by every client) tunnels to 127.0.0.1:3130 on the server, an
     * HTTP CONNECT proxy that only reaches the web site (127.0.0.1:443 for very old LWP versions, which talk TLS
     * directly: mapped to the web container). Nothing else is reachable with this uuid.
     */
    private String connectInitialize(final String uuid, final String host, final int port, final String addr) throws IOException {
        if (!host.equals("127.0.0.1") && !host.equalsIgnoreCase("localhost")) throw new SecurityException("initialize: invalid host " + host);
        final Inet4Address dest;
        final int destPort;
        if (port == 3130) {
            dest = (Inet4Address) InetAddress.getByName("127.0.0.1");
            destPort = config.connectProxyPort();
        } else if (port == 443) {
            dest = DestinationPolicy.resolve(config.webBackendHost());
            destPort = config.webBackendPort();
        } else {
            throw new SecurityException("initialize: invalid remote port " + port);
        }
        if (relays.countFor(uuid) >= MAX_INITIALIZE_RELAYS) throw new SecurityException("too many initialize sockets");
        final Relay relay = relays.create(uuid, dest, destPort);
        log.info("TRACE: ConnectSocket id;initialize;" + port + ";" + dest.getHostAddress() + ":" + destPort + ";" + relay.id() + ";" + addr + ";");
        return SRV2CLT_SOCKET_ID + SEP + relay.id();
    }

    private BinaryReply processBinary(final String query, final byte[] data, final InetAddress address) {
        final String addr = address.getHostAddress();
        try {
            final Ip ip = db.ip(addr);
            db.addIpBytes(addr, 0, 0);
            final String[] fields = query.split(SEP);
            if (fields.length < 3) throw new IllegalArgumentException("malformed binary query");
            final String uuid = fields[0];
            final User user = db.userByUuid(uuid);
            activity.message(uuid, user == null ? null : user.username(), address, fields[1]);
            if (user == null) throw new IllegalArgumentException("unknown uuid " + uuid.replaceAll("[^\\x21-\\x7e]", "?"));
            if (user.type() == UserType.BLOCKED) throw new SecurityException("binary query from blocked user " + user.username());
            if (anonymousLike(user) && ip != null && ip.type() == IpType.BLOCKED) throw new SecurityException("binary query from blocked ip " + addr);

            if (!fields[1].equals("SocketData")) return new BinaryReply(SRV2CLT_NO_SUCH_COMMAND + SEP + "Error: no such command", new byte[0]);

            if ((!anonymousLike(user) && user.slowdown()) || (anonymousLike(user) && ip != null && ip.type() == IpType.SLOWDOWN))
                Thread.sleep(2000);

            final int id = Integer.parseInt(fields[2]);
            final Relay relay = relays.get(id);
            if (relay == null) {
                log.fine("bad socket id " + id + " for " + user.username());
                return new BinaryReply(SRV2CLT_BAD_USER + SEP + "Error: bad proxy for this user", new byte[0]);
            }
            if (!relay.uuid().equals(uuid)) {
                log.warning("socket " + id + " used by another user: " + user.username());
                return new BinaryReply(SRV2CLT_BAD_USER + SEP + "Error: bad user", new byte[0]);
            }
            if (user.type() == UserType.ANONYMOUS
                    && System.currentTimeMillis() - relay.firstUse() > config.anonymousMaxSeconds() * 1000L) {
                relays.remove(id);
                return new BinaryReply(SRV2CLT_EXCEPTION + SEP + "Error: anonymous SSH session expired after "
                        + config.anonymousMaxSeconds() + " seconds", new byte[0]);
            }

            final byte[] fromRemote;
            try {
                fromRemote = relay.receive();
            } catch (final IOException ex) {
                relays.remove(id);
                return new BinaryReply(SRV2CLT_EXCEPTION + SEP + "Error: exception", new byte[0]);
            }
            if (fromRemote == null) {
                relays.remove(id);
                return new BinaryReply(SRV2CLT_EXCEPTION + SEP + "Error: EOF", new byte[0]);
            }
            db.addUserBytes(user.id(), fromRemote.length, data.length);
            db.addIpBytes(addr, fromRemote.length, data.length);
            if (data.length != 0) {
                try {
                    relay.send(data);
                } catch (final IOException ex) {
                    // same as the legacy server: report OK now, the next receive() will return EOF
                    log.fine("send to relay " + id + " failed: " + ex);
                }
            }
            return new BinaryReply(SRV2CLT_OK + SEP + "OK", fromRemote);
        } catch (final InterruptedException ex) {
            Thread.currentThread().interrupt();
            return new BinaryReply(SRV2CLT_EXCEPTION + SEP + "Error: exception", new byte[0]);
        } catch (final Exception ex) {
            log.log(Level.WARNING, "binary query from " + addr + " failed: " + ex);
            return new BinaryReply(SRV2CLT_EXCEPTION + SEP + "Error: exception", new byte[0]);
        }
    }
}
