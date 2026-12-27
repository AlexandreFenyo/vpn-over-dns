//! Protocol v3 wire format (docs/protocol-v3.md, annex A): constants, base32, HMAC, query names,
//! DNS packets and the response string carried by the answers.

use base64::Engine as _;
use hmac::{Hmac, Mac};
use sha2::Sha256;

pub const DOMAIN: &str = "tun.vpnoverdns.com";
pub const SUFFIX: &str = ".v3.tun.vpnoverdns.com";

pub const KIND_PROBE: u8 = 1;
pub const KIND_HELLO: u8 = 2;
pub const KIND_AUTH: u8 = 3;
pub const KIND_ANON: u8 = 4;
pub const KIND_DATA: u8 = 5;
pub const FLAG_PACKET: u8 = 1;

pub const RC_OK: u8 = 0;
pub const RC_BAD_SESSION: u8 = 1;
pub const RC_AUTH_FAILED: u8 = 3;
pub const RC_DENIED: u8 = 4;
pub const RC_EXPIRED: u8 = 7;
pub const RC_QUOTA: u8 = 8;
const RC_NAMES: [&str; 9] = [
    "OK",
    "unknown or closed session",
    "integrity check failed",
    "authentication failed",
    "access denied",
    "server busy",
    "bad request",
    "session expired",
    "monthly quota exceeded",
];
pub fn rc_name(rc: u8) -> &'static str {
    RC_NAMES.get(rc as usize).copied().unwrap_or("unknown error")
}

pub const F_OPEN: u8 = 1;
pub const F_OPEN_OK: u8 = 2;
pub const F_OPEN_ERR: u8 = 3;
pub const F_DATA: u8 = 4;
pub const F_FIN: u8 = 5;
pub const F_RST: u8 = 6;
pub const F_MSG: u8 = 7;
pub const F_BYE: u8 = 8;
/// Server -> client, stream 0: `[used bytes 8][monthly quota bytes 8]`.
pub const F_QUOTA: u8 = 9;
const OPEN_ERRORS: [&str; 5] = ["error", "denied", "unreachable", "can not resolve", "too many streams"];
pub fn open_error_name(code: u8) -> &'static str {
    OPEN_ERRORS.get(code as usize).copied().unwrap_or("error")
}

/// Unacknowledged packets in flight in each direction.
pub const WINDOW: usize = 64;

/// How the server encodes the response string in the DNS answer.
#[derive(Clone, Copy, Debug, PartialEq, Eq, Hash)]
pub enum Encoding {
    TxtRaw = 0,
    TxtB64 = 1,
    Aaaa = 2,
    A = 3,
}

impl Encoding {
    pub const ALL: [Encoding; 4] = [Encoding::TxtRaw, Encoding::TxtB64, Encoding::Aaaa, Encoding::A];

    pub fn qtype(self) -> u16 {
        match self {
            Encoding::TxtRaw | Encoding::TxtB64 => 16,
            Encoding::Aaaa => 28,
            Encoding::A => 1,
        }
    }
    pub fn name(self) -> &'static str {
        match self {
            Encoding::TxtRaw => "txt-raw",
            Encoding::TxtB64 => "txt-b64",
            Encoding::Aaaa => "aaaa",
            Encoding::A => "a",
        }
    }
    pub fn from_name(s: &str) -> Option<Encoding> {
        Encoding::ALL.into_iter().find(|e| e.name() == s)
    }
}

// ---------------------------------------------------------------- base32 (RFC 4648 alphabet, lower case, no padding)

const B32: &[u8; 32] = b"abcdefghijklmnopqrstuvwxyz234567";

pub fn b32(data: &[u8]) -> String {
    let mut out = String::with_capacity((data.len() * 8 + 4) / 5);
    let (mut acc, mut bits) = (0u32, 0u32);
    for &b in data {
        acc = (acc << 8) | b as u32;
        bits += 8;
        while bits >= 5 {
            bits -= 5;
            out.push(B32[((acc >> bits) & 31) as usize] as char);
        }
    }
    if bits > 0 {
        out.push(B32[((acc << (5 - bits)) & 31) as usize] as char);
    }
    out
}

pub fn unb32(s: &str) -> Option<Vec<u8>> {
    let mut out = Vec::with_capacity(s.len() * 5 / 8);
    let (mut acc, mut bits) = (0u32, 0u32);
    for c in s.bytes() {
        let v = match c.to_ascii_lowercase() {
            c @ b'a'..=b'z' => c - b'a',
            c @ b'2'..=b'7' => c - b'2' + 26,
            _ => return None,
        };
        acc = (acc << 5) | v as u32;
        bits += 5;
        if bits >= 8 {
            bits -= 8;
            out.push((acc >> bits) as u8);
        }
    }
    Some(out)
}

pub fn hmac_sha256(key: &[u8], parts: &[&[u8]]) -> [u8; 32] {
    let mut m = <Hmac<Sha256> as Mac>::new_from_slice(key).expect("hmac accepts any key length");
    for p in parts {
        m.update(p);
    }
    m.finalize().into_bytes().into()
}

/// Signed difference between two 16-bit sequence numbers.
pub fn seqdiff(a: u16, b: u16) -> i32 {
    a.wrapping_sub(b) as i16 as i32
}

// ---------------------------------------------------------------- query names

/// Upstream data bytes that fit in one query name (253 characters at most).
pub fn up_capacity(max_write: usize) -> usize {
    let avail = 253 - SUFFIX.len() - 22; // 21 characters of header label + its dot
    let chars = avail - (avail + 63) / 64; // one dot per 63-character label
    let bytes = chars * 5 / 8;
    if max_write > 0 && max_write < bytes {
        max_write
    } else {
        bytes
    }
}

/// `<data in base32, 63-character labels>.<header in base32>.v3.tun.vpnoverdns.com`
pub fn query_name(header: &[u8; 13], data: &[u8]) -> String {
    let d = b32(data);
    let mut name = String::with_capacity(d.len() + d.len() / 63 + 22 + SUFFIX.len());
    for chunk in d.as_bytes().chunks(63) {
        name.push_str(std::str::from_utf8(chunk).unwrap());
        name.push('.');
    }
    name.push_str(&b32(header));
    name.push_str(SUFFIX);
    name
}

/// Header: sid 3, kind 1, qid 2, seq 2, ack 2, mac 3. The mac (DATA queries) covers the first 10 bytes and the data.
pub fn header(sid: u32, kind: u8, flags: u8, qid: u16, seq: u16, ack: u16, key: Option<&[u8; 32]>, data: &[u8]) -> [u8; 13] {
    let mut h = [0u8; 13];
    h[0..3].copy_from_slice(&sid.to_be_bytes()[1..4]);
    h[3] = (kind << 4) | flags;
    h[4..6].copy_from_slice(&qid.to_be_bytes());
    h[6..8].copy_from_slice(&seq.to_be_bytes());
    h[8..10].copy_from_slice(&ack.to_be_bytes());
    if let (Some(k), KIND_DATA) = (key, kind) {
        let mac = hmac_sha256(k, &[b"C", &h[0..10], data]);
        h[10..13].copy_from_slice(&mac[0..3]);
    }
    h
}

/// Question length on the wire for a name (labels + root + type + class), as used by the capacity computation.
pub fn question_len(name: &str) -> usize {
    name.len() + 2 + 4
}

// ---------------------------------------------------------------- DNS packets

/// DNS query with an EDNS(0) OPT record announcing 1232 bytes.
pub fn dns_packet(id: u16, name: &str, qtype: u16) -> Vec<u8> {
    let mut p = Vec::with_capacity(name.len() + 30);
    p.extend_from_slice(&id.to_be_bytes());
    p.extend_from_slice(&[0x01, 0x00, 0, 1, 0, 0, 0, 0, 0, 1]);
    for label in name.split('.').filter(|l| !l.is_empty()) {
        p.push(label.len() as u8);
        p.extend_from_slice(label.as_bytes());
    }
    p.push(0);
    p.extend_from_slice(&qtype.to_be_bytes());
    p.extend_from_slice(&[0, 1]);
    p.extend_from_slice(&[0, 0, 41, 0x04, 0xd0, 0, 0, 0, 0, 0, 0]); // OPT: root, type 41, class 1232, ttl 0, rdlen 0
    p
}

fn skip_name(buf: &[u8], mut off: usize) -> Option<usize> {
    while off < buf.len() {
        let len = buf[off];
        if len & 0xc0 == 0xc0 {
            return Some(off + 2);
        }
        if len == 0 {
            return Some(off + 1);
        }
        off += len as usize + 1;
    }
    None
}

pub struct DnsAnswer<'a> {
    pub id: u16,
    /// DNS response code given by the resolver (0: NOERROR).
    pub rcode: u8,
    pub records: Vec<(u16, &'a [u8])>,
}

pub fn dns_parse(buf: &[u8]) -> Option<DnsAnswer<'_>> {
    if buf.len() < 12 {
        return None;
    }
    let u16at = |o: usize| u16::from_be_bytes([buf[o], buf[o + 1]]);
    let (id, qd, an) = (u16at(0), u16at(4), u16at(6));
    let mut off = 12;
    for _ in 0..qd {
        off = skip_name(buf, off)? + 4;
    }
    let mut records = Vec::with_capacity(an as usize);
    for _ in 0..an {
        off = skip_name(buf, off)?;
        if off + 10 > buf.len() {
            return None;
        }
        let rtype = u16at(off);
        let rdlen = u16at(off + 8) as usize;
        off += 10;
        if off + rdlen > buf.len() {
            return None;
        }
        records.push((rtype, &buf[off..off + rdlen]));
        off += rdlen;
    }
    Some(DnsAnswer { id, rcode: buf[3] & 15, records })
}

/// What a resolver answered instead of the tunnel's data.
pub fn dns_error_name(rcode: u8) -> String {
    match rcode {
        0 => "an empty answer".into(),
        1 => "FORMERR".into(),
        2 => "SERVFAIL".into(),
        3 => "NXDOMAIN".into(),
        4 => "NOTIMP".into(),
        5 => "REFUSED".into(),
        c => format!("DNS error {c}"),
    }
}

/// Rebuilds the response string `[len 2][rcode 1][body]` from the answer records; returns (rcode, body).
pub fn payload(enc: Encoding, records: &[(u16, &[u8])]) -> Option<(u8, Vec<u8>)> {
    let mut s = Vec::new();
    match enc {
        Encoding::TxtRaw | Encoding::TxtB64 => {
            for (t, rd) in records {
                if *t != 16 {
                    continue;
                }
                let mut o = 0;
                while o < rd.len() {
                    let l = rd[o] as usize;
                    let end = (o + 1 + l).min(rd.len());
                    s.extend_from_slice(&rd[o + 1..end]);
                    o += l + 1;
                }
            }
            if enc == Encoding::TxtB64 {
                s = base64::engine::general_purpose::STANDARD.decode(&s).ok()?;
            }
        }
        Encoding::Aaaa | Encoding::A => {
            let t = enc.qtype();
            let mut parts: Vec<(u8, &[u8])> =
                records.iter().filter(|(rt, rd)| *rt == t && !rd.is_empty()).map(|(_, rd)| (rd[0], &rd[1..])).collect();
            parts.sort_by_key(|p| p.0);
            parts.dedup_by_key(|p| p.0);
            for (_, d) in parts {
                s.extend_from_slice(d);
            }
        }
    }
    if s.len() < 3 {
        return None;
    }
    let len = u16::from_be_bytes([s[0], s[1]]) as usize;
    if len == 0 || s.len() < 2 + len {
        return None;
    }
    Some((s[2], s[3..2 + len].to_vec()))
}

/// Same computation as the server (V3Answer.capacity): response string bytes that fit in a message.
pub fn capacity(enc: Encoding, question_len: usize, max: usize) -> usize {
    let room = max as isize - 12 - question_len as isize - 11;
    let txt = |rd: isize| -> isize {
        if rd <= 1 {
            0
        } else {
            rd - (rd + 255) / 256
        }
    };
    let n = match enc {
        Encoding::TxtRaw => txt(room - 12),
        Encoding::TxtB64 => txt(room - 12) / 4 * 3,
        Encoding::Aaaa | Encoding::A => {
            let per = if enc == Encoding::Aaaa { 28 } else { 16 };
            let count = (room.max(0) / per).min(256);
            count * if enc == Encoding::Aaaa { 15 } else { 3 }
        }
    };
    n.max(0) as usize
}

/// Multiplexing frame: `[type 1][stream 2][length 2][data]`.
pub fn frame(out: &mut Vec<u8>, ftype: u8, stream: u16, data: &[u8]) {
    out.push(ftype);
    out.extend_from_slice(&stream.to_be_bytes());
    out.extend_from_slice(&(data.len() as u16).to_be_bytes());
    out.extend_from_slice(data);
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn base32_roundtrip() {
        for n in 0..40 {
            let d: Vec<u8> = (0..n).map(|i| (i * 37 + 11) as u8).collect();
            assert_eq!(unb32(&b32(&d)).unwrap(), d);
        }
        assert_eq!(b32(b"foobar"), "mzxw6ytboi");
        assert_eq!(unb32("MZXW6YTBOI").unwrap(), b"foobar");
    }

    #[test]
    fn seq() {
        assert_eq!(seqdiff(1, 65535), 2);
        assert_eq!(seqdiff(65535, 1), -2);
    }

    #[test]
    fn names_fit() {
        let cap = up_capacity(0);
        assert_eq!(cap, 128);
        let n = query_name(&[0u8; 13], &vec![0xffu8; cap]);
        assert!(n.len() <= 253, "{}", n.len());
        assert!(n.split('.').all(|l| l.len() <= 63));
    }

    #[test]
    fn packet_roundtrip_a() {
        // response string [len][rcode][body] in A records with an index byte, out of order
        let s = [0u8, 4, 0, b'a', b'b', b'c'];
        let r1 = [1u8, b'a', b'b', b'c'];
        let r0 = [0u8, s[0], s[1], s[2]];
        let recs: Vec<(u16, &[u8])> = vec![(1, &r1[..]), (1, &r0[..])];
        let (rc, body) = payload(Encoding::A, &recs).unwrap();
        assert_eq!(rc, 0);
        assert_eq!(body, b"abc");
    }
}
