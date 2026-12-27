//! VPN-over-DNS for the native Apple application (SwiftUI, iOS and macOS): the same core as the CLI and the
//! Flutter application (one tunnel at a time, in application mode: the local ports listen as long as the
//! application runs, a session is opened at the first local connection and closed after `idle_seconds` without
//! connection), plus the SSH client of the terminals (russh), exposed to Swift by UniFFI.

mod keys;
mod ssh;

use std::net::{IpAddr, SocketAddr};
use std::sync::{Arc, Mutex, OnceLock};
use std::time::Duration;

use tokio::runtime::Runtime;
use tokio::sync::mpsc;
use vpnoverdns_core::{Config, Credentials, Encoding, Event, Forward, LogLevel, ServiceOptions, Token, Tunnel};

pub use keys::*;
pub use ssh::*;

uniffi::setup_scaffolding!();

pub(crate) fn runtime() -> &'static Runtime {
    static RT: OnceLock<Runtime> = OnceLock::new();
    RT.get_or_init(|| tokio::runtime::Builder::new_multi_thread().worker_threads(3).enable_all().build().expect("tokio runtime"))
}

fn tunnel() -> &'static Mutex<Option<Tunnel>> {
    static T: OnceLock<Mutex<Option<Tunnel>>> = OnceLock::new();
    T.get_or_init(|| Mutex::new(None))
}

#[derive(Debug, uniffi::Error)]
pub enum VodError {
    Failed { message: String },
}

impl std::fmt::Display for VodError {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        match self {
            VodError::Failed { message } => f.write_str(message),
        }
    }
}

impl std::error::Error for VodError {}

impl From<String> for VodError {
    fn from(message: String) -> Self {
        VodError::Failed { message }
    }
}

impl From<&str> for VodError {
    fn from(message: &str) -> Self {
        VodError::Failed { message: message.to_string() }
    }
}

/// Settings of the tunnel, as edited in the application.
#[derive(Clone, Debug, uniffi::Record)]
pub struct AppConfig {
    /// API token (`vod3_...`); `None`: anonymous mode (port 22 only).
    pub token: Option<String>,
    /// DNS resolver address; `None`: the system resolver.
    pub resolver: Option<String>,
    /// `auto`, `txt-raw`, `txt-b64`, `aaaa` or `a`.
    pub encoding: String,
    pub parallel: u32,
    pub rate: u32,
    /// The session is closed after this many seconds without any connection.
    pub idle_seconds: u32,
    pub verbose: bool,
}

/// A local port forwarded to `host:port` on the server side; `local_port` 0 picks a free port.
#[derive(Clone, Debug, uniffi::Record)]
pub struct ForwardSpec {
    pub bind_address: String,
    pub local_port: u16,
    pub host: String,
    pub port: u16,
    /// Given back in the events: the application finds its tunnels and terminals with it.
    pub label: String,
}

#[derive(Clone, Debug, uniffi::Record)]
pub struct UiForwardStats {
    pub label: String,
    pub bind: String,
    pub local_port: u16,
    pub target: String,
    pub active: u32,
    pub connections: u64,
    pub bytes_up: u64,
    pub bytes_down: u64,
}

#[derive(Clone, Debug, uniffi::Record)]
pub struct UiStats {
    pub bytes_up: u64,
    pub bytes_down: u64,
    pub queries: u64,
    pub lost: u64,
    pub in_flight: u32,
    pub srtt_ms: u32,
    pub streams: u32,
    pub forwards: Vec<UiForwardStats>,
}

#[derive(Clone, Debug, uniffi::Enum)]
pub enum UiEvent {
    Log { verbose: bool, message: String },
    Probed { encoding: String, size: u16 },
    SessionConnecting,
    SessionOpened { session_id: u32, anonymous: bool, lifetime_seconds: Option<u16>, allowed_ports: Vec<u16> },
    SessionClosed { reason: String, error: bool },
    ServerMessage { text: String },
    Listening { label: String, bind: String, local_port: u16, target: String },
    ForwardFailed { label: String, bind: String, error: String },
    ForwardRemoved { bind: String, local_port: u16 },
    StreamOpened { stream: u16, target: String },
    StreamRefused { stream: u16, target: String, reason: String },
    StreamClosed { stream: u16 },
    Stats { stats: UiStats },
    Quota { used_bytes: u64, quota_bytes: u64 },
    Closed { error: Option<String> },
}

/// Receives the events of the tunnel service (called from a background thread, in order).
#[uniffi::export(with_foreign)]
pub trait EventSink: Send + Sync {
    fn on_event(&self, event: UiEvent);
}

#[derive(Clone, Debug, uniffi::Record)]
pub struct RttReport {
    pub resolver: String,
    pub sent: u32,
    pub answered: u32,
    pub average_ms: u32,
    pub error: Option<String>,
}

fn core_config(c: &AppConfig) -> Result<(Config, Credentials), String> {
    let mut cfg = Config::default();
    cfg.software = format!("vpnoverdns-swift/{} {}-{}", env!("CARGO_PKG_VERSION"), std::env::consts::OS, std::env::consts::ARCH);
    if let Some(r) = c.resolver.as_deref().filter(|r| !r.trim().is_empty()) {
        cfg.resolver = Some(r.trim().parse::<IpAddr>().map_err(|_| format!("invalid DNS resolver address: {r}"))?);
    }
    if c.encoding != "auto" {
        cfg.encoding = Some(Encoding::from_name(&c.encoding).ok_or_else(|| format!("unknown encoding {}", c.encoding))?);
    }
    cfg.parallel = c.parallel.clamp(1, 256) as usize;
    cfg.rate = c.rate.clamp(1, 100_000);
    cfg.log_level = if c.verbose { LogLevel::Verbose } else { LogLevel::Info };
    let creds = match c.token.as_deref().filter(|t| !t.trim().is_empty()) {
        Some(t) => Credentials::Token(Token::parse(t)?),
        None => Credentials::Anonymous,
    };
    Ok((cfg, creds))
}

fn core_forward(f: &ForwardSpec) -> Result<Forward, String> {
    let ip: IpAddr = f.bind_address.trim().parse().map_err(|_| format!("invalid local address: {}", f.bind_address))?;
    if f.host.trim().is_empty() || f.port == 0 {
        return Err("destination host and port needed".into());
    }
    Ok(Forward { bind: SocketAddr::new(ip, f.local_port), host: f.host.trim().to_string(), port: f.port, label: f.label.clone() })
}

fn ui_event(ev: Event) -> UiEvent {
    match ev {
        Event::Log { level, message } => UiEvent::Log { verbose: level != LogLevel::Info, message },
        Event::Probed { encoding, size } => UiEvent::Probed { encoding: encoding.name().to_string(), size },
        Event::SessionConnecting => UiEvent::SessionConnecting,
        Event::SessionOpened { session_id, anonymous, lifetime_seconds, allowed_ports } => {
            UiEvent::SessionOpened { session_id, anonymous, lifetime_seconds, allowed_ports }
        }
        Event::SessionClosed { reason, error } => UiEvent::SessionClosed { reason, error },
        Event::ServerMessage(text) => UiEvent::ServerMessage { text },
        Event::Listening(f) => UiEvent::Listening { label: f.label.clone(), bind: f.bind.ip().to_string(), local_port: f.bind.port(), target: f.target() },
        Event::ForwardFailed { forward, error } => UiEvent::ForwardFailed { label: forward.label, bind: forward.bind.to_string(), error },
        Event::ForwardRemoved(a) => UiEvent::ForwardRemoved { bind: a.ip().to_string(), local_port: a.port() },
        Event::StreamOpened { stream, target } => UiEvent::StreamOpened { stream, target },
        Event::StreamRefused { stream, target, reason } => UiEvent::StreamRefused { stream, target, reason },
        Event::StreamClosed { stream } => UiEvent::StreamClosed { stream },
        Event::Stats(s) => UiEvent::Stats {
            stats: UiStats {
                bytes_up: s.bytes_up,
                bytes_down: s.bytes_down,
                queries: s.queries,
                lost: s.lost,
                in_flight: s.in_flight as u32,
                srtt_ms: s.srtt_ms,
                streams: s.streams as u32,
                forwards: s
                    .forwards
                    .into_iter()
                    .map(|f| UiForwardStats {
                        label: f.label,
                        bind: f.bind.ip().to_string(),
                        local_port: f.bind.port(),
                        target: f.target,
                        active: f.active as u32,
                        connections: f.connections,
                        bytes_up: f.bytes_up,
                        bytes_down: f.bytes_down,
                    })
                    .collect(),
            },
        },
        Event::Quota { used_bytes, quota_bytes } => UiEvent::Quota { used_bytes, quota_bytes },
        Event::Closed { error } => UiEvent::Closed { error },
    }
}

fn stop_blocking() {
    let t = tunnel().lock().unwrap().take();
    if let Some(t) = t {
        runtime().block_on(async move {
            t.stop();
            let _ = tokio::time::timeout(Duration::from_secs(3), t.join()).await;
        });
    }
}

/// Starts the tunnel service (stops the previous one): the forwards listen at once; events go to `sink`.
/// Forwards that can not be bound are reported by `ForwardFailed` events.
#[uniffi::export]
pub async fn start(config: AppConfig, forwards: Vec<ForwardSpec>, sink: Arc<dyn EventSink>) -> Result<(), VodError> {
    let (cfg, creds) = core_config(&config)?;
    let handle = runtime().spawn_blocking(move || {
        let mut fw = Vec::new();
        for f in &forwards {
            match core_forward(f) {
                Ok(x) => fw.push(x),
                Err(e) => sink.on_event(UiEvent::ForwardFailed { label: f.label.clone(), bind: format!("{}:{}", f.bind_address, f.local_port), error: e }),
            }
        }
        stop_blocking();
        let (tx, mut rx) = mpsc::unbounded_channel();
        let opts = ServiceOptions {
            eager: false,
            idle_timeout: Some(Duration::from_secs(config.idle_seconds.max(10) as u64)),
            stop_when_session_ends: false,
        };
        let t = runtime().block_on(Tunnel::start_service(cfg, creds, fw, opts, tx));
        runtime().spawn(async move {
            while let Some(ev) = rx.recv().await {
                sink.on_event(ui_event(ev));
            }
        });
        *tunnel().lock().unwrap() = Some(t);
    });
    handle.await.map_err(|e| VodError::from(e.to_string()))
}

/// Stops the tunnel service: session (with a BYE to the server) and local ports.
#[uniffi::export]
pub async fn stop() {
    let _ = runtime().spawn_blocking(stop_blocking).await;
}

/// Opens a session now (instead of waiting for the first local connection).
#[uniffi::export]
pub fn connect() {
    if let Some(t) = tunnel().lock().unwrap().as_ref() {
        t.connect();
    }
}

/// Closes the current session; the local ports keep listening.
#[uniffi::export]
pub fn disconnect() {
    if let Some(t) = tunnel().lock().unwrap().as_ref() {
        t.disconnect();
    }
}

#[uniffi::export]
pub fn add_forward(forward: ForwardSpec) -> Result<(), VodError> {
    let f = core_forward(&forward)?;
    match tunnel().lock().unwrap().as_ref() {
        Some(t) => {
            t.add_forward(f);
            Ok(())
        }
        None => Err("the tunnel service is not running".into()),
    }
}

#[uniffi::export]
pub fn remove_forward(bind_address: String, local_port: u16) -> Result<(), VodError> {
    let ip: IpAddr = bind_address.parse().map_err(|_| format!("invalid local address: {bind_address}"))?;
    if let Some(t) = tunnel().lock().unwrap().as_ref() {
        t.remove_forward(SocketAddr::new(ip, local_port));
    }
    Ok(())
}

/// New settings, used from the next session on.
#[uniffi::export]
pub fn update(config: AppConfig) -> Result<(), VodError> {
    let (cfg, creds) = core_config(&config)?;
    if let Some(t) = tunnel().lock().unwrap().as_ref() {
        t.update(cfg, creds);
    }
    Ok(())
}

/// Checks the syntax of an API token.
#[uniffi::export]
pub fn check_token(token: String) -> Result<(), VodError> {
    Token::parse(&token).map(|_| ()).map_err(VodError::from)
}

/// The system DNS resolver, if it can be found.
#[uniffi::export]
pub fn system_resolver() -> Option<String> {
    vpnoverdns_core::system_resolver().ok().map(|a| a.to_string())
}

/// Round-trip time through a resolver (`None`: the system one), with `count` probe queries (no session);
/// an answer that takes more than `timeout_ms` is counted as lost.
#[uniffi::export(default(timeout_ms = 2000))]
pub async fn measure_resolver(resolver: Option<String>, count: u32, timeout_ms: u32) -> RttReport {
    let label = resolver.clone().unwrap_or_else(|| system_resolver().unwrap_or_else(|| "system".into()));
    let mut cfg = Config::default();
    cfg.parallel = 8;
    cfg.max_timeout = Duration::from_millis(timeout_ms as u64);
    if let Some(r) = resolver.as_deref() {
        match r.parse::<IpAddr>() {
            Ok(ip) => cfg.resolver = Some(ip),
            Err(_) => return RttReport { resolver: label, sent: 0, answered: 0, average_ms: 0, error: Some("invalid address".into()) },
        }
    }
    let r = runtime().spawn(async move { vpnoverdns_core::rtt_check(&cfg, count.clamp(1, 200)).await.map_err(|e| e.to_string()) }).await;
    match r {
        Ok(Ok(r)) => RttReport { resolver: label, sent: r.sent, answered: r.answered, average_ms: r.average.as_millis() as u32, error: None },
        Ok(Err(e)) => RttReport { resolver: label, sent: 0, answered: 0, average_ms: 0, error: Some(e) },
        Err(e) => RttReport { resolver: label, sent: 0, answered: 0, average_ms: 0, error: Some(e.to_string()) },
    }
}
