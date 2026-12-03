package net.fenyo.vpnoverdns.web;

import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/**
 * Minimal JSON reader (objects, arrays, strings, numbers, booleans, null) for the answers of Google's OAuth endpoints:
 * the server has no dependency but the PostgreSQL driver. Objects become Map, arrays List, numbers Double or Long.
 */
final class Json {
    private final String s;
    private int i;

    private Json(final String s) {
        this.s = s;
    }

    static Object parse(final String text) {
        final Json p = new Json(text);
        final Object v = p.value(0);
        p.ws();
        if (p.i != p.s.length()) throw new IllegalArgumentException("trailing characters in JSON");
        return v;
    }

    @SuppressWarnings("unchecked")
    static Map<String, Object> object(final String text) {
        final Object v = parse(text);
        if (!(v instanceof Map)) throw new IllegalArgumentException("JSON object expected");
        return (Map<String, Object>) v;
    }

    private void ws() {
        while (i < s.length() && " \t\r\n".indexOf(s.charAt(i)) >= 0) i++;
    }

    private char peek() {
        ws();
        if (i >= s.length()) throw new IllegalArgumentException("unexpected end of JSON");
        return s.charAt(i);
    }

    private void expect(final char c) {
        if (peek() != c) throw new IllegalArgumentException("'" + c + "' expected at " + i);
        i++;
    }

    private Object value(final int depth) {
        if (depth > 32) throw new IllegalArgumentException("JSON too deep");
        final char c = peek();
        switch (c) {
            case '{' -> {
                i++;
                final Map<String, Object> m = new LinkedHashMap<>();
                if (peek() == '}') { i++; return m; }
                for (;;) {
                    final String k = string();
                    expect(':');
                    m.put(k, value(depth + 1));
                    if (peek() == ',') { i++; continue; }
                    expect('}');
                    return m;
                }
            }
            case '[' -> {
                i++;
                final List<Object> l = new ArrayList<>();
                if (peek() == ']') { i++; return l; }
                for (;;) {
                    l.add(value(depth + 1));
                    if (peek() == ',') { i++; continue; }
                    expect(']');
                    return l;
                }
            }
            case '"' -> { return string(); }
            default -> {
                if (s.startsWith("true", i)) { i += 4; return Boolean.TRUE; }
                if (s.startsWith("false", i)) { i += 5; return Boolean.FALSE; }
                if (s.startsWith("null", i)) { i += 4; return null; }
                final int start = i;
                while (i < s.length() && "+-0123456789.eE".indexOf(s.charAt(i)) >= 0) i++;
                final String n = s.substring(start, i);
                if (n.isEmpty()) throw new IllegalArgumentException("unexpected character at " + start);
                return n.matches("-?\\d{1,18}") ? (Object) Long.valueOf(n) : (Object) Double.valueOf(n);
            }
        }
    }

    private String string() {
        expect('"');
        final StringBuilder b = new StringBuilder();
        for (;;) {
            if (i >= s.length()) throw new IllegalArgumentException("unterminated JSON string");
            final char c = s.charAt(i++);
            if (c == '"') return b.toString();
            if (c != '\\') { b.append(c); continue; }
            if (i >= s.length()) throw new IllegalArgumentException("unterminated JSON string");
            final char e = s.charAt(i++);
            switch (e) {
                case '"', '\\', '/' -> b.append(e);
                case 'b' -> b.append('\b');
                case 'f' -> b.append('\f');
                case 'n' -> b.append('\n');
                case 'r' -> b.append('\r');
                case 't' -> b.append('\t');
                case 'u' -> {
                    if (i + 4 > s.length()) throw new IllegalArgumentException("bad \\u escape");
                    b.append((char) Integer.parseInt(s.substring(i, i + 4), 16));
                    i += 4;
                }
                default -> throw new IllegalArgumentException("bad escape \\" + e);
            }
        }
    }

    /** JSON string literal (for the small JSON answers of the portal). */
    static String quote(final String v) {
        if (v == null) return "null";
        final StringBuilder b = new StringBuilder("\"");
        for (final char c : v.toCharArray()) {
            switch (c) {
                case '"' -> b.append("\\\"");
                case '\\' -> b.append("\\\\");
                case '<' -> b.append("\\u003c");   // safe inside HTML too
                default -> {
                    if (c < 0x20) b.append(String.format("\\u%04x", (int) c)); else b.append(c);
                }
            }
        }
        return b.append('"').toString();
    }
}
