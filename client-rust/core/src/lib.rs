//! VPN-over-DNS protocol v3 client core (docs/protocol-v3.md): TCP port forwarding through DNS queries.
//!
//! The same core is used by the command line client and by the graphical clients (Flutter, through
//! flutter_rust_bridge). Usage: build a [`Config`], start a [`Tunnel`] with [`Credentials`] and [`Forward`]s,
//! read the [`Event`]s from the channel, call [`Tunnel::stop`] to leave.

pub mod proto;
mod engine;
mod resolver;

use std::fmt;
use std::net::{IpAddr, Ipv4Addr, Ipv6Addr, SocketAddr};
use std::time::Duration;

pub use engine::{rtt_check, RttResult, ServiceOptions, Tunnel};
pub use proto::Encoding;
pub use resolver::system_resolver;

/// API token from the portal: `vod3_<id: 8 base32 characters>_<secret: 52 base32 characters>`.
#[derive(Clone)]
pub struct Token {
    pub id: [u8; 5],
    secret: [u8; 32],
}

impl Token {
    pub fn parse(s: &str) -> Result<Token, String> {
        let s: String = s.chars().filter(|c| !c.is_whitespace()).collect();
        let bad = || "invalid token (expected: vod3_xxxxxxxx_ followed by 52 characters)".to_string();
        let rest = s.strip_prefix("vod3_").ok_or_else(bad)?;
        let (id, secret) = rest.split_once('_').ok_or_else(bad)?;
        let ok = |p: &str, n: usize| p.len() == n && p.bytes().all(|c| c.is_ascii_lowercase() || (b'2'..=b'7').contains(&c));
        if !ok(id, 8) || !ok(secret, 52) {
            return Err(bad());
        }
        let id = proto::unb32(id).ok_or_else(bad)?;
        let secret = proto::unb32(secret).ok_or_else(bad)?;
        Ok(Token { id: id[..5].try_into().unwrap(), secret: secret[..32].try_into().unwrap() })
    }

    /// `Kt = HMAC(secret, "vpnoverdns-v3-token")`, the only thing the server stores.
    pub(crate) fn kt(&self) -> [u8; 32] {
        proto::hmac_sha256(&self.secret, &[b"vpnoverdns-v3-token"])
    }
}

impl fmt::Debug for Token {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        write!(f, "Token(vod3_{}_...)", proto::b32(&self.id))
    }
}

#[derive(Clone, Debug)]
pub enum Credentials {
    Token(Token),
    /// Anonymous mode: destination port 22 only, session closed by the server after 2 minutes.
    Anonymous,
}

/// A local TCP port forwarded to `host:port` on the server side (same meaning as `ssh -L`).
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Forward {
    pub bind: SocketAddr,
    pub host: String,
    pub port: u16,
    /// Free text given back in the events (the application uses it to find its forwards).
    pub label: String,
}

impl Forward {
    /// Parses `[bind_address:]port:host:hostport`; IPv6 addresses go between brackets, as with ssh.
    /// Without a bind address, listens on the loopback interface, or on all interfaces when `global`.
    pub fn parse(spec: &str, global: bool) -> Result<Forward, String> {
        let bad = || format!("invalid forwarding '{spec}': expected [bind_address:]port:host:hostport");
        let (rest, hostport) = spec.rsplit_once(':').ok_or_else(bad)?;
        let (rest, host) = if let Some(r) = rest.strip_suffix(']') {
            let (before, inside) = r.rsplit_once('[').ok_or_else(bad)?;
            if !inside.contains(':') {
                return Err(bad());
            }
            (before.strip_suffix(':').ok_or_else(bad)?, inside.to_string())
        } else {
            let (before, h) = rest.rsplit_once(':').ok_or_else(bad)?;
            (before, h.to_string())
        };
        let (bind, port) = match rest.rsplit_once(':') {
            Some((b, p)) if !b.contains(':') || b.starts_with('[') => (Some(b), p),
            Some(_) => return Err(bad()),
            None => (None, rest),
        };
        let valid_host = !host.is_empty()
            && (host.contains(':') && host.parse::<Ipv6Addr>().is_ok()
                || host.bytes().all(|c| c.is_ascii_alphanumeric() || c == b'.' || c == b'-' || c == b'_'));
        if !valid_host {
            return Err(format!("invalid host in '{spec}'"));
        }
        let port: u16 = port.parse().ok().filter(|p| *p > 0).ok_or_else(|| format!("invalid port in '{spec}'"))?;
        let hostport: u16 =
            hostport.parse().ok().filter(|p| *p > 0).ok_or_else(|| format!("invalid port in '{spec}'"))?;
        let ip: IpAddr = match bind {
            None if global => Ipv4Addr::UNSPECIFIED.into(),
            None => Ipv4Addr::LOCALHOST.into(),
            Some(b) => b
                .trim_start_matches('[')
                .trim_end_matches(']')
                .parse()
                .map_err(|_| format!("invalid bind address in '{spec}'"))?,
        };
        Ok(Forward { bind: SocketAddr::new(ip, port), host, port: hostport, label: String::new() })
    }

    pub fn target(&self) -> String {
        if self.host.contains(':') {
            format!("[{}]:{}", self.host, self.port)
        } else {
            format!("{}:{}", self.host, self.port)
        }
    }
}

impl fmt::Display for Forward {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        write!(f, "{} -> {}", self.bind, self.target())
    }
}

#[derive(Clone, Copy, Debug, PartialEq, Eq, PartialOrd, Ord)]
pub enum LogLevel {
    Info,
    Verbose,
    Debug,
}

#[derive(Clone, Debug)]
pub struct Config {
    /// DNS resolver; `None`: the system one.
    pub resolver: Option<IpAddr>,
    /// Answer encoding; `None`: probed.
    pub encoding: Option<Encoding>,
    /// Maximum DNS message size (512 to 4096); `None`: probed among 1232 and 512.
    pub size: Option<u16>,
    /// Maximum number of queries in flight.
    pub parallel: usize,
    /// Maximum upstream bytes per query; 0: as many as fit in the name (128).
    pub max_write: usize,
    /// Time after which a query is considered lost, at most.
    pub max_timeout: Duration,
    /// Maximum number of queries per second (public resolvers throttle chatty clients).
    pub rate: u32,
    /// Software version sent to the server (for its logs).
    pub software: String,
    pub log_level: LogLevel,
}

impl Default for Config {
    fn default() -> Self {
        Config {
            resolver: None,
            encoding: None,
            size: None,
            parallel: 16,
            max_write: 0,
            max_timeout: Duration::from_secs(3),
            rate: 400,
            software: format!("vpnoverdns-rust/{} {}-{}", env!("CARGO_PKG_VERSION"), std::env::consts::OS, std::env::consts::ARCH),
            log_level: LogLevel::Info,
        }
    }
}

/// Traffic of one local port, across sessions.
#[derive(Clone, Debug)]
pub struct ForwardStats {
    pub bind: SocketAddr,
    pub label: String,
    pub target: String,
    /// Connections open now.
    pub active: usize,
    pub connections: u64,
    pub bytes_up: u64,
    pub bytes_down: u64,
}

#[derive(Clone, Debug, Default)]
pub struct Stats {
    pub bytes_up: u64,
    pub bytes_down: u64,
    pub queries: u64,
    pub lost: u64,
    pub in_flight: usize,
    pub srtt_ms: u32,
    pub streams: usize,
    pub forwards: Vec<ForwardStats>,
}

/// Everything the tunnel reports, in order.
#[derive(Clone, Debug)]
pub enum Event {
    Log { level: LogLevel, message: String },
    /// The best encoding the resolvers let through.
    Probed { encoding: Encoding, size: u16 },
    SessionOpened { session_id: u32, anonymous: bool, lifetime_seconds: Option<u16>, allowed_ports: Vec<u16> },
    /// Message from the server (maintenance, quota...).
    ServerMessage(String),
    /// A local port listens (with the port really bound when 0 was asked).
    Listening(Forward),
    ForwardFailed { forward: Forward, error: String },
    ForwardRemoved(SocketAddr),
    /// A session is being opened (probe, authentication).
    SessionConnecting,
    /// The session ended; the local ports keep listening (application mode).
    SessionClosed { reason: String, error: bool },
    StreamOpened { stream: u16, target: String },
    StreamRefused { stream: u16, target: String, reason: String },
    StreamClosed { stream: u16 },
    /// Every second while the tunnel runs.
    Stats(Stats),
    /// Monthly traffic of the account through the DNS tunnel (up + down), and its quota (token sessions only).
    Quota { used_bytes: u64, quota_bytes: u64 },
    /// Last event: `error` is `None` after a normal stop.
    Closed { error: Option<String> },
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn forwards() {
        let f = Forward::parse("2222:example.com:22", false).unwrap();
        assert_eq!(f.bind, "127.0.0.1:2222".parse().unwrap());
        assert!(f.label.is_empty());
        assert_eq!((f.host.as_str(), f.port), ("example.com", 22));
        let f = Forward::parse("0.0.0.0:2222:[2001:db8::1]:22", false).unwrap();
        assert_eq!(f.bind, "0.0.0.0:2222".parse().unwrap());
        assert_eq!(f.host, "2001:db8::1");
        let f = Forward::parse("[::1]:2222:h:22", false).unwrap();
        assert_eq!(f.bind, "[::1]:2222".parse().unwrap());
        assert_eq!(Forward::parse("2222:h:22", true).unwrap().bind, "0.0.0.0:2222".parse().unwrap());
        for bad in ["2222", "2222:h", "99999:h:22", "2222:h:0", "1.2.3.400:2222:h:22", "2222:h;x:22", ":h:22", "2222::22"] {
            assert!(Forward::parse(bad, false).is_err(), "{bad}");
        }
    }

    #[test]
    fn tokens() {
        let t = Token::parse(&format!("vod3_{}_{}", "a".repeat(8), "b".repeat(52))).unwrap();
        assert_eq!(t.id, [0u8; 5]);
        assert!(Token::parse("vod3_abc_def").is_err());
        assert!(Token::parse(&format!("vod3_{}_{}", "A".repeat(8), "b".repeat(52))).is_err());
    }
}
