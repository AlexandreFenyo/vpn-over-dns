//! Probe, session setup, reliable transport and stream multiplexing (same algorithms as the reference Perl
//! client `client-perl/vpnoverdns3.pl` and the server `net.fenyo.vpnoverdns.v3`).

use std::collections::{HashMap, VecDeque};
use std::io;
use std::net::{IpAddr, Ipv4Addr, Ipv6Addr, SocketAddr};
use std::sync::Arc;
use std::time::{Duration, Instant};

use rand::RngCore;
use tokio::io::{AsyncReadExt, AsyncWriteExt};
use tokio::net::tcp::{OwnedReadHalf, OwnedWriteHalf};
use tokio::net::{TcpListener, TcpStream, UdpSocket};
use tokio::sync::{mpsc, oneshot};
use tokio::task::JoinHandle;

use crate::proto::*;
use crate::{Config, Credentials, Event, Forward, ForwardStats, LogLevel, Stats};

type Events = mpsc::UnboundedSender<Event>;

const MUXOUT_HIGH: usize = 65536; // stop reading the local connections above this many bytes waiting

// ---------------------------------------------------------------- public handle

enum Command {
    Stop,
    Connect,
    Disconnect,
    AddForward(Forward),
    RemoveForward(SocketAddr),
    Update(Box<Config>, Credentials),
}

/// How a tunnel opens and closes its sessions.
#[derive(Clone, Debug)]
pub struct ServiceOptions {
    /// Opens a session at once; else at the first local connection, or on [`Tunnel::connect`].
    pub eager: bool,
    /// Closes the session after this time without any stream (the local ports keep listening).
    pub idle_timeout: Option<Duration>,
    /// The whole tunnel stops when its session ends (command line client); else it waits for the next
    /// local connection (application), retrying after failures with a growing delay (2 s to 30 s).
    pub stop_when_session_ends: bool,
}

/// Local ports forwarded through the DNS tunnel, and the sessions that carry their connections.
pub struct Tunnel {
    commands: mpsc::UnboundedSender<Command>,
    task: JoinHandle<()>,
}

impl Tunnel {
    /// Command line mode: binds the local ports (errors are returned at once), opens the session at once and
    /// stops when it ends. Events, ending with [`Event::Closed`], are sent to `events`.
    pub async fn start(config: Config, credentials: Credentials, forwards: Vec<Forward>, events: Events) -> io::Result<Tunnel> {
        if config.resolver.is_none() {
            crate::system_resolver()?;
        }
        let opts = ServiceOptions { eager: true, idle_timeout: None, stop_when_session_ends: true };
        Self::spawn(config, credentials, forwards, opts, events, true).await
    }

    /// Application mode: the local ports listen until [`Tunnel::stop`], sessions are opened when needed and
    /// closed when idle. A port that can not be bound is reported by an [`Event::ForwardFailed`].
    pub async fn start_service(config: Config, credentials: Credentials, forwards: Vec<Forward>, options: ServiceOptions, events: Events) -> Tunnel {
        Self::spawn(config, credentials, forwards, options, events, false).await.expect("bindings are not strict")
    }

    async fn spawn(config: Config, credentials: Credentials, forwards: Vec<Forward>, opts: ServiceOptions, events: Events, strict: bool) -> io::Result<Tunnel> {
        let (atx, arx) = mpsc::unbounded_channel();
        let mut listeners = Listeners { map: HashMap::new(), stats: HashMap::new(), tx: atx, events: events.clone() };
        for f in forwards {
            if let Err(e) = listeners.add(f.clone()).await {
                if strict {
                    return Err(e);
                }
                let _ = events.send(Event::ForwardFailed { forward: f, error: e.to_string() });
            }
        }
        let (ctx, crx) = mpsc::unbounded_channel();
        let task = tokio::spawn(async move {
            let ev = events.clone();
            let result = service(Settings { cfg: config, creds: credentials }, opts, listeners, arx, crx, events).await;
            let _ = ev.send(Event::Closed { error: result.err() });
        });
        Ok(Tunnel { commands: ctx, task })
    }

    /// Stops everything: session, local ports.
    pub fn stop(&self) {
        let _ = self.commands.send(Command::Stop);
    }
    /// Opens a session now (application mode).
    pub fn connect(&self) {
        let _ = self.commands.send(Command::Connect);
    }
    /// Closes the current session; the local ports keep listening (application mode).
    pub fn disconnect(&self) {
        let _ = self.commands.send(Command::Disconnect);
    }
    /// Listens on a new local port; port 0 picks a free one, given by the [`Event::Listening`] of the same label.
    pub fn add_forward(&self, f: Forward) {
        let _ = self.commands.send(Command::AddForward(f));
    }
    /// Stops listening on a local port (as given by [`Event::Listening`]).
    pub fn remove_forward(&self, bind: SocketAddr) {
        let _ = self.commands.send(Command::RemoveForward(bind));
    }
    /// New settings or credentials, used from the next session on.
    pub fn update(&self, config: Config, credentials: Credentials) {
        let _ = self.commands.send(Command::Update(Box::new(config), credentials));
    }
    /// Waits for the end of the tunnel task.
    pub async fn join(self) {
        let _ = self.task.await;
    }
}

struct Settings {
    cfg: Config,
    creds: Credentials,
}

/// The local ports and their statistics; they live as long as the tunnel, across sessions.
struct Listeners {
    map: HashMap<SocketAddr, JoinHandle<()>>,
    stats: HashMap<SocketAddr, ForwardStats>,
    tx: mpsc::UnboundedSender<Accepted>,
    events: Events,
}

impl Listeners {
    async fn add(&mut self, f: Forward) -> io::Result<SocketAddr> {
        let l = TcpListener::bind(f.bind).await.map_err(|e| io::Error::new(e.kind(), format!("can not listen on {}: {e}", f.bind)))?;
        let addr = l.local_addr()?;
        let tx = self.tx.clone();
        let (host, port) = (f.host.clone(), f.port);
        let task = tokio::spawn(async move {
            loop {
                match l.accept().await {
                    Ok((stream, _)) => {
                        let _ = stream.set_nodelay(true);
                        if tx.send(Accepted { stream, host: host.clone(), port, listener: addr }).is_err() {
                            return;
                        }
                    }
                    Err(_) => tokio::time::sleep(Duration::from_millis(100)).await,
                }
            }
        });
        if let Some(old) = self.map.insert(addr, task) {
            old.abort();
        }
        let f = Forward { bind: addr, ..f };
        self.stats.insert(
            addr,
            ForwardStats { bind: addr, label: f.label.clone(), target: f.target(), active: 0, connections: 0, bytes_up: 0, bytes_down: 0 },
        );
        let _ = self.events.send(Event::Listening(f));
        Ok(addr)
    }

    fn remove(&mut self, addr: SocketAddr) {
        self.stats.remove(&addr);
        if let Some(t) = self.map.remove(&addr) {
            t.abort();
            let _ = self.events.send(Event::ForwardRemoved(addr));
        }
    }

    fn snapshot(&self) -> Vec<ForwardStats> {
        let mut v: Vec<ForwardStats> = self.stats.values().cloned().collect();
        v.sort_by_key(|f| f.bind.port());
        v
    }
}

impl Drop for Listeners {
    fn drop(&mut self) {
        for t in self.map.values() {
            t.abort();
        }
    }
}

async fn dns_socket(resolver: IpAddr) -> io::Result<Arc<UdpSocket>> {
    let local: SocketAddr = match resolver {
        IpAddr::V4(_) => (Ipv4Addr::UNSPECIFIED, 0).into(),
        IpAddr::V6(_) => (Ipv6Addr::UNSPECIFIED, 0).into(),
    };
    let s = UdpSocket::bind(local).await?;
    s.connect((resolver, 53)).await?;
    Ok(Arc::new(s))
}

// ---------------------------------------------------------------- synchronous exchanges (before the tunnel runs)

struct Link {
    sock: Arc<UdpSocket>,
    qid: u16,
    buf: Vec<u8>,
}

impl Link {
    fn new(sock: Arc<UdpSocket>) -> Link {
        Link { sock, qid: rand::random(), buf: vec![0u8; 65536] }
    }

    fn next_qid(&mut self) -> u16 {
        self.qid = self.qid.wrapping_add(1);
        self.qid
    }

    async fn send(&self, id: u16, name: &str, qtype: u16) {
        let _ = self.sock.send(&dns_packet(id, name, qtype)).await;
    }

    /// One query, `tries` attempts: returns (rcode, body).
    async fn exchange(&mut self, name: &str, enc: Encoding, tries: u32, timeout: Duration) -> Option<(u8, Vec<u8>)> {
        for attempt in 0..tries {
            let id: u16 = rand::random();
            self.send(id, name, enc.qtype()).await;
            let deadline = Instant::now() + timeout;
            loop {
                let left = deadline.saturating_duration_since(Instant::now());
                if left.is_zero() {
                    break;
                }
                match tokio::time::timeout(left, self.sock.recv(&mut self.buf)).await {
                    Ok(Ok(n)) => {
                        if let Some(a) = dns_parse(&self.buf[..n]) {
                            if a.id == id {
                                if let Some(p) = payload(enc, &a.records) {
                                    return Some(p);
                                }
                                // the resolver answered an error (SERVFAIL...): often short-lived, ask again a little later
                                if attempt + 1 < tries {
                                    tokio::time::sleep(Duration::from_millis(300 << attempt)).await;
                                }
                                break;
                            }
                        }
                    }
                    Ok(Err(_)) => tokio::time::sleep(Duration::from_millis(50)).await, // ICMP unreachable...
                    Err(_) => break,
                }
            }
        }
        None
    }
}

fn log(events: &Events, cfg: &Config, level: LogLevel, message: impl Into<String>) {
    if level <= cfg.log_level {
        let _ = events.send(Event::Log { level, message: message.into() });
    }
}

/// Finds the most efficient encoding and size that the resolvers let through.
async fn probe(link: &mut Link, cfg: &Config, events: &Events) -> Result<(Encoding, u16), String> {
    struct Cand {
        enc: Encoding,
        size: u16,
        qlen: usize,
        ok: Option<bool>,
        /// The resolver answered without the server's data in this round (error or empty answer): not final.
        refused: bool,
    }
    let sizes: Vec<u16> = match cfg.size {
        Some(s) => vec![s],
        None => vec![1232, 512],
    };
    let mut cands: Vec<Cand> = sizes
        .iter()
        .flat_map(|&size| {
            Encoding::ALL.into_iter().filter(|e| cfg.encoding.map_or(true, |c| c == *e)).map(move |enc| Cand { enc, size, qlen: 0, ok: None, refused: false })
        })
        .collect();
    let mut pending: HashMap<u16, usize> = HashMap::new();
    let mut resolver_error: Option<u8> = None;
    for round in 0..4u32 {
        if round > 0 {
            if cands.iter().any(|c| c.ok == Some(true)) {
                // something works: one more chance for the lost queries only
                if round > 1 || !cands.iter().any(|c| c.ok.is_none() && !c.refused) {
                    break;
                }
            } else if cands.iter().any(|c| c.refused) {
                // only errors from the resolver, possibly within milliseconds: they are often short-lived
                tokio::time::sleep(Duration::from_millis(400 << round)).await;
            } else if round > 1 {
                break; // nothing answers
            }
        }
        for (i, c) in cands.iter_mut().enumerate() {
            if c.ok.is_some() {
                continue;
            }
            c.refused = false;
            let mut data = vec![c.enc as u8];
            data.extend_from_slice(&c.size.to_be_bytes());
            let qid = link.next_qid();
            let name = query_name(&header(0, KIND_PROBE, 0, qid, 0, 0, None, &data), &data);
            c.qlen = question_len(&name);
            let id: u16 = rand::random();
            pending.insert(id, i);
            link.send(id, &name, c.enc.qtype()).await;
        }
        let deadline = Instant::now() + Duration::from_millis(2500);
        while cands.iter().any(|c| c.ok.is_none() && !c.refused) {
            let left = deadline.saturating_duration_since(Instant::now());
            if left.is_zero() {
                break;
            }
            let n = match tokio::time::timeout(left, link.sock.recv(&mut link.buf)).await {
                Ok(Ok(n)) => n,
                Ok(Err(_)) => {
                    tokio::time::sleep(Duration::from_millis(50)).await;
                    continue;
                }
                Err(_) => break,
            };
            let Some(a) = dns_parse(&link.buf[..n]) else { continue };
            let Some(i) = pending.remove(&a.id) else { continue };
            let c = &mut cands[i];
            let mut ok = false;
            let answer = payload(c.enc, &a.records);
            if answer.is_none() && a.records.is_empty() {
                log(events, cfg, LogLevel::Debug, format!("probe {} {}: the resolver answered {}", c.enc.name(), c.size, dns_error_name(a.rcode)));
                resolver_error = Some(a.rcode);
                if c.ok.is_none() {
                    c.refused = true;
                }
                continue;
            }
            if let Some((RC_OK, body)) = answer {
                if body.len() >= 2 {
                    let count = u16::from_be_bytes([body[0], body[1]]) as usize;
                    let pattern = &body[2..];
                    let min = capacity(c.enc, c.qlen, c.size as usize).saturating_sub(3 + 2 + 16);
                    ok = pattern.len() == count && pattern.iter().enumerate().all(|(i, b)| *b == i as u8) && count >= min;
                }
            }
            log(events, cfg, LogLevel::Debug, format!("probe {} {}: {}", c.enc.name(), c.size, if ok { "ok" } else { "failed" }));
            c.ok = Some(ok);
        }
    }
    let pollq = question_len(&query_name(&[0u8; 13], &[]));
    cands
        .iter()
        .filter(|c| c.ok == Some(true))
        .max_by_key(|c| (capacity(c.enc, pollq, c.size as usize), std::cmp::Reverse(c.enc as u8)))
        .map(|c| (c.enc, c.size))
        .ok_or_else(|| match resolver_error {
            Some(rc) => format!("the DNS resolver answers {} instead of the server's data: try again or choose another resolver", dns_error_name(rc)),
            None => "no answer from the server through the DNS resolver".to_string(),
        })
}

struct Session {
    sid: u32,
    key: [u8; 32],
    anonymous: bool,
    lifetime: Option<u16>,
}

async fn open_session(link: &mut Link, cfg: &Config, creds: &Credentials, enc: Encoding, max: u16, events: &Events) -> Result<Session, String> {
    let mut nc = [0u8; 8];
    rand::thread_rng().fill_bytes(&mut nc);
    let mut tail = vec![enc as u8];
    tail.extend_from_slice(&max.to_be_bytes());
    tail.extend_from_slice(&0u16.to_be_bytes()); // capabilities
    tail.extend_from_slice(cfg.software.as_bytes());
    let tries = 4;
    match creds {
        Credentials::Anonymous => {
            let mut data = nc.to_vec();
            data.extend_from_slice(&tail);
            let name = query_name(&header(0, KIND_ANON, 0, link.next_qid(), 0, 0, None, &data), &data);
            let (rc, body) = link.exchange(&name, enc, tries, cfg.max_timeout).await.ok_or("no answer to the session request")?;
            if rc != RC_OK || body.len() < 13 {
                return Err(format!("anonymous session refused: {}", rc_name(rc)));
            }
            let sid = u32::from_be_bytes([0, body[0], body[1], body[2]]);
            let ns = &body[3..11];
            let lifetime = u16::from_be_bytes([body[11], body[12]]);
            let key = hmac_sha256(b"vpnoverdns-v3-anonymous", &[b"key", &body[0..3], &nc, ns]);
            if body.len() > 13 {
                let _ = events.send(Event::ServerMessage(String::from_utf8_lossy(&body[13..]).into_owned()));
            }
            Ok(Session { sid, key, anonymous: true, lifetime: Some(lifetime) })
        }
        Credentials::Token(token) => {
            let kt = token.kt();
            let mut data = token.id.to_vec();
            data.extend_from_slice(&nc);
            data.extend_from_slice(&tail);
            let name = query_name(&header(0, KIND_HELLO, 0, link.next_qid(), 0, 0, None, &data), &data);
            let (rc, body) = link.exchange(&name, enc, tries, cfg.max_timeout).await.ok_or("no answer to the session request")?;
            if rc != RC_OK || body.len() < 11 {
                // stable wording: the applications recognize "token unknown" / "token revoked" to explain what to do
                return Err(match rc {
                    RC_AUTH_FAILED => "token unknown: deleted, or mistyped; create a new one at https://www.vpnoverdns.com/account/".into(),
                    RC_DENIED => "token revoked or account deleted; create a new one at https://www.vpnoverdns.com/account/".into(),
                    _ => format!("session refused: {}", rc_name(rc)),
                });
            }
            let sid3 = body[0..3].to_vec();
            let ns = body[3..11].to_vec();
            let sid = u32::from_be_bytes([0, sid3[0], sid3[1], sid3[2]]);
            let proof = hmac_sha256(&kt, &[b"auth", &sid3, &nc, &ns]);
            let name = query_name(&header(sid, KIND_AUTH, 0, link.next_qid(), 0, 0, None, &proof[..16]), &proof[..16]);
            let (rc, body) = link.exchange(&name, enc, tries, cfg.max_timeout).await.ok_or("no answer to the authentication request")?;
            if rc != RC_OK || body.len() < 17 {
                return Err(format!("authentication failed: {}", rc_name(rc)));
            }
            if body[0..16] != hmac_sha256(&kt, &[b"srv", &sid3, &nc, &ns])[..16] {
                return Err("the server could not prove its identity".into());
            }
            let key = hmac_sha256(&kt, &[b"key", &sid3, &nc, &ns]);
            let nports = body[16] as usize;
            let ports: Vec<u16> = body[17..].chunks_exact(2).take(nports).map(|p| u16::from_be_bytes([p[0], p[1]])).collect();
            let motd = body.get(17 + 2 * nports..).unwrap_or(&[]);
            if !motd.is_empty() {
                let _ = events.send(Event::ServerMessage(String::from_utf8_lossy(motd).into_owned()));
            }
            let _ = events.send(Event::SessionOpened { session_id: sid, anonymous: false, lifetime_seconds: None, allowed_ports: ports });
            Ok(Session { sid, key, anonymous: false, lifetime: None })
        }
    }
}

// ---------------------------------------------------------------- round-trip time test (no session)

#[derive(Clone, Debug)]
pub struct RttResult {
    pub sent: u32,
    pub answered: u32,
    pub average: Duration,
}

/// Sends `count` probe queries (at most `config.parallel` in flight) and measures the round-trip time.
pub async fn rtt_check(config: &Config, count: u32) -> io::Result<RttResult> {
    let resolver = match config.resolver {
        Some(r) => r,
        None => crate::system_resolver()?,
    };
    let mut link = Link::new(dns_socket(resolver).await?);
    let enc = config.encoding.unwrap_or(Encoding::TxtB64);
    let mut pending: HashMap<u16, Instant> = HashMap::new();
    let (mut sent, mut ok, mut total) = (0u32, 0u32, Duration::ZERO);
    while sent < count || !pending.is_empty() {
        while sent < count && pending.len() < config.parallel {
            let mut data = vec![enc as u8];
            data.extend_from_slice(&512u16.to_be_bytes());
            let name = query_name(&header(0, KIND_PROBE, 0, link.next_qid(), 0, 0, None, &data), &data);
            let id: u16 = rand::random();
            link.send(id, &name, enc.qtype()).await;
            pending.insert(id, Instant::now());
            sent += 1;
        }
        if let Ok(Ok(n)) = tokio::time::timeout(Duration::from_millis(50), link.sock.recv(&mut link.buf)).await {
            if n >= 2 {
                if let Some(t) = pending.remove(&u16::from_be_bytes([link.buf[0], link.buf[1]])) {
                    // only the server's data counts: a resolver that refuses at once (REFUSED, SERVFAIL) is not a fast one
                    if dns_parse(&link.buf[..n]).is_some_and(|a| payload(enc, &a.records).is_some()) {
                        total += t.elapsed();
                        ok += 1;
                    }
                }
            }
        }
        pending.retain(|_, t| t.elapsed() < config.max_timeout);
    }
    Ok(RttResult { sent, answered: ok, average: if ok > 0 { total / ok } else { Duration::ZERO } })
}

// ---------------------------------------------------------------- tunnel

struct UpPkt {
    seq: u16,
    data: Vec<u8>,
    sent: Option<Instant>,
    in_flight: bool,
}

struct Waiting {
    qid: u16,
    sent: Instant,
    pkt: Option<u16>,
}

enum WriterMsg {
    Data(Vec<u8>),
    Shutdown,
}

enum StreamEvent {
    Data(u16, Vec<u8>),
    Eof(u16),
    WriteError(u16),
}

struct Accepted {
    stream: TcpStream,
    host: String,
    port: u16,
    listener: SocketAddr,
}

struct Stream {
    target: String,
    listener: SocketAddr,
    open: bool,
    fin_recv: bool,
    fin_sent: bool,
    shut: bool,
    writer: mpsc::UnboundedSender<WriterMsg>,
    open_signal: Option<oneshot::Sender<()>>,
    tasks: [JoinHandle<()>; 2],
}

struct Engine {
    cfg: Config,
    events: Events,
    enc: Encoding,
    sid: u32,
    key: Option<[u8; 32]>,
    lifetime: Option<u16>,
    qid: u16,
    waiting: HashMap<u16, Waiting>,
    streams: HashMap<u16, Stream>,
    next_stream: u16,
    muxout: Vec<u8>,
    muxin: Vec<u8>,
    up: VecDeque<UpPkt>,
    up_next: u16,
    down_last: u16,
    down_buf: HashMap<u16, Vec<u8>>,
    srtt: f64,
    last_activity: Instant,
    last_poll: Instant,
    rate_budget: f64,
    rate_time: Instant,
    running: bool,
    leaving: bool,
    stats: Stats,
    fwd: HashMap<SocketAddr, ForwardStats>,
    end_reason: Option<String>,
    stream_tx: mpsc::Sender<StreamEvent>,
    sock: Arc<UdpSocket>,
}

enum SessionEnd {
    Stop,
    Closed(String),
    Failed(String),
}

async fn service(
    mut settings: Settings,
    opts: ServiceOptions,
    mut listeners: Listeners,
    mut accepted: mpsc::UnboundedReceiver<Accepted>,
    mut commands: mpsc::UnboundedReceiver<Command>,
    events: Events,
) -> Result<(), String> {
    let mut pending: VecDeque<Accepted> = VecDeque::new();
    let mut want = opts.eager;
    let mut failures: u32 = 0;
    let mut retry_at: Option<Instant> = None;
    loop {
        let ready = retry_at.map_or(true, |t| Instant::now() >= t);
        if ready && (want || !pending.is_empty()) {
            want = false;
            retry_at = None;
            let _ = events.send(Event::SessionConnecting);
            let end = session(&mut settings, &opts, &mut listeners, &mut accepted, &mut commands, &mut pending, &events).await;
            for f in listeners.stats.values_mut() {
                f.active = 0;
            }
            let _ = events.send(Event::Stats(Stats { forwards: listeners.snapshot(), ..Stats::default() }));
            match end {
                SessionEnd::Stop => return Ok(()),
                SessionEnd::Failed(e) => {
                    pending.clear();
                    if opts.stop_when_session_ends {
                        return Err(e);
                    }
                    failures += 1;
                    retry_at = Some(Instant::now() + Duration::from_secs((1u64 << failures.min(5)).min(30)));
                    let _ = events.send(Event::SessionClosed { reason: e, error: true });
                }
                SessionEnd::Closed(reason) => {
                    failures = 0;
                    if opts.stop_when_session_ends {
                        return Ok(());
                    }
                    let _ = events.send(Event::SessionClosed { reason, error: false });
                }
            }
            continue;
        }
        let wait = retry_at.map_or(Duration::from_secs(3600), |t| t.saturating_duration_since(Instant::now()));
        tokio::select! {
            Some(a) = accepted.recv() => pending.push_back(a),   // served by the next session
            c = commands.recv() => match c {
                None | Some(Command::Stop) => return Ok(()),
                Some(Command::Connect) => { want = true; retry_at = None; }
                Some(Command::Disconnect) => { pending.clear(); retry_at = None; }
                Some(Command::AddForward(f)) => {
                    if let Err(e) = listeners.add(f.clone()).await {
                        let _ = events.send(Event::ForwardFailed { forward: f, error: e.to_string() });
                    }
                }
                Some(Command::RemoveForward(a)) => listeners.remove(a),
                Some(Command::Update(c, cr)) => { settings.cfg = *c; settings.creds = cr; }
            },
            _ = tokio::time::sleep(wait) => {}
        }
    }
}

/// One session: probe, authentication, then forwarding until a command, the idle timeout or the server ends it.
async fn session(
    settings: &mut Settings,
    opts: &ServiceOptions,
    listeners: &mut Listeners,
    accepted: &mut mpsc::UnboundedReceiver<Accepted>,
    commands: &mut mpsc::UnboundedReceiver<Command>,
    pending: &mut VecDeque<Accepted>,
    events: &Events,
) -> SessionEnd {
    let cfg = settings.cfg.clone();
    let creds = settings.creds.clone();
    let resolver = match cfg.resolver {
        Some(r) => r,
        None => match crate::system_resolver() {
            Ok(r) => r,
            Err(e) => return SessionEnd::Failed(e.to_string()),
        },
    };
    let sock = match dns_socket(resolver).await {
        Ok(s) => s,
        Err(e) => return SessionEnd::Failed(format!("DNS resolver {resolver}: {e}")),
    };
    log(events, &cfg, LogLevel::Verbose, format!("DNS resolver: {resolver}"));
    let mut link = Link::new(sock.clone());

    // probe and authentication, still obeying the commands
    let (enc, session) = {
        let setup = async {
            let (enc, max) = probe(&mut link, &cfg, events).await?;
            let _ = events.send(Event::Probed { encoding: enc, size: max });
            let s = open_session(&mut link, &cfg, &creds, enc, max, events).await?;
            Ok::<_, String>((enc, s))
        };
        tokio::pin!(setup);
        loop {
            tokio::select! {
                r = &mut setup => match r {
                    Ok(v) => break v,
                    Err(e) => return SessionEnd::Failed(e),
                },
                c = commands.recv() => match c {
                    None | Some(Command::Stop) => return SessionEnd::Stop,
                    Some(Command::Disconnect) => { pending.clear(); return SessionEnd::Closed("disconnected".into()); }
                    Some(Command::Connect) => {}
                    Some(Command::AddForward(f)) => {
                        if let Err(e) = listeners.add(f.clone()).await {
                            let _ = events.send(Event::ForwardFailed { forward: f, error: e.to_string() });
                        }
                    }
                    Some(Command::RemoveForward(a)) => listeners.remove(a),
                    Some(Command::Update(c, cr)) => { settings.cfg = *c; settings.creds = cr; }
                },
            }
        }
    };
    if session.anonymous {
        let _ = events.send(Event::SessionOpened {
            session_id: session.sid,
            anonymous: true,
            lifetime_seconds: session.lifetime,
            allowed_ports: vec![22],
        });
    }

    let (stream_tx, mut stream_rx) = mpsc::channel(64);
    let now = Instant::now();
    let long_ago = now.checked_sub(Duration::from_secs(10)).unwrap_or(now);
    let mut e = Engine {
        cfg,
        events: events.clone(),
        enc,
        sid: session.sid,
        key: Some(session.key),
        lifetime: session.lifetime,
        qid: link.qid,
        waiting: HashMap::new(),
        streams: HashMap::new(),
        next_stream: 0,
        muxout: Vec::new(),
        muxin: Vec::new(),
        up: VecDeque::new(),
        up_next: 1,
        down_last: 0,
        down_buf: HashMap::new(),
        srtt: 0.3,
        last_activity: long_ago,
        last_poll: long_ago,
        rate_budget: 0.0,
        rate_time: now,
        running: true,
        leaving: false,
        stats: Stats::default(),
        fwd: std::mem::take(&mut listeners.stats),
        end_reason: None,
        stream_tx,
        sock: sock.clone(),
    };
    for a in pending.drain(..) {
        e.on_accept(a);
    }

    let mut end: Option<SessionEnd> = None;
    let mut idle_since: Option<Instant> = None;
    let mut buf = vec![0u8; 65536];
    let mut tick = tokio::time::interval(Duration::from_millis(20));
    tick.set_missed_tick_behavior(tokio::time::MissedTickBehavior::Skip);
    let mut last_stats = Instant::now();
    while e.running {
        e.pump().await;
        let room = e.muxout.len() < MUXOUT_HIGH;
        tokio::select! {
            r = sock.recv(&mut buf) => if let Ok(n) = r { e.on_datagram(&buf[..n]) },
            Some(a) = accepted.recv() => e.on_accept(a),
            Some(ev) = stream_rx.recv(), if room => e.on_stream_event(ev),
            c = commands.recv() => match c {
                None | Some(Command::Stop) => { end = Some(SessionEnd::Stop); e.running = false; }
                Some(Command::Disconnect) => { end = Some(SessionEnd::Closed("disconnected".into())); e.running = false; }
                Some(Command::Connect) => {}
                Some(Command::AddForward(f)) => match listeners.add(f.clone()).await {
                    Ok(addr) => {
                        if let Some(st) = listeners.stats.remove(&addr) {
                            e.fwd.insert(addr, st);
                        }
                    }
                    Err(err) => { let _ = e.events.send(Event::ForwardFailed { forward: f, error: err.to_string() }); }
                },
                Some(Command::RemoveForward(addr)) => { listeners.remove(addr); e.fwd.remove(&addr); }
                Some(Command::Update(c, cr)) => { settings.cfg = *c; settings.creds = cr; }
            },
            _ = tick.tick() => {},
        }
        e.service_streams();
        e.expire_lost();
        if let Some(t) = opts.idle_timeout {
            if e.streams.is_empty() && e.muxout.is_empty() {
                let since = *idle_since.get_or_insert_with(Instant::now);
                if since.elapsed() >= t && e.running {
                    end = Some(SessionEnd::Closed(format!("no connection for {} s", t.as_secs())));
                    e.running = false;
                }
            } else {
                idle_since = None;
            }
        }
        if last_stats.elapsed() >= Duration::from_secs(1) {
            last_stats = Instant::now();
            e.send_stats();
        }
    }

    // tell the server we leave (best effort)
    e.leaving = true;
    if e.key.is_some() {
        frame(&mut e.muxout, F_BYE, 0, &[]);
        let deadline = Instant::now() + Duration::from_millis(1500);
        while Instant::now() < deadline && e.key.is_some() && (!e.muxout.is_empty() || !e.up.is_empty()) {
            e.pump().await;
            if let Ok(Ok(n)) = tokio::time::timeout(Duration::from_millis(50), sock.recv(&mut buf)).await {
                e.on_datagram(&buf[..n]);
            }
        }
    }
    let ids: Vec<u16> = e.streams.keys().copied().collect();
    for id in ids {
        e.close_stream(id, true);
    }
    e.send_stats();
    log(&e.events, &e.cfg, LogLevel::Verbose, format!("tunnel closed: {} bytes sent, {} bytes received", e.stats.bytes_up, e.stats.bytes_down));
    listeners.stats.extend(e.fwd.drain());
    end.unwrap_or_else(|| SessionEnd::Closed(e.end_reason.take().unwrap_or_else(|| "session ended".into())))
}

impl Engine {
    fn log(&self, level: LogLevel, message: impl Into<String>) {
        log(&self.events, &self.cfg, level, message);
    }

    fn send_stats(&mut self) {
        self.stats.in_flight = self.waiting.len();
        self.stats.srtt_ms = (self.srtt * 1000.0) as u32;
        self.stats.streams = self.streams.len();
        let mut f: Vec<ForwardStats> = self.fwd.values().cloned().collect();
        f.sort_by_key(|x| x.bind.port());
        self.stats.forwards = f;
        let _ = self.events.send(Event::Stats(self.stats.clone()));
    }

    fn query(&mut self, kind: u8, flags: u8, seq: u16, data: &[u8]) -> (u16, String) {
        self.qid = self.qid.wrapping_add(1);
        let h = header(self.sid, kind, flags, self.qid, seq, self.down_last, self.key.as_ref(), data);
        (self.qid, query_name(&h, data))
    }

    /// Sends the queries the tunnel needs: retransmissions, new packets, then polls.
    async fn pump(&mut self) {
        let now = Instant::now();
        let rto = (2.0 * self.srtt + 0.1).clamp(0.3, 5.0);
        let busy = now.duration_since(self.last_activity) < Duration::from_millis(1500)
            || !self.muxout.is_empty()
            || self.up.iter().any(|p| !p.in_flight);
        let target = if busy { self.cfg.parallel } else { 1 };
        let cap = up_capacity(self.cfg.max_write);
        let rate = self.cfg.rate as f64;
        self.rate_budget = (self.rate_budget + now.duration_since(self.rate_time).as_secs_f64() * rate).min(rate / 20.0);
        self.rate_time = now;
        while self.waiting.len() < target && self.rate_budget >= 1.0 && self.key.is_some() {
            self.rate_budget -= 1.0;
            let mut pkt: Option<usize> = self
                .up
                .iter()
                .position(|p| !p.in_flight && p.sent.map_or(true, |s| now.duration_since(s).as_secs_f64() > rto));
            if pkt.is_none() && !self.muxout.is_empty() && self.up.len() < WINDOW {
                let n = cap.min(self.muxout.len());
                let data: Vec<u8> = self.muxout.drain(..n).collect();
                self.stats.bytes_up += data.len() as u64;
                self.up.push_back(UpPkt { seq: self.up_next, data, sent: None, in_flight: false });
                self.up_next = self.up_next.wrapping_add(1);
                pkt = Some(self.up.len() - 1);
            }
            let (qid, name, seq) = match pkt {
                Some(i) => {
                    let (seq, data) = (self.up[i].seq, self.up[i].data.clone());
                    let (qid, name) = self.query(KIND_DATA, FLAG_PACKET, seq, &data);
                    self.up[i].sent = Some(now);
                    self.up[i].in_flight = true;
                    self.last_activity = now;
                    (qid, name, Some(seq))
                }
                None => {
                    // poll; when idle, one at a time and not more than 5 per second
                    if !busy && now.duration_since(self.last_poll) < Duration::from_millis(200) {
                        break;
                    }
                    self.last_poll = now;
                    let (qid, name) = self.query(KIND_DATA, 0, 0, &[]);
                    (qid, name, None)
                }
            };
            let mut id: u16 = rand::random();
            while self.waiting.contains_key(&id) {
                id = rand::random();
            }
            let _ = self.sock.send(&dns_packet(id, &name, self.enc.qtype())).await;
            self.stats.queries += 1;
            self.log(LogLevel::Debug, format!("query {id}: {name}"));
            self.waiting.insert(id, Waiting { qid, sent: now, pkt: seq });
        }
    }

    fn mark_not_in_flight(&mut self, seq: Option<u16>) {
        if let Some(s) = seq {
            if let Some(p) = self.up.iter_mut().find(|p| p.seq == s) {
                p.in_flight = false;
            }
        }
    }

    fn on_datagram(&mut self, buf: &[u8]) {
        if buf.len() < 12 {
            return;
        }
        let Some(q) = self.waiting.remove(&u16::from_be_bytes([buf[0], buf[1]])) else { return };
        self.mark_not_in_flight(q.pkt);
        let rtt = q.sent.elapsed().as_secs_f64();
        self.srtt = 0.875 * self.srtt + 0.125 * rtt;
        let Some(a) = dns_parse(buf) else { return };
        let Some((rc, body)) = payload(self.enc, &a.records) else { return };
        // the session is over on the server side: say it once, and no BYE afterwards
        if rc == RC_EXPIRED || rc == RC_BAD_SESSION {
            if self.key.is_some() {
                let msg = if rc == RC_EXPIRED {
                    match self.lifetime {
                        Some(_) => "session expired (anonymous sessions are limited in time)".to_string(),
                        None => "session expired".to_string(),
                    }
                } else {
                    "the server closed the session".to_string()
                };
                if rc == RC_EXPIRED || !self.leaving {
                    let _ = self.events.send(Event::ServerMessage(msg.clone()));
                }
                self.end_reason = Some(msg);
            }
            self.key = None;
            self.running = false;
            return;
        }
        if rc != RC_OK {
            self.log(LogLevel::Debug, format!("answer: {}", rc_name(rc)));
            return;
        }
        let Some(key) = self.key else { return };
        if body.len() < 8 {
            return;
        }
        let (mac, rest) = body.split_at(3);
        if mac != &hmac_sha256(&key, &[b"S", &q.qid.to_be_bytes(), &[RC_OK], rest])[..3] {
            self.log(LogLevel::Debug, "bad mac in answer");
            return;
        }
        let dseq = u16::from_be_bytes([rest[0], rest[1]]);
        let ack = u16::from_be_bytes([rest[2], rest[3]]);
        let flags = rest[4];
        let data = &rest[5..];
        // acknowledged upstream packets
        while let Some(p) = self.up.front() {
            let d = seqdiff(ack, p.seq);
            if d >= 0 && d < 4 * WINDOW as i32 {
                self.up.pop_front();
            } else {
                break;
            }
        }
        if flags & FLAG_PACKET != 0 {
            let d = seqdiff(dseq, self.down_last);
            if d > 0 && d <= 2 * WINDOW as i32 {
                self.down_buf.insert(dseq, data.to_vec());
                while let Some(chunk) = self.down_buf.remove(&self.down_last.wrapping_add(1)) {
                    self.down_last = self.down_last.wrapping_add(1);
                    self.stats.bytes_down += chunk.len() as u64;
                    self.muxin.extend_from_slice(&chunk);
                }
                self.last_activity = Instant::now();
                self.parse_frames();
            }
        }
    }

    fn parse_frames(&mut self) {
        let mut off = 0;
        while self.muxin.len() - off >= 5 {
            let t = self.muxin[off];
            let id = u16::from_be_bytes([self.muxin[off + 1], self.muxin[off + 2]]);
            let len = u16::from_be_bytes([self.muxin[off + 3], self.muxin[off + 4]]) as usize;
            if self.muxin.len() - off < 5 + len {
                break;
            }
            let data = self.muxin[off + 5..off + 5 + len].to_vec();
            off += 5 + len;
            self.handle_frame(t, id, data);
        }
        self.muxin.drain(..off);
    }

    fn handle_frame(&mut self, t: u8, id: u16, data: Vec<u8>) {
        match t {
            F_OPEN_OK => {
                if let Some(st) = self.streams.get_mut(&id) {
                    st.open = true;
                    if let Some(s) = st.open_signal.take() {
                        let _ = s.send(()); // read the local connection only once the remote one is established
                    }
                    let _ = self.events.send(Event::StreamOpened { stream: id, target: st.target.clone() });
                }
            }
            F_OPEN_ERR => {
                let code = data.first().copied().unwrap_or(0);
                let detail = String::from_utf8_lossy(data.get(1..).unwrap_or(&[])).into_owned();
                let target = self.streams.get(&id).map(|s| s.target.clone()).unwrap_or_default();
                let reason = if detail.is_empty() { open_error_name(code).to_string() } else { format!("{} ({detail})", open_error_name(code)) };
                let _ = self.events.send(Event::StreamRefused { stream: id, target, reason });
                self.close_stream(id, true);
            }
            F_DATA => match self.streams.get(&id) {
                Some(st) => {
                    if let Some(f) = self.fwd.get_mut(&st.listener) {
                        f.bytes_down += data.len() as u64;
                    }
                    let _ = st.writer.send(WriterMsg::Data(data));
                }
                None => frame(&mut self.muxout, F_RST, id, &[]),
            },
            F_FIN => {
                if let Some(st) = self.streams.get_mut(&id) {
                    st.fin_recv = true;
                }
            }
            F_RST => self.close_stream(id, true),
            F_MSG => {
                let _ = self.events.send(Event::ServerMessage(String::from_utf8_lossy(&data).into_owned()));
            }
            F_QUOTA if data.len() >= 16 => {
                let used_bytes = u64::from_be_bytes(data[0..8].try_into().unwrap());
                let quota_bytes = u64::from_be_bytes(data[8..16].try_into().unwrap());
                let _ = self.events.send(Event::Quota { used_bytes, quota_bytes });
            }
            F_BYE => {
                let msg = format!("session closed by the server: {}", String::from_utf8_lossy(&data));
                let _ = self.events.send(Event::ServerMessage(msg.clone()));
                self.end_reason = Some(msg);
                self.running = false;
            }
            _ => {
                if id != 0 {
                    frame(&mut self.muxout, F_RST, id, &[]);
                }
            }
        }
    }

    fn on_accept(&mut self, a: Accepted) {
        let mut id = self.next_stream;
        loop {
            id = (id % 65535) + 1;
            if !self.streams.contains_key(&id) {
                break;
            }
        }
        self.next_stream = id;
        let target = if a.host.contains(':') { format!("[{}]:{}", a.host, a.port) } else { format!("{}:{}", a.host, a.port) };
        if let Some(f) = self.fwd.get_mut(&a.listener) {
            f.active += 1;
            f.connections += 1;
        }
        let (rd, wr) = a.stream.into_split();
        let (open_tx, open_rx) = oneshot::channel();
        let (wtx, wrx) = mpsc::unbounded_channel();
        let reader = tokio::spawn(read_local(id, rd, open_rx, self.stream_tx.clone()));
        let writer = tokio::spawn(write_local(id, wr, wrx, self.stream_tx.clone()));
        self.streams.insert(
            id,
            Stream { target: target.clone(), listener: a.listener, open: false, fin_recv: false, fin_sent: false, shut: false, writer: wtx, open_signal: Some(open_tx), tasks: [reader, writer] },
        );
        let mut d = a.port.to_be_bytes().to_vec();
        d.extend_from_slice(a.host.as_bytes());
        frame(&mut self.muxout, F_OPEN, id, &d);
        self.last_activity = Instant::now();
        self.log(LogLevel::Verbose, format!("new local connection: stream {id} to {target}"));
    }

    fn on_stream_event(&mut self, ev: StreamEvent) {
        match ev {
            StreamEvent::Data(id, d) => {
                if let Some(st) = self.streams.get(&id).filter(|s| s.open && !s.fin_sent) {
                    if let Some(f) = self.fwd.get_mut(&st.listener) {
                        f.bytes_up += d.len() as u64;
                    }
                    frame(&mut self.muxout, F_DATA, id, &d);
                    self.last_activity = Instant::now();
                }
            }
            StreamEvent::Eof(id) => {
                if let Some(st) = self.streams.get_mut(&id) {
                    if !st.fin_sent {
                        st.fin_sent = true;
                        frame(&mut self.muxout, F_FIN, id, &[]);
                    }
                }
            }
            StreamEvent::WriteError(id) => {
                if self.streams.contains_key(&id) {
                    frame(&mut self.muxout, F_RST, id, &[]);
                    self.close_stream(id, true);
                }
            }
        }
    }

    /// Half-close: once the server sent FIN, shut our sending side down (after the queued data); close the
    /// stream once both sides are done.
    fn service_streams(&mut self) {
        let mut done = Vec::new();
        for (id, st) in self.streams.iter_mut() {
            if st.fin_recv && !st.shut {
                let _ = st.writer.send(WriterMsg::Shutdown);
                st.shut = true;
            }
            if st.fin_recv && st.fin_sent {
                done.push(*id);
            }
        }
        for id in done {
            self.close_stream(id, false);
        }
    }

    fn close_stream(&mut self, id: u16, abort: bool) {
        if let Some(st) = self.streams.remove(&id) {
            if let Some(f) = self.fwd.get_mut(&st.listener) {
                f.active = f.active.saturating_sub(1);
            }
            if abort {
                for t in &st.tasks {
                    t.abort();
                }
            }
            // otherwise the writer task drains its queue and exits when its channel closes
            let _ = self.events.send(Event::StreamClosed { stream: id });
            self.log(LogLevel::Verbose, format!("stream {id} closed"));
        }
    }

    /// A lost query must not hold a slot for long (4 smoothed RTTs, at least 0.4 s).
    fn expire_lost(&mut self) {
        let lost = Duration::from_secs_f64((4.0 * self.srtt).max(0.4)).min(self.cfg.max_timeout);
        let expired: Vec<u16> = self.waiting.iter().filter(|(_, w)| w.sent.elapsed() >= lost).map(|(id, _)| *id).collect();
        for id in expired {
            if let Some(w) = self.waiting.remove(&id) {
                self.mark_not_in_flight(w.pkt);
                self.stats.lost += 1;
                self.log(LogLevel::Debug, format!("query {id} lost"));
            }
        }
    }
}

async fn read_local(id: u16, mut rd: OwnedReadHalf, open: oneshot::Receiver<()>, tx: mpsc::Sender<StreamEvent>) {
    if open.await.is_err() {
        return;
    }
    let mut buf = vec![0u8; 8192];
    loop {
        match rd.read(&mut buf).await {
            Ok(0) | Err(_) => {
                let _ = tx.send(StreamEvent::Eof(id)).await;
                return;
            }
            Ok(n) => {
                if tx.send(StreamEvent::Data(id, buf[..n].to_vec())).await.is_err() {
                    return;
                }
            }
        }
    }
}

async fn write_local(id: u16, mut wr: OwnedWriteHalf, mut rx: mpsc::UnboundedReceiver<WriterMsg>, tx: mpsc::Sender<StreamEvent>) {
    while let Some(m) = rx.recv().await {
        match m {
            WriterMsg::Data(d) => {
                if wr.write_all(&d).await.is_err() {
                    let _ = tx.send(StreamEvent::WriteError(id)).await;
                    return;
                }
            }
            WriterMsg::Shutdown => {
                let _ = wr.shutdown().await;
            }
        }
    }
}
