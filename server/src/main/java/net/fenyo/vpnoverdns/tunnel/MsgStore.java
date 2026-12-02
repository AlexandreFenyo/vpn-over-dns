package net.fenyo.vpnoverdns.tunnel;

import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ThreadLocalRandom;
import java.util.logging.Logger;

/** Messages in transit, keyed by their 24-bit id (0-255 are reserved). Ported from MsgFactory. */
public final class MsgStore {
    private static final Logger log = Logger.getLogger(MsgStore.class.getName());
    private static final int MIN_ID = 256, MAX_ID = 0xffffff;
    private static final long MAX_IDLE_MS = 5 * 60 * 1000;

    private final ConcurrentHashMap<Integer, Msg> messages = new ConcurrentHashMap<>();
    private final int maxMessages;
    private final int maxMessageSize;
    private int nextId = ThreadLocalRandom.current().nextInt(MIN_ID, MAX_ID);

    public MsgStore(final int maxMessages, final int maxMessageSize) {
        this.maxMessages = maxMessages;
        this.maxMessageSize = maxMessageSize;
    }

    int maxMessageSize() {
        return maxMessageSize;
    }

    /** @return the new message id, or -1 if the store is full. */
    synchronized int create(final int size) {
        if (messages.size() >= maxMessages) return -1;
        do {
            nextId = nextId >= MAX_ID ? MIN_ID : nextId + 1;
        } while (messages.containsKey(nextId));
        messages.put(nextId, new Msg(size));
        return nextId;
    }

    Msg get(final int id) {
        return messages.get(id);
    }

    void remove(final int id) {
        messages.remove(id);
    }

    public int size() {
        return messages.size();
    }

    public void sweep() {
        final long now = System.currentTimeMillis();
        final int before = messages.size();
        messages.entrySet().removeIf(e -> now - e.getValue().getLastUse() > MAX_IDLE_MS);
        final int swept = before - messages.size();
        if (swept > 0) log.info("swept " + swept + " idle message(s), " + messages.size() + " left");
    }
}
