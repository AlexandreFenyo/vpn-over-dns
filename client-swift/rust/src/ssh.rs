//! SSH client of the terminals (russh): connection straight to the host, through a local port of the DNS tunnel,
//! or through another SSH connection (ProxyJump); authentication by keys, password and keyboard-interactive;
//! shells with a pty, commands, and the port forwardings of the host (-L, -R).

use std::collections::HashMap;
use std::sync::atomic::{AtomicBool, Ordering};
use std::sync::{Arc, Mutex};
use std::time::Duration;

use russh::client::{self, ChannelOpenHandle, Handle, KeyboardInteractiveAuthResponse, Msg, Session};
use russh::keys::{decode_secret_key, HashAlg, PrivateKeyWithHashAlg, PublicKeyOrCertificate};
use russh::{Channel, ChannelMsg, Disconnect};
use tokio::net::{TcpListener, TcpStream};
use tokio::sync::mpsc;
use tokio::task::JoinHandle;

use crate::{runtime, VodError};

/// Questions of an SSH connection, answered by the application (dialogs).
#[uniffi::export(with_foreign)]
#[async_trait::async_trait]
pub trait SshDelegate: Send + Sync {
    /// Trust on first use: `algorithm` (`ssh-ed25519`…) and `fingerprint` (`SHA256:…`) of the server's key.
    async fn verify_host_key(&self, algorithm: String, fingerprint: String) -> bool;
    /// A password or a keyboard-interactive answer; `None`: cancelled.
    async fn ask_secret(&self, prompt: String) -> Option<String>;
}

/// Output of a shell, called from a background thread.
#[uniffi::export(with_foreign)]
pub trait ShellSink: Send + Sync {
    fn on_data(&self, data: Vec<u8>);
    /// The channel is closed: exit status or signal of the remote program, both `None` when the connection was
    /// lost (the program did not end).
    fn on_exit(&self, exit_status: Option<u32>, exit_signal: Option<String>);
}

#[derive(Clone, Debug, uniffi::Record)]
pub struct SshKey {
    /// File name, for the messages.
    pub label: String,
    /// Content of the private key file.
    pub pem: String,
    pub passphrase: Option<String>,
}

#[derive(Clone, Debug, uniffi::Record)]
pub struct SshAuth {
    pub user: String,
    /// Tried in order.
    pub keys: Vec<SshKey>,
    /// Saved password (keychain); without it, asked through the delegate when the keys are refused.
    pub password: Option<String>,
}

#[derive(Clone, uniffi::Enum)]
pub enum SshTransport {
    /// Routed network: straight to the host.
    Direct { host: String, port: u16 },
    /// A local port of the DNS tunnel (127.0.0.1).
    Local { port: u16 },
    /// Through another SSH connection (ProxyJump).
    Jump { via: Arc<SshClient>, host: String, port: u16 },
}

type RemoteMap = Arc<Mutex<HashMap<u32, (String, u16)>>>;

struct Handler {
    delegate: Arc<dyn SshDelegate>,
    remote: RemoteMap,
}

impl client::Handler for Handler {
    type Error = russh::Error;

    async fn check_server_key(&mut self, server_public_key: &PublicKeyOrCertificate) -> Result<bool, Self::Error> {
        let key = match server_public_key {
            PublicKeyOrCertificate::PublicKey { key, .. } => key.clone(),
            PublicKeyOrCertificate::Certificate(c) => russh::keys::PublicKey::from(c.public_key().clone()),
        };
        let algorithm = key.algorithm().as_str().to_string();
        let fingerprint = key.fingerprint(HashAlg::Sha256).to_string();
        Ok(self.delegate.verify_host_key(algorithm, fingerprint).await)
    }

    async fn server_channel_open_forwarded_tcpip(
        &mut self,
        channel: Channel<Msg>,
        _connected_address: &str,
        connected_port: u32,
        _originator_address: &str,
        _originator_port: u32,
        reply: ChannelOpenHandle,
        _session: &mut Session,
    ) -> Result<(), Self::Error> {
        let target = self.remote.lock().unwrap().get(&connected_port).cloned();
        let Some((host, port)) = target else {
            return Ok(()); // dropping the reply rejects the channel
        };
        reply.accept().await;
        tokio::spawn(async move {
            if let Ok(Ok(mut sock)) = tokio::time::timeout(Duration::from_secs(10), TcpStream::connect((host.as_str(), port))).await {
                let mut stream = channel.into_stream();
                let _ = tokio::io::copy_bidirectional(&mut sock, &mut stream).await;
            }
        });
        Ok(())
    }
}

fn err(e: impl std::fmt::Display) -> VodError {
    VodError::from(e.to_string())
}

/// An authenticated SSH connection.
#[derive(uniffi::Object)]
pub struct SshClient {
    handle: Handle<Handler>,
    remote: RemoteMap,
    tasks: Mutex<Vec<JoinHandle<()>>>,
    closed: AtomicBool,
}

/// Opens an SSH connection and authenticates (keys, then password / keyboard-interactive). `label` (user@host)
/// is used in the questions.
#[uniffi::export]
pub async fn ssh_connect(
    transport: SshTransport,
    auth: SshAuth,
    label: String,
    keepalive_seconds: u32,
    delegate: Arc<dyn SshDelegate>,
) -> Result<Arc<SshClient>, VodError> {
    runtime().spawn(connect_inner(transport, auth, label, keepalive_seconds, delegate)).await.map_err(err)?
}

async fn connect_inner(
    transport: SshTransport,
    auth: SshAuth,
    label: String,
    keepalive_seconds: u32,
    delegate: Arc<dyn SshDelegate>,
) -> Result<Arc<SshClient>, VodError> {
    let config = Arc::new(client::Config {
        keepalive_interval: (keepalive_seconds > 0).then(|| Duration::from_secs(keepalive_seconds as u64)),
        keepalive_max: 3,
        nodelay: true,
        ..Default::default()
    });
    let remote: RemoteMap = Arc::default();
    let handler = Handler { delegate: delegate.clone(), remote: remote.clone() };
    let mut handle = match transport {
        SshTransport::Direct { host, port } => {
            let sock = tokio::time::timeout(Duration::from_secs(20), TcpStream::connect((host.as_str(), port)))
                .await
                .map_err(|_| VodError::from(format!("{host}:{port} ne répond pas (20 s)")))?
                .map_err(err)?;
            let _ = sock.set_nodelay(true);
            client::connect_stream(config, sock, handler).await.map_err(err)?
        }
        SshTransport::Local { port } => {
            let sock = tokio::time::timeout(Duration::from_secs(60), TcpStream::connect(("127.0.0.1", port)))
                .await
                .map_err(|_| VodError::from("le port local du tunnel ne répond pas"))?
                .map_err(err)?;
            let _ = sock.set_nodelay(true);
            client::connect_stream(config, sock, handler).await.map_err(err)?
        }
        SshTransport::Jump { via, host, port } => {
            let ch = via.handle.channel_open_direct_tcpip(host, port as u32, "127.0.0.1", 0).await.map_err(err)?;
            client::connect_stream(config, ch.into_stream(), handler).await.map_err(err)?
        }
    };

    let mut problems = Vec::new();
    let mut ok = false;
    for k in &auth.keys {
        let key = match decode_secret_key(&k.pem, k.passphrase.as_deref().filter(|p| !p.is_empty())) {
            Ok(key) => key,
            Err(e) => {
                problems.push(format!("clé {} illisible : {e}", k.label));
                continue;
            }
        };
        let hash = handle.best_supported_rsa_hash().await.map_err(err)?.flatten();
        match handle.authenticate_publickey(auth.user.clone(), PrivateKeyWithHashAlg::new(Arc::new(key), hash)).await {
            Ok(r) if r.success() => {
                ok = true;
                break;
            }
            Ok(_) => problems.push(format!("clé {} refusée", k.label)),
            Err(e) => problems.push(format!("clé {} : {e}", k.label)),
        }
    }
    if !ok {
        // password: the saved one, or asked
        let mut password = auth.password.clone().filter(|p| !p.is_empty());
        if password.is_none() {
            password = delegate.ask_secret(format!("Mot de passe de {label}")).await;
        }
        if let Some(p) = password.clone() {
            match handle.authenticate_password(auth.user.clone(), p).await {
                Ok(r) if r.success() => ok = true,
                Ok(_) => problems.push("mot de passe refusé".into()),
                Err(e) => problems.push(format!("mot de passe : {e}")),
            }
            if !ok {
                ok = keyboard_interactive(&mut handle, &auth.user, password.clone(), &delegate, &label).await;
            }
        } else if problems.is_empty() {
            problems.push("aucune clé, et mot de passe non donné".into());
        }
    }
    if !ok {
        let _ = handle.disconnect(Disconnect::ByApplication, "", "en").await;
        return Err(VodError::from(format!("authentification refusée ({})", problems.join(", "))));
    }
    Ok(Arc::new(SshClient { handle, remote, tasks: Mutex::new(Vec::new()), closed: AtomicBool::new(false) }))
}

/// Keyboard-interactive (servers that refuse the "password" method): the password answers the password
/// prompts of the first round, the other prompts are asked.
async fn keyboard_interactive(
    handle: &mut Handle<Handler>,
    user: &str,
    password: Option<String>,
    delegate: &Arc<dyn SshDelegate>,
    label: &str,
) -> bool {
    let Ok(mut r) = handle.authenticate_keyboard_interactive_start(user.to_string(), None).await else {
        return false;
    };
    let mut first = true;
    for _ in 0..6 {
        match r {
            KeyboardInteractiveAuthResponse::Success => return true,
            KeyboardInteractiveAuthResponse::Failure { .. } => return false,
            KeyboardInteractiveAuthResponse::InfoRequest { prompts, .. } => {
                let mut answers = Vec::new();
                for p in &prompts {
                    let a = match (&password, first && p.prompt.to_lowercase().contains("pass")) {
                        (Some(pw), true) => Some(pw.clone()),
                        _ => delegate.ask_secret(format!("{label} : {}", p.prompt.trim())).await,
                    };
                    let Some(a) = a else { return false };
                    answers.push(a);
                }
                first = false;
                match handle.authenticate_keyboard_interactive_respond(answers).await {
                    Ok(next) => r = next,
                    Err(_) => return false,
                }
            }
        }
    }
    false
}

enum ShellCmd {
    Data(Vec<u8>),
    Resize(u32, u32),
    Close,
}

/// A shell (or command) with a pty.
#[derive(uniffi::Object)]
pub struct SshShell {
    tx: mpsc::UnboundedSender<ShellCmd>,
}

#[uniffi::export]
impl SshShell {
    pub fn write(&self, data: Vec<u8>) {
        let _ = self.tx.send(ShellCmd::Data(data));
    }

    pub fn resize(&self, cols: u32, rows: u32) {
        let _ = self.tx.send(ShellCmd::Resize(cols, rows));
    }

    pub fn close(&self) {
        let _ = self.tx.send(ShellCmd::Close);
    }
}

#[uniffi::export]
impl SshClient {
    /// A shell with a pty of `cols` x `rows`, or `command` run with a pty instead of the shell.
    pub async fn open_shell(
        self: Arc<Self>,
        cols: u32,
        rows: u32,
        command: Option<String>,
        sink: Arc<dyn ShellSink>,
    ) -> Result<Arc<SshShell>, VodError> {
        runtime()
            .spawn(async move {
                let ch = self.handle.channel_open_session().await.map_err(err)?;
                ch.request_pty(false, "xterm-256color", cols, rows, 0, 0, &[]).await.map_err(err)?;
                match command {
                    Some(c) => ch.exec(false, c).await.map_err(err)?,
                    None => ch.request_shell(false).await.map_err(err)?,
                }
                let (mut read, write) = ch.split();
                let (tx, mut rx) = mpsc::unbounded_channel::<ShellCmd>();
                tokio::spawn(async move {
                    let (mut status, mut signal) = (None, None);
                    while let Some(msg) = read.wait().await {
                        match msg {
                            ChannelMsg::Data { data } => sink.on_data(data.to_vec()),
                            ChannelMsg::ExtendedData { data, .. } => sink.on_data(data.to_vec()),
                            ChannelMsg::ExitStatus { exit_status } => status = Some(exit_status),
                            ChannelMsg::ExitSignal { signal_name, .. } => signal = Some(format!("{signal_name:?}")),
                            ChannelMsg::Close => break,
                            _ => {}
                        }
                    }
                    sink.on_exit(status, signal);
                });
                tokio::spawn(async move {
                    while let Some(cmd) = rx.recv().await {
                        let r = match cmd {
                            ShellCmd::Data(d) => write.data_bytes(d).await,
                            ShellCmd::Resize(c, r) => write.window_change(c, r, 0, 0).await,
                            ShellCmd::Close => {
                                let _ = write.close().await;
                                break;
                            }
                        };
                        if r.is_err() {
                            break;
                        }
                    }
                });
                Ok(Arc::new(SshShell { tx }))
            })
            .await
            .map_err(err)?
    }

    /// Runs `command` (no pty) and returns its standard output, within `timeout_seconds`.
    pub async fn run(self: Arc<Self>, command: String, timeout_seconds: u32) -> Result<String, VodError> {
        runtime()
            .spawn(async move {
                let work = async {
                    let mut ch = self.handle.channel_open_session().await.map_err(err)?;
                    ch.exec(true, command).await.map_err(err)?;
                    let mut out = Vec::new();
                    while let Some(msg) = ch.wait().await {
                        match msg {
                            ChannelMsg::Data { data } => out.extend_from_slice(&data),
                            ChannelMsg::Close => break,
                            _ => {}
                        }
                    }
                    Ok::<_, VodError>(String::from_utf8_lossy(&out).into_owned())
                };
                tokio::time::timeout(Duration::from_secs(timeout_seconds.max(1) as u64), work)
                    .await
                    .map_err(|_| VodError::from("délai dépassé"))?
            })
            .await
            .map_err(err)?
    }

    /// Local forwarding (-L): 127.0.0.1:`listen_port` of this device to `target_host:target_port` seen from the
    /// server, as long as the connection lives.
    pub async fn forward_local(self: Arc<Self>, listen_port: u16, target_host: String, target_port: u16) -> Result<(), VodError> {
        let me = self.clone();
        runtime()
            .spawn(async move {
                let listener = TcpListener::bind(("127.0.0.1", listen_port)).await.map_err(err)?;
                let task = tokio::spawn(async move {
                    while let Ok((mut sock, peer)) = listener.accept().await {
                        let me = me.clone();
                        let (host, port) = (target_host.clone(), target_port);
                        tokio::spawn(async move {
                            let _ = sock.set_nodelay(true);
                            if let Ok(ch) = me.handle.channel_open_direct_tcpip(host, port as u32, "127.0.0.1", peer.port() as u32).await {
                                let mut stream = ch.into_stream();
                                let _ = tokio::io::copy_bidirectional(&mut sock, &mut stream).await;
                            }
                        });
                    }
                });
                self.tasks.lock().unwrap().push(task);
                Ok(())
            })
            .await
            .map_err(err)?
    }

    /// Remote forwarding (-R): port `listen_port` of the server to `target_host:target_port` seen from this
    /// device. `false`: refused by the server.
    pub async fn forward_remote(self: Arc<Self>, listen_port: u16, target_host: String, target_port: u16) -> Result<bool, VodError> {
        runtime()
            .spawn(async move {
                self.remote.lock().unwrap().insert(listen_port as u32, (target_host, target_port));
                match self.handle.tcpip_forward("localhost", listen_port as u32).await {
                    Ok(_) => Ok(true),
                    Err(russh::Error::RequestDenied) => {
                        self.remote.lock().unwrap().remove(&(listen_port as u32));
                        Ok(false)
                    }
                    Err(e) => Err(err(e)),
                }
            })
            .await
            .map_err(err)?
    }

    pub fn is_closed(&self) -> bool {
        self.closed.load(Ordering::Relaxed) || self.handle.is_closed()
    }

    /// Closes the connection (and its forwardings).
    pub fn close(self: Arc<Self>) {
        if self.closed.swap(true, Ordering::Relaxed) {
            return;
        }
        for t in self.tasks.lock().unwrap().drain(..) {
            t.abort();
        }
        runtime().spawn(async move {
            let _ = self.handle.disconnect(Disconnect::ByApplication, "", "en").await;
        });
    }
}
