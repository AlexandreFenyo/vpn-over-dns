package net.fenyo.vpnoverdns.dns;

import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.EOFException;
import java.io.IOException;
import java.net.DatagramPacket;
import java.net.DatagramSocket;
import java.net.InetAddress;
import java.net.InetSocketAddress;
import java.net.ServerSocket;
import java.net.Socket;
import java.net.SocketTimeoutException;
import java.util.List;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.ThreadLocalRandom;
import java.util.concurrent.Semaphore;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicLong;
import java.util.logging.Level;
import java.util.logging.Logger;

import net.fenyo.vpnoverdns.Config;
import net.fenyo.vpnoverdns.tunnel.TunnelException;
import net.fenyo.vpnoverdns.tunnel.TunnelHandler;

/** Authoritative DNS server over UDP and TCP: tunnel queries first, then the static zone. */
public final class DnsServer {
    private static final Logger log = Logger.getLogger(DnsServer.class.getName());
    private static final int MAX_TCP_CONNECTIONS = 64;

    private final Config config;
    private final Zone zone;
    private final TunnelHandler tunnel;
    private final net.fenyo.vpnoverdns.v3.V3Handler v3;
    private final ThreadPoolExecutor workers;
    private final Semaphore tcpSlots = new Semaphore(MAX_TCP_CONNECTIONS);
    private final AtomicLong dropped = new AtomicLong();
    private final AtomicLong queries = new AtomicLong();
    private DatagramSocket udp;
    private ServerSocket tcp;

    public DnsServer(final Config config, final Zone zone, final TunnelHandler tunnel, final net.fenyo.vpnoverdns.v3.V3Handler v3) {
        this.config = config;
        this.zone = zone;
        this.tunnel = tunnel;
        this.v3 = v3;
        // bounded pool and queue: under flood, datagrams are dropped instead of exhausting memory
        workers = new ThreadPoolExecutor(config.workers(), config.workers(), 60, TimeUnit.SECONDS,
                new ArrayBlockingQueue<>(4096), r -> {
                    final Thread t = new Thread(r, "dns-worker");
                    t.setDaemon(true);
                    return t;
                }, (r, ex) -> dropped.incrementAndGet());
    }

    public long queries() { return queries.get(); }
    public long dropped() { return dropped.get(); }

    public void start() throws IOException {
        final InetSocketAddress bind = new InetSocketAddress(InetAddress.getByName(config.bindAddress()), config.dnsPort());
        udp = new DatagramSocket(bind);
        udp.setReceiveBufferSize(1 << 20);
        tcp = new ServerSocket();
        tcp.setReuseAddress(true);
        tcp.bind(bind, 128);
        Thread.ofPlatform().name("dns-udp").start(this::udpLoop);
        Thread.ofPlatform().name("dns-tcp").start(this::tcpLoop);
        if (!config.secondaries().isEmpty()) Thread.ofPlatform().daemon().name("dns-notify").start(this::notifySecondaries);
        log.info("DNS server listening on " + bind + " (UDP+TCP), zone " + config.zoneApex() + ", tunnel " + config.tunnelDomain());
    }

    private void udpLoop() {
        for (;;) {
            final byte[] buf = new byte[4096];
            final DatagramPacket packet = new DatagramPacket(buf, buf.length);
            try {
                udp.receive(packet);
            } catch (final IOException ex) {
                if (udp.isClosed()) return;
                log.log(Level.WARNING, "UDP receive", ex);
                continue;
            }
            workers.execute(() -> {
                final byte[] answer = process(buf, packet.getLength(), packet.getAddress(), false);
                if (answer == null) return;
                try {
                    udp.send(new DatagramPacket(answer, answer.length, packet.getSocketAddress()));
                } catch (final IOException ex) {
                    log.fine("UDP send: " + ex);
                }
            });
        }
    }

    private void tcpLoop() {
        for (;;) {
            final Socket s;
            try {
                s = tcp.accept();
            } catch (final IOException ex) {
                if (tcp.isClosed()) return;
                log.log(Level.WARNING, "TCP accept", ex);
                continue;
            }
            if (!tcpSlots.tryAcquire()) {
                try { s.close(); } catch (final IOException ignored) { }
                continue;
            }
            Thread.ofPlatform().daemon().name("dns-tcp-conn").start(() -> {
                try (s) {
                    s.setSoTimeout(10_000);
                    final DataInputStream in = new DataInputStream(s.getInputStream());
                    final DataOutputStream out = new DataOutputStream(s.getOutputStream());
                    for (;;) {
                        final int len = in.readUnsignedShort();
                        final byte[] buf = in.readNBytes(len);
                        if (buf.length != len) return;
                        final List<byte[]> transfer = transfer(buf, len, s.getInetAddress());
                        if (transfer != null) {
                            s.setSoTimeout(60_000);
                            for (final byte[] m : transfer) {
                                out.writeShort(m.length);
                                out.write(m);
                            }
                            out.flush();
                            continue;
                        }
                        final byte[] answer = process(buf, len, s.getInetAddress(), true);
                        if (answer == null) continue;
                        out.writeShort(answer.length);
                        out.write(answer);
                        out.flush();
                    }
                } catch (final EOFException | SocketTimeoutException ignored) {
                } catch (final IOException ex) {
                    log.fine("TCP connection: " + ex);
                } finally {
                    tcpSlots.release();
                }
            });
        }
    }

    /** @return the messages of a zone transfer (or a single REFUSED), or null if this is not a transfer request. */
    private List<byte[]> transfer(final byte[] buf, final int len, final InetAddress client) {
        final DnsQuery q;
        try {
            q = DnsQuery.parse(buf, len);
        } catch (final DnsException ex) {
            return null;
        }
        if (q.isResponse() || q.opcode != DnsQuery.OPCODE_QUERY || !zone.isTransfer(q)) return null;
        queries.incrementAndGet();
        if (!config.secondaries().contains(client)) {
            log.info("zone transfer refused to " + client.getHostAddress());
            return List.of(Zone.refused(q));
        }
        final List<byte[]> messages = zone.axfr(q);
        log.info("zone transfer (serial " + zone.serial() + ", " + messages.size() + " messages) to " + client.getHostAddress());
        return messages;
    }

    /** Sends a NOTIFY to each secondary, now and again 30 s later (UDP may be lost; they also poll every refresh). */
    private void notifySecondaries() {
        for (int round = 0; round < 2; round++) {
            for (final InetAddress secondary : config.secondaries()) {
                final byte[] msg = zone.notifyMessage(ThreadLocalRandom.current().nextInt(0x10000));
                try {
                    udp.send(new DatagramPacket(msg, msg.length, new InetSocketAddress(secondary, 53)));
                    if (round == 0) log.info("NOTIFY (serial " + zone.serial() + ") sent to " + secondary.getHostAddress());
                } catch (final IOException ex) {
                    log.warning("NOTIFY to " + secondary.getHostAddress() + ": " + ex);
                }
            }
            try {
                Thread.sleep(30_000);
            } catch (final InterruptedException ex) {
                return;
            }
        }
    }

    /** @return the answer to send, or null to stay silent. */
    byte[] process(final byte[] buf, final int len, final InetAddress client, final boolean overTcp) {
        queries.incrementAndGet();
        final DnsQuery q;
        try {
            q = DnsQuery.parse(buf, len);
        } catch (final DnsException ex) {
            if (len >= 12 && (buf[2] & 0x80) == 0) return Zone.formErr(buf, len);
            return null;
        }
        if (q.isResponse()) return null;
        if (q.opcode != DnsQuery.OPCODE_QUERY) return Zone.notImp(q);
        if (q.qtype == DnsQuery.TYPE_AXFR || q.qtype == DnsQuery.TYPE_IXFR) return Zone.refused(q); // TCP only, see transfer()

        // v3 first: the legacy handler would also accept the "v3" version label
        if (v3 != null && v3.accepts(q)) {
            try {
                return v3.handle(q, client, overTcp);
            } catch (final RuntimeException ex) {
                log.log(Level.WARNING, "v3 query failed (" + q.qname + ")", ex);
                return null;
            }
        }
        if (tunnel.accepts(q)) {
            try {
                return tunnel.handle(q, client);
            } catch (final TunnelException | RuntimeException ex) {
                log.fine("tunnel query dropped (" + q.qname + "): " + ex);
                return null;
            }
        }
        final int max = overTcp ? 65535 : (q.edns ? Math.min(q.ednsUdpSize, 1232) : 512);
        return zone.respond(q, max);
    }
}
