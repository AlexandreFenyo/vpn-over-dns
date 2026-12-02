package net.fenyo.vpnoverdns.dns;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.net.InetAddress;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.logging.Logger;

/**
 * Authoritative static zone (SOA, NS, A, AAAA, MX, TXT, CNAME) loaded from a file whose lines use the
 * dig / BIND presentation format: {@code name. TTL IN TYPE rdata}. Names under the tunnel domain exist
 * implicitly (answered NODATA when not handled by the tunnel), so QNAME-minimising resolvers never get
 * an NXDOMAIN on the way down to a tunnel query.
 */
public final class Zone {
    private static final Logger log = Logger.getLogger(Zone.class.getName());

    private static final int RCODE_NOERROR = 0, RCODE_FORMERR = 1, RCODE_NXDOMAIN = 3, RCODE_NOTIMP = 4, RCODE_REFUSED = 5;

    private record Rec(String name, int type, int ttl, Object rdata) {}
    private record Soa(String mname, String rname, long serial, long refresh, long retry, long expire, long minimum) {}
    private record Mx(int preference, String exchange) {}

    private final String apex;
    private final String tunnelDomain;
    private final Map<String, List<Rec>> records = new HashMap<>();
    private final Set<String> existingNames = new HashSet<>();
    private final Rec soa;
    private final Rec tunnelSoa;

    private Zone(final String apex, final String tunnelDomain, final List<Rec> recs) {
        this.apex = apex;
        this.tunnelDomain = tunnelDomain;
        Rec soaRec = null;
        for (final Rec r : recs) {
            if (!inZone(r.name)) {
                log.warning("ignoring out-of-zone record " + r.name);
                continue;
            }
            records.computeIfAbsent(r.name, k -> new ArrayList<>()).add(r);
            if (r.type == DnsQuery.TYPE_SOA && r.name.equals(apex)) soaRec = r;
            for (String n = r.name; ; n = n.substring(n.indexOf('.') + 1)) {
                existingNames.add(n);
                if (n.equals(apex)) break;
            }
        }
        for (String n = tunnelDomain; ; n = n.substring(n.indexOf('.') + 1)) {
            existingNames.add(n);
            if (n.equals(apex)) break;
        }
        if (soaRec == null) throw new IllegalArgumentException("zone file has no SOA record for " + apex);
        this.soa = soaRec;
        // The tunnel domain is a child zone served only by this server (the zone file delegates it with NS
        // records, so that secondaries of the parent zone never see tunnel queries). Its SOA is synthesized.
        this.tunnelSoa = new Rec(tunnelDomain, DnsQuery.TYPE_SOA, soaRec.ttl, soaRec.rdata);
        if (records.getOrDefault(tunnelDomain, List.of()).stream().noneMatch(r -> r.type == DnsQuery.TYPE_NS))
            log.warning("no NS record for " + tunnelDomain + ": the tunnel is not delegated, secondaries would answer tunnel queries");
        for (final String n : records.keySet())
            if (n.endsWith("." + tunnelDomain)) log.warning("record below the tunnel delegation ignored by resolvers: " + n);
    }

    public long serial() {
        return ((Soa) soa.rdata).serial;
    }

    private boolean inTunnel(final String name) {
        return name.equals(tunnelDomain) || name.endsWith("." + tunnelDomain);
    }

    public static Zone load(final Path file, final String apex, final String tunnelDomain) throws IOException {
        final List<Rec> recs = new ArrayList<>();
        int lineno = 0;
        for (final String line : Files.readAllLines(file)) {
            lineno++;
            try {
                final Rec r = parseLine(line);
                if (r != null) recs.add(r);
            } catch (final RuntimeException ex) {
                throw new IllegalArgumentException(file + ":" + lineno + ": " + ex.getMessage(), ex);
            }
        }
        final Zone zone = new Zone(apex, tunnelDomain, dedupe(recs));
        log.info("zone " + apex + " loaded: " + recs.size() + " records, " + zone.records.size() + " names");
        return zone;
    }

    private static List<Rec> dedupe(final List<Rec> recs) {
        final Map<String, Rec> map = new LinkedHashMap<>();
        for (final Rec r : recs) {
            final String key = r.name + "/" + r.type + "/" + (r.rdata instanceof byte[] b ? java.util.HexFormat.of().formatHex(b)
                    : r.rdata instanceof List<?> l ? l.stream().map(o -> java.util.HexFormat.of().formatHex((byte[]) o)).toList().toString()
                    : String.valueOf(r.rdata));
            map.putIfAbsent(key, r);
        }
        return new ArrayList<>(map.values());
    }

    private boolean inZone(final String name) {
        return name.equals(apex) || name.endsWith("." + apex);
    }

    private boolean exists(final String name) {
        return existingNames.contains(name) || name.endsWith("." + tunnelDomain);
    }

    // ------------------------------------------------------------------ answering

    public byte[] respond(final DnsQuery q, final int maxSize) {
        if (!inZone(q.qnameLower) || (q.qclass != 1 && q.qclass != 255)) return header(q, RCODE_REFUSED, false);

        final List<Rec> answers = new ArrayList<>();
        final List<Rec> authority = new ArrayList<>();
        final List<Rec> additional = new ArrayList<>();
        String name = q.qnameLower;
        int rcode = RCODE_NOERROR;

        for (int hops = 0; hops < 8; hops++) {
            final List<Rec> recs = records.getOrDefault(name, List.of());
            final Rec cname = recs.stream().filter(r -> r.type == DnsQuery.TYPE_CNAME).findFirst().orElse(null);
            if (cname != null && q.qtype != DnsQuery.TYPE_CNAME) {
                answers.add(cname);
                name = (String) cname.rdata;
                if (!inZone(name)) break;
                continue;
            }
            for (final Rec r : recs) if (q.qtype == DnsQuery.TYPE_ANY || r.type == q.qtype) answers.add(r);
            if (name.equals(tunnelDomain) && (q.qtype == DnsQuery.TYPE_SOA || q.qtype == DnsQuery.TYPE_ANY)) answers.add(tunnelSoa);
            if (answers.isEmpty() || answers.get(answers.size() - 1).type == DnsQuery.TYPE_CNAME) {
                if (!exists(name)) rcode = RCODE_NXDOMAIN;
                if (inZone(name)) authority.add(inTunnel(name) ? tunnelSoa : soa);
            }
            break;
        }

        // glue for NS / MX targets inside the zone
        for (final Rec r : answers) {
            final String target = r.type == DnsQuery.TYPE_NS ? (String) r.rdata
                    : r.type == DnsQuery.TYPE_MX ? ((Mx) r.rdata).exchange : null;
            if (target == null) continue;
            for (final Rec g : records.getOrDefault(target, List.of()))
                if ((g.type == DnsQuery.TYPE_A || g.type == DnsQuery.TYPE_AAAA) && !additional.contains(g)) additional.add(g);
        }

        byte[] out = build(q, rcode, answers, authority, additional, false);
        if (out.length > maxSize) out = build(q, rcode, List.of(), List.of(), List.of(), true);
        return out;
    }

    // ------------------------------------------------------------------ zone transfer and notify

    /** True if the query asks for a transfer (AXFR, or IXFR answered with a full transfer) of this zone. */
    public boolean isTransfer(final DnsQuery q) {
        return (q.qtype == DnsQuery.TYPE_AXFR || q.qtype == DnsQuery.TYPE_IXFR) && q.qnameLower.equals(apex);
    }

    /**
     * Full zone transfer (RFC 5936): SOA, every other record, SOA, split into TCP messages of at most ~16 KB.
     * The tunnel child zone is not part of it, only its delegation NS records (and their in-zone glue).
     */
    public List<byte[]> axfr(final DnsQuery q) {
        final List<Rec> all = new ArrayList<>();
        all.add(soa);
        for (final List<Rec> l : records.values()) for (final Rec r : l) if (r != soa) all.add(r);
        all.add(soa);
        final List<byte[]> messages = new ArrayList<>();
        int i = 0;
        while (i < all.size()) {
            final Writer w = new Writer(q);
            w.out.write(q.data, 0, 2);
            w.out.write(0x84);          // QR, opcode QUERY, AA
            w.out.write(RCODE_NOERROR);
            w.u16(1);
            w.u16(0);                   // answer count, patched below
            w.u16(0);
            w.u16(0);
            w.out.write(q.data, 12, q.questionEnd - 12);
            int count = 0;
            while (i < all.size() && (count == 0 || w.out.size() < 16_000)) {
                w.rr(all.get(i++));
                count++;
            }
            final byte[] msg = w.out.toByteArray();
            msg[6] = (byte) (count >> 8);
            msg[7] = (byte) count;
            messages.add(msg);
        }
        return messages;
    }

    /** NOTIFY (RFC 1996) telling secondaries that the zone, at its current serial, should be fetched. */
    public byte[] notifyMessage(final int id) {
        final ByteArrayOutputStream out = new ByteArrayOutputStream(64);
        out.write(id >> 8);
        out.write(id);
        out.write((DnsQuery.OPCODE_NOTIFY << 3) | 0x04); // opcode NOTIFY, AA
        out.write(0);
        out.writeBytes(new byte[] { 0, 1, 0, 0, 0, 0, 0, 0 });
        for (final String label : apex.split("\\.")) {
            out.write(label.length());
            out.writeBytes(label.getBytes(java.nio.charset.StandardCharsets.US_ASCII));
        }
        out.writeBytes(new byte[] { 0, 0, (byte) DnsQuery.TYPE_SOA, 0, 1 });
        return out.toByteArray();
    }

    public static byte[] refused(final DnsQuery q) {
        return header(q, RCODE_REFUSED, false);
    }

    public static byte[] formErr(final byte[] buf, final int len) {
        final byte[] out = new byte[12];
        out[0] = buf[0];
        out[1] = buf[1];
        out[2] = (byte) (0x80 | (buf[2] & 0x79));
        out[3] = RCODE_FORMERR;
        return out;
    }

    public static byte[] notImp(final DnsQuery q) {
        return header(q, RCODE_NOTIMP, false);
    }

    private static byte[] header(final DnsQuery q, final int rcode, final boolean aa) {
        final byte[] out = new byte[q.questionEnd];
        System.arraycopy(q.data, 0, out, 0, q.questionEnd);
        out[2] = (byte) (0x80 | (q.data[2] & 0x79) | (aa ? 0x04 : 0));
        out[3] = (byte) rcode;
        out[6] = out[7] = out[8] = out[9] = out[10] = out[11] = 0;
        return out;
    }

    private byte[] build(final DnsQuery q, final int rcode, final List<Rec> an, final List<Rec> ns, final List<Rec> ar,
                         final boolean truncated) {
        final Writer w = new Writer(q);
        w.out.write(q.data, 0, 2);
        w.out.write(0x80 | (q.data[2] & 0x79) | 0x04 | (truncated ? 0x02 : 0)); // QR, opcode, AA, TC, RD
        w.out.write(rcode);
        w.u16(1);
        w.u16(an.size());
        w.u16(ns.size());
        w.u16(ar.size() + (q.edns ? 1 : 0));
        w.out.write(q.data, 12, q.questionEnd - 12);
        for (final Rec r : an) w.rr(r);
        for (final Rec r : ns) w.rr(r);
        for (final Rec r : ar) w.rr(r);
        if (q.edns) {
            w.out.write(0);          // root
            w.u16(DnsQuery.TYPE_OPT);
            w.u16(1232);             // our UDP payload size
            w.u16(0);                // extended rcode + version
            w.u16(0);                // flags
            w.u16(0);                // rdlength
        }
        return w.out.toByteArray();
    }

    /** Message writer with RFC 1035 name compression. */
    private static final class Writer {
        final ByteArrayOutputStream out = new ByteArrayOutputStream(512);
        final Map<String, Integer> offsets = new HashMap<>();

        Writer(final DnsQuery q) {
            // register the question name suffixes, which sit at offset 12
            final String[] labels = q.qnameLower.isEmpty() ? new String[0] : q.qnameLower.split("\\.");
            int off = 12;
            for (int i = 0; i < labels.length; i++) {
                offsets.putIfAbsent(String.join(".", java.util.Arrays.copyOfRange(labels, i, labels.length)), off);
                off += 1 + labels[i].length();
            }
        }

        void u16(final int v) {
            out.write((v >> 8) & 0xff);
            out.write(v & 0xff);
        }

        void u32(final long v) {
            u16((int) (v >> 16) & 0xffff);
            u16((int) v & 0xffff);
        }

        void name(final String name) {
            final String[] labels = name.isEmpty() ? new String[0] : name.split("\\.");
            for (int i = 0; i < labels.length; i++) {
                final String suffix = String.join(".", java.util.Arrays.copyOfRange(labels, i, labels.length));
                final Integer ptr = offsets.get(suffix);
                if (ptr != null) {
                    u16(0xc000 | ptr);
                    return;
                }
                if (out.size() < 0x3fff) offsets.put(suffix, out.size());
                final byte[] l = labels[i].getBytes(java.nio.charset.StandardCharsets.ISO_8859_1);
                out.write(l.length);
                out.write(l, 0, l.length);
            }
            out.write(0);
        }

        void rr(final Rec r) {
            name(r.name);
            u16(r.type);
            u16(1);
            u32(r.ttl);
            final int lenPos = out.size();
            u16(0);
            final int start = out.size();
            switch (r.type) {
                case DnsQuery.TYPE_A, DnsQuery.TYPE_AAAA -> out.write((byte[]) r.rdata, 0, ((byte[]) r.rdata).length);
                case DnsQuery.TYPE_NS, DnsQuery.TYPE_CNAME -> name((String) r.rdata);
                case DnsQuery.TYPE_MX -> {
                    final Mx mx = (Mx) r.rdata;
                    u16(mx.preference);
                    name(mx.exchange);
                }
                case DnsQuery.TYPE_SOA -> {
                    final Soa s = (Soa) r.rdata;
                    name(s.mname);
                    name(s.rname);
                    u32(s.serial);
                    u32(s.refresh);
                    u32(s.retry);
                    u32(s.expire);
                    u32(s.minimum);
                }
                case DnsQuery.TYPE_TXT -> {
                    for (final Object o : (List<?>) r.rdata) {
                        final byte[] s = (byte[]) o;
                        out.write(s.length);
                        out.write(s, 0, s.length);
                    }
                }
                default -> throw new IllegalStateException("unsupported type " + r.type);
            }
            final byte[] buf = out.toByteArray();
            final int rdlen = buf.length - start;
            buf[lenPos] = (byte) (rdlen >> 8);
            buf[lenPos + 1] = (byte) rdlen;
            out.reset();
            out.write(buf, 0, buf.length);
        }
    }

    // ------------------------------------------------------------------ zone file parsing

    private static Rec parseLine(final String line) {
        final List<String> tok = tokenize(line);
        if (tok.isEmpty()) return null;
        if (tok.size() < 5) throw new IllegalArgumentException("not enough fields");
        final String name = normName(tok.get(0));
        final int ttl = Integer.parseInt(tok.get(1));
        if (!tok.get(2).equalsIgnoreCase("IN")) throw new IllegalArgumentException("class must be IN");
        final String type = tok.get(3).toUpperCase(Locale.ROOT);
        final List<String> rd = tok.subList(4, tok.size());
        try {
            return switch (type) {
                case "A" -> {
                    final byte[] a = InetAddress.getByName(rd.get(0)).getAddress();
                    if (a.length != 4) throw new IllegalArgumentException("bad A");
                    yield new Rec(name, DnsQuery.TYPE_A, ttl, a);
                }
                case "AAAA" -> {
                    final byte[] a = InetAddress.getByName(rd.get(0)).getAddress();
                    if (a.length != 16) throw new IllegalArgumentException("bad AAAA");
                    yield new Rec(name, DnsQuery.TYPE_AAAA, ttl, a);
                }
                case "NS" -> new Rec(name, DnsQuery.TYPE_NS, ttl, normName(rd.get(0)));
                case "CNAME" -> new Rec(name, DnsQuery.TYPE_CNAME, ttl, normName(rd.get(0)));
                case "MX" -> new Rec(name, DnsQuery.TYPE_MX, ttl, new Mx(Integer.parseInt(rd.get(0)), normName(rd.get(1))));
                case "SOA" -> new Rec(name, DnsQuery.TYPE_SOA, ttl, new Soa(normName(rd.get(0)), normName(rd.get(1)),
                        Long.parseLong(rd.get(2)), Long.parseLong(rd.get(3)), Long.parseLong(rd.get(4)),
                        Long.parseLong(rd.get(5)), Long.parseLong(rd.get(6))));
                case "TXT" -> {
                    final List<byte[]> strings = new ArrayList<>();
                    for (final String s : rd) {
                        final byte[] b = unescape(s.startsWith("\"") ? s.substring(1, s.length() - 1) : s);
                        if (b.length > 255) throw new IllegalArgumentException("TXT string longer than 255 bytes");
                        strings.add(b);
                    }
                    yield new Rec(name, DnsQuery.TYPE_TXT, ttl, strings);
                }
                default -> throw new IllegalArgumentException("unsupported type " + type);
            };
        } catch (final java.net.UnknownHostException ex) {
            throw new IllegalArgumentException("bad address: " + rd.get(0));
        }
    }

    private static String normName(final String s) {
        String n = s.toLowerCase(Locale.ROOT);
        if (n.endsWith(".")) n = n.substring(0, n.length() - 1);
        return n;
    }

    /** Splits a presentation-format line; quoted strings are kept with their quotes and escapes. */
    private static List<String> tokenize(final String line) {
        final List<String> tokens = new ArrayList<>();
        final StringBuilder cur = new StringBuilder();
        boolean quoted = false;
        for (int i = 0; i < line.length(); i++) {
            final char c = line.charAt(i);
            if (quoted) {
                cur.append(c);
                if (c == '\\' && i + 1 < line.length()) cur.append(line.charAt(++i));
                else if (c == '"') {
                    quoted = false;
                    tokens.add(cur.toString());
                    cur.setLength(0);
                }
            } else if (c == '"') {
                if (cur.length() > 0) {
                    tokens.add(cur.toString());
                    cur.setLength(0);
                }
                quoted = true;
                cur.append(c);
            } else if (c == ';') {
                break;
            } else if (Character.isWhitespace(c)) {
                if (cur.length() > 0) {
                    tokens.add(cur.toString());
                    cur.setLength(0);
                }
            } else {
                cur.append(c);
            }
        }
        if (quoted) throw new IllegalArgumentException("unterminated quoted string");
        if (cur.length() > 0) tokens.add(cur.toString());
        return tokens;
    }

    private static byte[] unescape(final String s) {
        final ByteArrayOutputStream out = new ByteArrayOutputStream();
        final byte[] raw = s.getBytes(java.nio.charset.StandardCharsets.UTF_8);
        for (int i = 0; i < raw.length; i++) {
            if (raw[i] == '\\' && i + 1 < raw.length) {
                if (i + 3 < raw.length && Character.isDigit(raw[i + 1]) && Character.isDigit(raw[i + 2]) && Character.isDigit(raw[i + 3])) {
                    out.write(Integer.parseInt(new String(raw, i + 1, 3, java.nio.charset.StandardCharsets.US_ASCII)));
                    i += 3;
                } else {
                    out.write(raw[++i]);
                }
            } else {
                out.write(raw[i]);
            }
        }
        return out.toByteArray();
    }
}
