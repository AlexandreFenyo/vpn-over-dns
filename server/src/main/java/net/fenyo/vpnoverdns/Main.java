package net.fenyo.vpnoverdns;

import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;
import java.util.logging.Level;
import java.util.logging.Logger;

import net.fenyo.vpnoverdns.db.Database;
import net.fenyo.vpnoverdns.dns.DnsServer;
import net.fenyo.vpnoverdns.dns.Zone;
import net.fenyo.vpnoverdns.relay.RelayRegistry;
import net.fenyo.vpnoverdns.tunnel.MsgStore;
import net.fenyo.vpnoverdns.tunnel.LegacyActivity;
import net.fenyo.vpnoverdns.tunnel.TunnelHandler;
import net.fenyo.vpnoverdns.v3.V3Activity;
import net.fenyo.vpnoverdns.v3.V3Handler;
import net.fenyo.vpnoverdns.web.Portal;
import net.fenyo.vpnoverdns.web.WebService;

public final class Main {
    private static final Logger log = Logger.getLogger(Main.class.getName());

    public static void main(final String[] args) throws Exception {
        System.setProperty("java.util.logging.SimpleFormatter.format", "%1$tF %1$tT %4$-7s [%3$s] %5$s%6$s%n");
        final Level level = Level.parse(System.getenv().getOrDefault("LOG_LEVEL", "INFO"));
        final Logger root = Logger.getLogger("");
        root.setLevel(level);
        for (final var h : root.getHandlers()) h.setLevel(level);

        final Config config = Config.fromEnv();
        final Database db = new Database(config);
        db.waitUntilReady();
        db.ensureSchema();
        db.refreshIps();

        final Zone zone = Zone.load(config.zoneFile(), config.zoneApex(), config.tunnelDomain());
        final RelayRegistry relays = new RelayRegistry();
        final MsgStore messages = new MsgStore(20_000, 64 * 1024);
        final ExecutorService processing = Executors.newFixedThreadPool(16, r -> {
            final Thread t = new Thread(r, "msg-processing");
            t.setDaemon(true);
            return t;
        });
        final LegacyActivity legacyActivity = new LegacyActivity();
        final Commands commands = new Commands(config, db, relays, legacyActivity);
        final TunnelHandler tunnel = new TunnelHandler(config.tunnelDomain(), messages, commands, processing, legacyActivity);
        final V3Activity activity = new V3Activity(db);
        final V3Handler v3 = new V3Handler(config.tunnelDomain(), db, processing, new V3Handler.Settings(
                config.v3Anonymous(), config.v3AnonymousSeconds(), config.v3AnonymousSessionSeconds(), config.v3Ipv6(), config.v3Motd(),
                config.v3DemoHost().isEmpty() || config.v3DemoTarget().isEmpty() ? null : new V3Handler.Demo(config.v3DemoHost(),
                        config.v3DemoTarget().replaceAll(":\\d+$", ""), Integer.parseInt(config.v3DemoTarget().replaceAll("^.*:", "")),
                        config.v3DemoAccounts())), activity);
        final DnsServer server = new DnsServer(config, zone, tunnel, v3);

        final ScheduledExecutorService scheduler = Executors.newSingleThreadScheduledExecutor();
        scheduler.scheduleWithFixedDelay(() -> safe(() -> { messages.sweep(); relays.sweep(); }), 60, 60, TimeUnit.SECONDS);
        scheduler.scheduleWithFixedDelay(() -> safe(() -> { db.flushStats(); db.refreshIps(); db.flushLegacy(legacyActivity); }), 30, 30, TimeUnit.SECONDS);
        scheduler.scheduleWithFixedDelay(() -> safe(() -> { v3.flushUsage(); v3.closeRevoked(); v3.sweep(); }), 10, 10, TimeUnit.SECONDS);
        scheduler.scheduleWithFixedDelay(() -> safe(activity::flush), 5, 5, TimeUnit.SECONDS);
        scheduler.scheduleWithFixedDelay(() -> safe(() -> log.info("stats: queries=" + server.queries() + " dropped="
                + server.dropped() + " messages=" + messages.size() + " relays=" + relays.size()
                + " v3sessions=" + v3.sessionCount())), 600, 600, TimeUnit.SECONDS);
        Runtime.getRuntime().addShutdownHook(new Thread(() -> { db.flushStats(); db.flushLegacy(legacyActivity); v3.flushUsage(); activity.flush(); }));

        log.info("VPN-over-DNS server 2.0 starting: allowed ports " + config.allowedPorts()
                + ", anonymous " + (config.anonymousEnabled() ? "enabled" : "disabled"));
        server.start();
        final WebService web = new WebService(config.webPort());
        web.add(new Portal(db, config.portalBaseUrl(), config.googleClientId(), config.googleClientSecret(), config.portalTemplate()));
        web.start();
        Thread.currentThread().join();
    }

    private static void safe(final Runnable r) {
        try {
            r.run();
        } catch (final RuntimeException ex) {
            log.log(Level.WARNING, "periodic task failed", ex);
        }
    }
}
