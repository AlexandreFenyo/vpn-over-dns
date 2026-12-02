package net.fenyo.vpnoverdns.v3;

import java.io.ByteArrayOutputStream;
import java.nio.charset.StandardCharsets;
import java.security.GeneralSecurityException;
import java.util.Arrays;

import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;

/** Protocol v3 constants and primitives (see docs/protocol-v3.md, annex "wire format"). */
public final class V3 {
    private V3() {}

    // query kinds (high nibble of the kind byte)
    public static final int KIND_PROBE = 1, KIND_HELLO = 2, KIND_AUTH = 3, KIND_ANON = 4, KIND_DATA = 5;
    /** DATA flag (low nibble): the query carries an upstream packet (otherwise it is a poll) */
    public static final int FLAG_PACKET = 1;

    // response codes
    public static final int RC_OK = 0, RC_BAD_SESSION = 1, RC_BAD_MAC = 2, RC_AUTH_FAILED = 3, RC_DENIED = 4,
            RC_BUSY = 5, RC_BAD_REQUEST = 6, RC_EXPIRED = 7, RC_QUOTA = 8;

    // downstream encodings
    public static final int ENC_TXT_RAW = 0, ENC_TXT_B64 = 1, ENC_AAAA = 2, ENC_A = 3;

    // multiplexing frames
    public static final int F_OPEN = 1, F_OPEN_OK = 2, F_OPEN_ERR = 3, F_DATA = 4, F_FIN = 5, F_RST = 6, F_MSG = 7, F_BYE = 8,
            F_QUOTA = 9;   // server -> client, stream 0: [used bytes 8][monthly quota bytes 8]
    public static final int OPEN_ERR_DENIED = 1, OPEN_ERR_UNREACHABLE = 2, OPEN_ERR_DNS = 3, OPEN_ERR_LIMIT = 4;

    public static final int HEADER_LEN = 13;        // sid 3, kind 1, qid 2, seq 2, ack 2, mac 3
    public static final int WINDOW = 64;            // packets in flight per direction
    public static final String ANON_KEY = "vpnoverdns-v3-anonymous";
    public static final String TOKEN_KEY = "vpnoverdns-v3-token";

    private static final String B32 = "abcdefghijklmnopqrstuvwxyz234567";

    public static String base32(final byte[] in) {
        final StringBuilder sb = new StringBuilder((in.length * 8 + 4) / 5);
        int buf = 0, bits = 0;
        for (final byte b : in) {
            buf = (buf << 8) | (b & 0xff);
            bits += 8;
            while (bits >= 5) {
                sb.append(B32.charAt((buf >> (bits - 5)) & 31));
                bits -= 5;
            }
        }
        if (bits > 0) sb.append(B32.charAt((buf << (5 - bits)) & 31));
        return sb.toString();
    }

    /** Case-insensitive, no padding; trailing bits that do not make a byte are dropped. */
    public static byte[] unbase32(final CharSequence in) {
        final ByteArrayOutputStream out = new ByteArrayOutputStream(in.length() * 5 / 8);
        int buf = 0, bits = 0;
        for (int i = 0; i < in.length(); i++) {
            final int v = B32.indexOf(Character.toLowerCase(in.charAt(i)));
            if (v < 0) throw new IllegalArgumentException("invalid base32 character");
            buf = (buf << 5) | v;
            bits += 5;
            if (bits >= 8) {
                out.write((buf >> (bits - 8)) & 0xff);
                bits -= 8;
            }
        }
        return out.toByteArray();
    }

    public static byte[] hmac(final byte[] key, final byte[]... parts) {
        try {
            final Mac mac = Mac.getInstance("HmacSHA256");
            mac.init(new SecretKeySpec(key, "HmacSHA256"));
            for (final byte[] p : parts) mac.update(p);
            return mac.doFinal();
        } catch (final GeneralSecurityException ex) {
            throw new IllegalStateException(ex);
        }
    }

    public static byte[] ascii(final String s) {
        return s.getBytes(StandardCharsets.US_ASCII);
    }

    public static byte[] u16(final int v) {
        return new byte[] { (byte) (v >> 8), (byte) v };
    }

    public static byte[] u24(final int v) {
        return new byte[] { (byte) (v >> 16), (byte) (v >> 8), (byte) v };
    }

    public static int u16(final byte[] b, final int off) {
        return ((b[off] & 0xff) << 8) | (b[off + 1] & 0xff);
    }

    public static int u24(final byte[] b, final int off) {
        return ((b[off] & 0xff) << 16) | ((b[off + 1] & 0xff) << 8) | (b[off + 2] & 0xff);
    }

    public static byte[] first(final byte[] b, final int n) {
        return Arrays.copyOf(b, n);
    }

    /** Signed distance a - b between 16-bit sequence numbers. */
    public static int seqDiff(final int a, final int b) {
        return ((a - b + 32768) & 0xffff) - 32768;
    }

    public static boolean macEquals(final byte[] a, final byte[] b) {
        return java.security.MessageDigest.isEqual(a, b);
    }
}
