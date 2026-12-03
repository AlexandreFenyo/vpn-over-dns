package net.fenyo.vpnoverdns.web;

import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.InetSocketAddress;
import java.net.URLDecoder;
import java.nio.charset.StandardCharsets;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.Executors;
import java.util.logging.Level;
import java.util.logging.Logger;

import com.sun.net.httpserver.HttpExchange;
import com.sun.net.httpserver.HttpServer;

import net.fenyo.vpnoverdns.db.Database;
import net.fenyo.vpnoverdns.db.Database.AuthResult;
import net.fenyo.vpnoverdns.db.Database.AuthStatus;

/**
 * Account web services of the legacy webapp (WebController), reached through the Apache reverse proxy
 * (https://www.vpnoverdns.com/mail4hotspot/app/...):
 * <ul>
 * <li>{@code getuuid}: HTML form, a user gets the uuid of his account from his username and password;</li>
 * <li>{@code mobile-get-user}: same thing as XML, used by "vpnoverdns.pl -i" through the DNS tunnel.</li>
 * </ul>
 * Passwords are never logged (the legacy server did log them).
 */
public final class WebService {
    private static final Logger log = Logger.getLogger(WebService.class.getName());
    private static final String PREFIX = "/mail4hotspot/app/";
    private static final int MAX_BODY = 4096;
    private static final long FAILURE_DELAY_MS = 1000;

    private final Database db;
    private final HttpServer server;

    public WebService(final Database db, final int port) throws IOException {
        this.db = db;
        server = HttpServer.create(new InetSocketAddress(port), 32);
        server.setExecutor(Executors.newFixedThreadPool(4, r -> {
            final Thread t = new Thread(r, "web");
            t.setDaemon(true);
            return t;
        }));
        server.createContext(PREFIX + "getuuid", ex -> handle(ex, false));
        server.createContext(PREFIX + "mobile-get-user", ex -> handle(ex, true));
    }

    /** The user portal (/account/) is served by the same HTTP server. */
    public void add(final Portal portal) {
        portal.register(server);
    }

    public void start() {
        server.start();
        log.info("account web service listening on port " + server.getAddress().getPort());
    }

    private void handle(final HttpExchange ex, final boolean xml) throws IOException {
        try (ex) {
            final String path = ex.getRequestURI().getPath();
            if (!path.equals(PREFIX + "getuuid") && !path.equals(PREFIX + "mobile-get-user")) {
                send(ex, 404, "text/plain", "not found\n");
                return;
            }
            // Apache (mod_proxy) adds the real client address; through the tunnel this is the server itself.
            final String forwarded = ex.getRequestHeaders().getFirst("X-Forwarded-For");
            final String client = forwarded != null ? forwarded : ex.getRemoteAddress().getAddress().getHostAddress();
            switch (ex.getRequestMethod()) {
                case "GET", "HEAD" -> send(ex, 200, "text/html; charset=utf-8", form(xml));
                case "POST" -> post(ex, xml, client);
                default -> send(ex, 405, "text/plain", "method not allowed\n");
            }
        } catch (final RuntimeException e) {
            log.log(Level.WARNING, "web request failed", e);
        }
    }

    private void post(final HttpExchange ex, final boolean xml, final String client) throws IOException {
        final Map<String, String> params;
        try (InputStream in = ex.getRequestBody()) {
            final byte[] body = in.readNBytes(MAX_BODY + 1);
            if (body.length > MAX_BODY) {
                send(ex, 413, "text/plain", "request too large\n");
                return;
            }
            params = parseForm(new String(body, StandardCharsets.UTF_8));
        }
        final String username = params.getOrDefault("username", "");
        final String password = params.getOrDefault("password", "");
        final String info = params.getOrDefault("info", "");

        int code;
        String status;
        String uuid = "";
        try {
            final AuthResult r = db.authenticate(username, password);
            code = switch (r.status()) {
                case OK -> 0;
                case BAD_PASSWORD -> 1;
                case NO_SUCH_USER -> 2;
            };
            status = switch (r.status()) {
                case OK -> "OK";
                case BAD_PASSWORD -> "invalid password";
                case NO_SUCH_USER -> "no such user";
            };
            if (r.status() == AuthStatus.OK) uuid = r.uuid();
        } catch (final Exception e) {
            log.log(Level.WARNING, "authentication failed", e);
            code = 3;
            status = "internal error";
        }
        log.info("TRACE: " + (xml ? "mobile-get-user" : "getuuid") + ";" + status + ";" + clean(username) + ";" + clean(info) + ";" + clean(client) + ";");
        if (code != 0) {
            try {
                Thread.sleep(FAILURE_DELAY_MS); // slows down password guessing
            } catch (final InterruptedException ie) {
                Thread.currentThread().interrupt();
            }
        }

        if (xml) {
            // same document as the legacy mobile-action-getuser.jsp (provider/email/login were mail settings)
            send(ex, 200, "text/xml; charset=utf-8", "<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n<results>\n"
                    + "  <statusCode>" + code + "</statusCode>\n"
                    + "  <statusString>" + esc(status) + "</statusString>\n"
                    + "  <provider></provider>\n  <email></email>\n  <login></login>\n"
                    + "  <uuid>" + esc(uuid) + "</uuid>\n</results>\n");
        } else if (code == 0) {
            send(ex, 200, "text/html; charset=utf-8", page("Authentication accepted",
                    "<p>Dear customer, your UUID is: <b><code>" + esc(uuid) + "</code></b></p>"
                    + "<p>Configure the Perl client with: <code>vpnoverdns.pl -u " + esc(uuid) + "</code></p>"));
        } else {
            send(ex, 200, "text/html; charset=utf-8", page("Authentication failure",
                    "<p>Sorry, these credentials do not match those of a VPN-over-DNS account.</p>"
                    + "<p><a href=\"getuuid\">Try again</a></p>"));
        }
    }

    private static String form(final boolean xml) {
        return page("Getting your UUID",
                "<p>Please, enter your credentials:</p>"
                + "<form method=\"POST\" action=\"" + (xml ? "mobile-get-user" : "getuuid") + "\">"
                + "<p><label>username: <input type=\"text\" name=\"username\" autocomplete=\"username\"></label></p>"
                + "<p><label>password: <input type=\"password\" name=\"password\" autocomplete=\"current-password\"></label></p>"
                + "<p><input type=\"submit\" value=\"submit\"></p></form>");
    }

    private static String page(final String title, final String body) {
        return "<!DOCTYPE html>\n<html lang=\"en\"><head><meta charset=\"utf-8\">"
                + "<meta name=\"viewport\" content=\"width=device-width, initial-scale=1\">"
                + "<title>" + esc(title) + "</title></head><body>\n<h1>" + esc(title) + "</h1>\n" + body
                + "\n<p><a href=\"/\">Back to the VPN-over-DNS web site</a></p>\n</body></html>\n";
    }

    private static Map<String, String> parseForm(final String body) {
        final Map<String, String> map = new HashMap<>();
        for (final String pair : body.split("&")) {
            if (pair.isEmpty()) continue;
            final int eq = pair.indexOf('=');
            try {
                final String k = URLDecoder.decode(eq < 0 ? pair : pair.substring(0, eq), StandardCharsets.UTF_8);
                final String v = eq < 0 ? "" : URLDecoder.decode(pair.substring(eq + 1), StandardCharsets.UTF_8);
                map.putIfAbsent(k, v);
            } catch (final IllegalArgumentException ignored) {
                // malformed %-escape: parameter ignored
            }
        }
        return map;
    }

    /** For log lines: no control characters (log forging), bounded length. */
    private static String clean(final String s) {
        final String c = s.replaceAll("\\p{Cntrl}", "?");
        return c.length() > 64 ? c.substring(0, 64) + "..." : c;
    }

    private static String esc(final String s) {
        return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;");
    }

    private static void send(final HttpExchange ex, final int status, final String type, final String body) throws IOException {
        final byte[] b = body.getBytes(StandardCharsets.UTF_8);
        ex.getResponseHeaders().set("Content-Type", type);
        ex.getResponseHeaders().set("Cache-Control", "no-store");
        final boolean head = ex.getRequestMethod().equals("HEAD");
        ex.sendResponseHeaders(status, head ? -1 : b.length);
        if (!head) try (OutputStream out = ex.getResponseBody()) {
            out.write(b);
        }
    }
}
