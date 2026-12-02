package net.fenyo.vpnoverdns.dns;

import java.util.Locale;

/** A parsed DNS query (one question), keeping the raw datagram for byte-exact answers. */
public final class DnsQuery {
    public static final int TYPE_A = 1, TYPE_NS = 2, TYPE_CNAME = 5, TYPE_SOA = 6, TYPE_MX = 15, TYPE_TXT = 16,
            TYPE_AAAA = 28, TYPE_OPT = 41, TYPE_IXFR = 251, TYPE_AXFR = 252, TYPE_ANY = 255;
    public static final int OPCODE_QUERY = 0, OPCODE_NOTIFY = 4;

    public final byte[] data;
    public final int length;
    public final int id;
    public final int flags;
    public final int opcode;
    /** Query name as received (original case), without the trailing dot. */
    public final String qname;
    public final String qnameLower;
    public final int qtype;
    public final int qclass;
    /** Offset of the first byte after the question section. */
    public final int questionEnd;
    public final boolean edns;
    public final int ednsUdpSize;

    private DnsQuery(final byte[] data, final int length, final String qname, final int qtype, final int qclass,
                     final int questionEnd, final boolean edns, final int ednsUdpSize) {
        this.data = data;
        this.length = length;
        this.id = u16(data, 0);
        this.flags = u16(data, 2);
        this.opcode = (flags >> 11) & 0xf;
        this.qname = qname;
        this.qnameLower = qname.toLowerCase(Locale.ROOT);
        this.qtype = qtype;
        this.qclass = qclass;
        this.questionEnd = questionEnd;
        this.edns = edns;
        this.ednsUdpSize = ednsUdpSize;
    }

    public boolean isResponse() {
        return (flags & 0x8000) != 0;
    }

    public static int u16(final byte[] b, final int off) {
        return ((b[off] & 0xff) << 8) | (b[off + 1] & 0xff);
    }

    public static DnsQuery parse(final byte[] buf, final int len) throws DnsException {
        if (len < 12) throw new DnsException("datagram too short");
        if (u16(buf, 4) != 1) throw new DnsException("invalid query count");
        if ((u16(buf, 2) & 0x0200) != 0) throw new DnsException("truncated");

        final StringBuilder name = new StringBuilder();
        int off = 12;
        int total = 0;
        for (;;) {
            if (off >= len) throw new DnsException("name out of bounds");
            final int l = buf[off] & 0xff;
            if (l == 0) {
                off++;
                break;
            }
            if ((l & 0xc0) != 0) throw new DnsException("compressed or extended label in question");
            if (off + 1 + l > len) throw new DnsException("label out of bounds");
            total += l + 1;
            if (total > 255) throw new DnsException("name too long");
            if (name.length() > 0) name.append('.');
            for (int i = 0; i < l; i++) name.append((char) (buf[off + 1 + i] & 0xff));
            off += 1 + l;
        }
        if (off + 4 > len) throw new DnsException("question out of bounds");
        final int qtype = u16(buf, off);
        final int qclass = u16(buf, off + 2);
        final int questionEnd = off + 4;

        // EDNS(0): an OPT pseudo-RR as the only additional record (queries carry no answer/authority).
        boolean edns = false;
        int udpSize = 512;
        if (u16(buf, 6) == 0 && u16(buf, 8) == 0 && u16(buf, 10) >= 1
                && questionEnd + 11 <= len && buf[questionEnd] == 0 && u16(buf, questionEnd + 1) == TYPE_OPT) {
            edns = true;
            udpSize = Math.max(512, u16(buf, questionEnd + 3));
        }
        return new DnsQuery(buf, len, name.toString(), qtype, qclass, questionEnd, edns, udpSize);
    }
}
