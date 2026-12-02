package net.fenyo.vpnoverdns.web;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.InetAddress;
import java.net.InetSocketAddress;
import java.net.ServerSocket;
import java.net.Socket;
import java.nio.charset.StandardCharsets;
import java.util.Locale;
import java.util.Set;
import java.util.concurrent.Semaphore;
import java.util.logging.Logger;

/**
 * Minimal HTTP CONNECT proxy on 127.0.0.1:3130 (inside the server container), the destination of the tunnel
 * opened by "vpnoverdns.pl -i" with the INITIALIZE uuid: LWP then sends "CONNECT www.vpnoverdns.com:443" and
 * talks TLS end to end with the web container. Only the web site itself can be reached.
 */
public final class ConnectProxy {
    private static final Logger log = Logger.getLogger(ConnectProxy.class.getName());
    private static final int MAX_HEADER = 8192;
    private static final int MAX_CONNECTIONS = 32;

    private final int port;
    private final Set<String> allowedTargets;
    private final String backendHost;
    private final int backendPort;
    private final Semaphore slots = new Semaphore(MAX_CONNECTIONS);

    /** @param apex zone apex: "apex:443" and "www.apex:443" are the only accepted CONNECT targets */
    public ConnectProxy(final int port, final String apex, final String backendHost, final int backendPort) {
        this.port = port;
        this.allowedTargets = Set.of(apex + ":443", "www." + apex + ":443");
        this.backendHost = backendHost;
        this.backendPort = backendPort;
    }

    public void start() throws IOException {
        final ServerSocket ss = new ServerSocket();
        ss.setReuseAddress(true);
        ss.bind(new InetSocketAddress(InetAddress.getLoopbackAddress(), port), 64);
        Thread.ofPlatform().daemon().name("connect-proxy").start(() -> {
            for (;;) {
                final Socket s;
                try {
                    s = ss.accept();
                } catch (final IOException ex) {
                    log.warning("CONNECT proxy accept: " + ex);
                    continue;
                }
                if (!slots.tryAcquire()) {
                    try { s.close(); } catch (final IOException ignored) { }
                    continue;
                }
                Thread.ofPlatform().daemon().name("connect-proxy-conn").start(() -> {
                    try {
                        serve(s);
                    } finally {
                        slots.release();
                    }
                });
            }
        });
        log.info("CONNECT proxy listening on 127.0.0.1:" + port + " -> " + backendHost + ":" + backendPort);
    }

    private void serve(final Socket client) {
        try (client) {
            client.setSoTimeout(30_000);
            final String header = readHeader(client.getInputStream());
            final String first = header == null ? "" : header.lines().findFirst().orElse("");
            final String[] parts = first.split(" ");
            final OutputStream out = client.getOutputStream();
            if (parts.length != 3 || !parts[0].equals("CONNECT") || !allowedTargets.contains(parts[1].toLowerCase(Locale.ROOT))) {
                log.info("CONNECT proxy: refused request [" + first.replaceAll("\\p{Cntrl}", "?") + "]");
                out.write("HTTP/1.1 403 Forbidden\r\nContent-Length: 0\r\nConnection: close\r\n\r\n".getBytes(StandardCharsets.US_ASCII));
                return;
            }
            try (Socket backend = new Socket()) {
                backend.connect(new InetSocketAddress(backendHost, backendPort), 10_000);
                backend.setSoTimeout(300_000);
                client.setSoTimeout(300_000);
                out.write("HTTP/1.1 200 Connection established\r\n\r\n".getBytes(StandardCharsets.US_ASCII));
                out.flush();
                final Thread up = Thread.ofPlatform().daemon().name("connect-proxy-up").start(() -> pipe(client, backend));
                pipe(backend, client);
                up.join(1000);
            }
        } catch (final IOException | InterruptedException ex) {
            log.fine("CONNECT proxy connection: " + ex);
        }
    }

    /** Reads the request header (up to the empty line) byte by byte, so that no TLS byte is consumed. */
    private static String readHeader(final InputStream in) throws IOException {
        final ByteArrayOutputStream buf = new ByteArrayOutputStream();
        int state = 0; // number of matched bytes of "\r\n\r\n"
        while (buf.size() < MAX_HEADER) {
            final int c = in.read();
            if (c < 0) return null;
            buf.write(c);
            state = (c == '\r' && (state == 0 || state == 2)) || (c == '\n' && (state == 1 || state == 3)) ? state + 1 : (c == '\r' ? 1 : 0);
            if (state == 4) return buf.toString(StandardCharsets.ISO_8859_1);
        }
        return null;
    }

    private static void pipe(final Socket from, final Socket to) {
        final byte[] b = new byte[8192];
        try {
            final InputStream in = from.getInputStream();
            final OutputStream out = to.getOutputStream();
            for (int n; (n = in.read(b)) >= 0; ) {
                out.write(b, 0, n);
                out.flush();
            }
        } catch (final IOException ignored) {
            // connection closed or timed out
        } finally {
            try { to.shutdownOutput(); } catch (final IOException ignored) { }
        }
    }
}
