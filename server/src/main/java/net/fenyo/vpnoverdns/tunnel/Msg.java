package net.fenyo.vpnoverdns.tunnel;

import java.io.ByteArrayOutputStream;
import java.net.InetAddress;
import java.nio.charset.StandardCharsets;
import java.util.Arrays;
import java.util.zip.Deflater;

/**
 * One message of the tunnel protocol: the client books it ("sz-" ticket), writes its bytes in any order
 * ("bf-...wr-"), polls until it is processed ("ck-"), reads the zlib-compressed reply ("rd-"/"rx-"/"ry-")
 * and acknowledges it ("ac"). Ported from net.fenyo.mail4hotspot.dns.Msg.
 */
public final class Msg {
    /** Processes a fully received message and returns its uncompressed reply. */
    public interface Processor {
        byte[] process(byte[] input, InetAddress address);
    }

    private static final byte[] E0 = { 'E', 0 };

    private final int inputSize;
    private final byte[] input;
    private final boolean[] received;
    private int bytesWritten = 0;
    private boolean processingStarted = false;
    private volatile byte[] output = null;
    private volatile long lastUse = System.currentTimeMillis();

    Msg(final int size) {
        inputSize = size;
        input = new byte[size];
        received = new boolean[size];
    }

    long getLastUse() {
        return lastUse;
    }

    boolean isProcessed() {
        lastUse = System.currentTimeMillis();
        return output != null;
    }

    int outputLength() {
        lastUse = System.currentTimeMillis();
        return output.length;
    }

    byte[] read(final int pos, final int size) throws TunnelException {
        lastUse = System.currentTimeMillis();
        final byte[] out = output;
        if (size == 0 || pos < 0 || pos + size > out.length) throw new TunnelException("output buffer too short");
        return Arrays.copyOfRange(out, pos, pos + size);
    }

    /**
     * Stores hex-encoded bytes at the given position. When the last missing byte arrives, the message is
     * handed to the executor, so that a slow command (TCP connect) never holds a DNS worker.
     */
    byte[] write(final int pos, final String contentHexa, final InetAddress address, final Processor processor,
                 final java.util.concurrent.Executor executor) throws TunnelException {
        lastUse = System.currentTimeMillis();
        if ((contentHexa.length() & 1) == 1) throw new TunnelException("invalid write length parity");
        final int contentLen = contentHexa.length() / 2;
        if (pos < 0 || pos + contentLen > inputSize)
            throw new TunnelException("invalid write length: pos=" + pos + " contentLen=" + contentLen + " input_size=" + inputSize);
        final boolean complete;
        synchronized (this) {
            for (int i = 0; i < contentLen; i++) {
                if (!received[pos + i]) {
                    input[pos + i] = (byte) Integer.parseInt(contentHexa.substring(2 * i, 2 * i + 2), 16);
                    received[pos + i] = true;
                    bytesWritten++;
                }
            }
            complete = bytesWritten == inputSize && !processingStarted;
            if (complete) processingStarted = true;
        }
        if (complete) executor.execute(() -> {
            byte[] reply;
            try {
                reply = processor.process(input, address);
            } catch (final RuntimeException ex) {
                java.util.logging.Logger.getLogger(Msg.class.getName()).log(java.util.logging.Level.WARNING, "message processing failed", ex);
                reply = "2§Error: exception".getBytes(StandardCharsets.UTF_8);
            }
            output = compress(reply);
            lastUse = System.currentTimeMillis();
        });
        return E0;
    }

    private static byte[] compress(final byte[] data) {
        final Deflater deflater = new Deflater();
        try {
            deflater.setInput(data);
            deflater.finish();
            final ByteArrayOutputStream out = new ByteArrayOutputStream(data.length / 2 + 64);
            final byte[] buf = new byte[4096];
            while (!deflater.finished()) {
                final int n = deflater.deflate(buf);
                out.write(buf, 0, n);
            }
            return out.toByteArray();
        } finally {
            deflater.end();
        }
    }
}
