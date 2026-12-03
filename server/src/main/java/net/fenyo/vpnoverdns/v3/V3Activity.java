package net.fenyo.vpnoverdns.v3;

import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.ConcurrentLinkedQueue;
import java.util.logging.Logger;

import net.fenyo.vpnoverdns.db.Database;
import net.fenyo.vpnoverdns.db.Database.ActivityEvent;

/**
 * Activity of the tokens (sessions and the connections opened through them), shown to the owner of the token in the
 * portal and kept for GDPR requests. Events are queued by the DNS workers (never blocked by the database) and written
 * in order by {@link #flush()}, called periodically. Anonymous sessions are not recorded.
 */
public final class V3Activity {
    private static final Logger log = Logger.getLogger(V3Activity.class.getName());
    private static final int MAX_QUEUED = 200_000;

    private final Database db;
    private final ConcurrentLinkedQueue<ActivityEvent> queue = new ConcurrentLinkedQueue<>();
    private List<ActivityEvent> retry = new ArrayList<>();   // events of a failed write, written first next time
    private long dropped;

    public V3Activity(final Database db) {
        this.db = db;
    }

    void add(final ActivityEvent e) {
        if (queue.size() >= MAX_QUEUED) {    // database down for a long time: keep the memory bounded
            synchronized (this) { dropped++; }
            return;
        }
        queue.add(e);
    }

    public synchronized void flush() {
        final List<ActivityEvent> batch = retry;
        retry = new ArrayList<>();
        ActivityEvent e;
        while ((e = queue.poll()) != null) batch.add(e);
        if (batch.isEmpty()) return;
        try {
            db.writeActivity(batch);
            if (dropped > 0) {
                log.warning("token activity: " + dropped + " events dropped while the database was unavailable");
                dropped = 0;
            }
        } catch (final Exception ex) {
            log.warning("token activity write failed, will retry: " + ex);
            retry = batch.size() > MAX_QUEUED ? new ArrayList<>(batch.subList(batch.size() - MAX_QUEUED, batch.size())) : batch;
        }
    }
}
