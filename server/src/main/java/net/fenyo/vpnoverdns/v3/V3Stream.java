package net.fenyo.vpnoverdns.v3;

import java.io.IOException;
import java.net.InetAddress;
import java.net.InetSocketAddress;
import java.nio.ByteBuffer;
import java.nio.channels.SocketChannel;

/** TCP connection from the server to the destination of one v3 stream (IPv4 or IPv6). */
final class V3Stream {
    private static final int CONNECT_TIMEOUT_MS = 10_000;
    private static final int MAX_PENDING = 1 << 20;

    final int id;
    final InetAddress address;
    final int port;
    private SocketChannel channel;
    private final ByteBuffer readBuf = ByteBuffer.allocate(16 * 1024);
    private ByteBuffer pending = ByteBuffer.allocate(0);
    private boolean closeAfterFlush;
    private boolean outputShut;
    private boolean closed;
    long bytesIn, bytesOut;
    long opened = System.currentTimeMillis();
    int seq;                          // number of the connection in its session (token activity)
    Runnable onClose;                 // records the end of the connection (token activity), run once

    V3Stream(final int id, final InetAddress address, final int port) {
        this.id = id;
        this.address = address;
        this.port = port;
    }

    /** Blocking connect (called from the processing executor, not from a DNS worker). */
    void connect() throws IOException {
        final SocketChannel ch = SocketChannel.open();
        try {
            ch.socket().connect(new InetSocketAddress(address, port), CONNECT_TIMEOUT_MS);
            ch.configureBlocking(false);
            ch.socket().setTcpNoDelay(true);
        } catch (final IOException ex) {
            ch.close();
            throw ex;
        }
        synchronized (this) {
            if (closed) {
                ch.close();
                throw new IOException("stream closed while connecting");
            }
            channel = ch;
        }
    }

    synchronized boolean connected() {
        return channel != null && !closed;
    }

    /** @return available bytes (possibly none), or null on EOF / error. */
    synchronized byte[] read(final int max) {
        if (closed || channel == null) return closed ? null : new byte[0];
        try {
            readBuf.clear().limit(Math.min(max, readBuf.capacity()));
            final int n = channel.read(readBuf);
            if (n < 0) return null;
            final byte[] out = new byte[n];
            readBuf.flip().get(out);
            bytesIn += n;
            return out;
        } catch (final IOException ex) {
            close();
            return null;
        }
    }

    synchronized void write(final byte[] data) throws IOException {
        if (closed || channel == null) return;
        final ByteBuffer bb = ByteBuffer.allocate(pending.remaining() + data.length);
        bb.put(pending).put(data).flip();
        pending = bb;
        bytesOut += data.length;
        flush();
        if (pending.remaining() > MAX_PENDING) throw new IOException("destination does not read its data");
    }

    /**
     * Writes what the socket accepts. After a FIN from the client, shuts down our sending side once pending
     * data has been written (half-close, like TCP): the destination's answer is still read until its EOF.
     */
    synchronized void flush() {
        if (closed || channel == null) return;
        try {
            if (pending.hasRemaining()) channel.write(pending);
            if (!pending.hasRemaining() && closeAfterFlush && !outputShut) {
                channel.shutdownOutput();
                outputShut = true;
            }
        } catch (final IOException ex) {
            close();
        }
    }

    /** FIN from the client. */
    synchronized void finish() {
        closeAfterFlush = true;
        flush();
    }

    synchronized boolean closed() {
        return closed;
    }

    synchronized void close() {
        if (closed) return;
        closed = true;
        if (onClose != null) onClose.run();
        if (channel != null) try {
            channel.close();
        } catch (final IOException ignored) {
        }
    }
}
