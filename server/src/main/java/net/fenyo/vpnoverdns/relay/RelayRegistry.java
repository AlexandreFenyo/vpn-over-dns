package net.fenyo.vpnoverdns.relay;

import java.io.IOException;
import java.net.Inet4Address;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ThreadLocalRandom;
import java.util.logging.Logger;

/**
 * Open relays by socket id. The legacy server used the local TCP port as id, which may collide since
 * Linux reuses ephemeral ports for distinct destinations: ids are now allocated by the registry.
 */
public final class RelayRegistry {
    private static final Logger log = Logger.getLogger(RelayRegistry.class.getName());
    private static final long MAX_IDLE_MS = 5 * 60 * 1000;
    private static final int MAX_ID = 999_999;

    private final ConcurrentHashMap<Integer, Relay> relays = new ConcurrentHashMap<>();

    public Relay create(final String uuid, final Inet4Address host, final int port) throws IOException {
        int id;
        do {
            id = ThreadLocalRandom.current().nextInt(1024, MAX_ID);
        } while (relays.containsKey(id));
        final Relay relay = new Relay(id, uuid, host, port);
        if (relays.putIfAbsent(id, relay) != null) {
            relay.close();
            throw new IOException("relay id collision");
        }
        return relay;
    }

    public Relay get(final int id) {
        return relays.get(id);
    }

    public boolean remove(final int id) {
        final Relay relay = relays.remove(id);
        if (relay == null) return false;
        relay.close();
        return true;
    }

    public long countFor(final String uuid) {
        return relays.values().stream().filter(r -> r.uuid().equals(uuid)).count();
    }

    public int size() {
        return relays.size();
    }

    public void sweep() {
        final long now = System.currentTimeMillis();
        relays.values().removeIf(r -> {
            if (now - r.lastUse() <= MAX_IDLE_MS) return false;
            log.info("sweeping idle relay " + r.id() + " to " + r.remoteHost().getHostAddress() + ":" + r.remotePort());
            r.close();
            return true;
        });
    }
}
