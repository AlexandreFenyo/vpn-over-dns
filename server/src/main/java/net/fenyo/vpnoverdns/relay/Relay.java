package net.fenyo.vpnoverdns.relay;

import java.io.IOException;
import java.net.Inet4Address;
import java.net.InetSocketAddress;
import java.nio.ByteBuffer;
import java.nio.channels.SocketChannel;

/** One TCP connection from the server to the real destination (ported from HttpProxy). */
public final class Relay {
    private static final int CONNECT_TIMEOUT_MS = 10_000;
    private static final int MAX_PENDING = 1 << 20;

    private final int id;
    private final String uuid;
    private final Inet4Address remoteHost;
    private final int remotePort;
    private final long firstUse = System.currentTimeMillis();
    private volatile long lastUse = firstUse;
    private final SocketChannel channel;
    /** Max bytes returned to the client per SocketData reply: small keeps ssh responsive. */
    private final ByteBuffer fromSocket = ByteBuffer.allocate(4096);
    private byte[] toSocket = new byte[0];
    private boolean closed = false;

    Relay(final int id, final String uuid, final Inet4Address remoteHost, final int remotePort) throws IOException {
        this.id = id;
        this.uuid = uuid;
        this.remoteHost = remoteHost;
        this.remotePort = remotePort;
        channel = SocketChannel.open();
        try {
            channel.socket().connect(new InetSocketAddress(remoteHost, remotePort), CONNECT_TIMEOUT_MS);
            channel.configureBlocking(false);
        } catch (final IOException ex) {
            channel.close();
            throw ex;
        }
    }

    public int id() { return id; }
    public String uuid() { return uuid; }
    public int remotePort() { return remotePort; }
    public Inet4Address remoteHost() { return remoteHost; }
    public long firstUse() { return firstUse; }
    long lastUse() { return lastUse; }

    /** @return bytes available from the destination (possibly none), or null on EOF. */
    public synchronized byte[] receive() throws IOException {
        lastUse = System.currentTimeMillis();
        if (closed) return null;
        try {
            final int n = channel.read(fromSocket);
            if (n == -1) return null;
            fromSocket.flip();
            final byte[] out = new byte[fromSocket.remaining()];
            fromSocket.get(out);
            fromSocket.clear();
            return out;
        } catch (final IOException ex) {
            close();
            throw ex;
        }
    }

    /** Sends bytes to the destination; what the socket does not accept now is kept for the next call. */
    public synchronized void send(final byte[] data) throws IOException {
        lastUse = System.currentTimeMillis();
        if (closed) return;
        try {
            final ByteBuffer bb = ByteBuffer.allocate(toSocket.length + data.length);
            bb.put(toSocket).put(data).flip();
            channel.write(bb);
            toSocket = new byte[bb.remaining()];
            bb.get(toSocket);
            if (toSocket.length > MAX_PENDING) throw new IOException("destination does not read its data");
        } catch (final IOException ex) {
            close();
            throw ex;
        }
    }

    public synchronized void close() {
        if (closed) return;
        closed = true;
        try {
            channel.close();
        } catch (final IOException ignored) {
        }
    }
}
