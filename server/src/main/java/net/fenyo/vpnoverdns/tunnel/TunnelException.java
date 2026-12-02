package net.fenyo.vpnoverdns.tunnel;

/** A protocol error after which no DNS answer is sent (same behaviour as the original server). */
public class TunnelException extends Exception {
    public TunnelException(final String message) {
        super(message);
    }
}
