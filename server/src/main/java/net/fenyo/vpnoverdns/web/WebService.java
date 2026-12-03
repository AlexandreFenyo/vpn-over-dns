package net.fenyo.vpnoverdns.web;

import java.io.IOException;
import java.net.InetSocketAddress;
import java.util.concurrent.Executors;
import java.util.logging.Logger;

import com.sun.net.httpserver.HttpServer;

/**
 * HTTP server of the web pages served by the Java server, reached through the Apache reverse proxy: the user portal
 * (/account/). The 2012 account services that gave the uuid of a legacy account (getuuid, mobile-get-user) were removed.
 */
public final class WebService {
    private static final Logger log = Logger.getLogger(WebService.class.getName());

    private final HttpServer server;

    public WebService(final int port) throws IOException {
        server = HttpServer.create(new InetSocketAddress(port), 32);
        server.setExecutor(Executors.newFixedThreadPool(4, r -> {
            final Thread t = new Thread(r, "web");
            t.setDaemon(true);
            return t;
        }));
    }

    /** The user portal (/account/) is served by this HTTP server. */
    public void add(final Portal portal) {
        portal.register(server);
    }

    public void start() {
        server.start();
        log.info("web service listening on port " + server.getAddress().getPort());
    }
}
