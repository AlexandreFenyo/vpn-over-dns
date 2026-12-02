//! VPN-over-DNS command line client (protocol v3). Same parameters as the Perl client vpnoverdns3.pl, and the
//! same configuration file (~/.vpnoverdns3), so both clients share the saved token.

use std::io::Write as _;
use std::net::IpAddr;
use std::path::PathBuf;
use std::process::ExitCode;
use std::time::Duration;

use clap::{ArgAction, Parser};
use tokio::sync::mpsc;
use vpnoverdns_core::{Config, Credentials, Encoding, Event, Forward, LogLevel, Token, Tunnel};

const ABOUT: &str = "VPN-over-DNS client (protocol v3): forwards TCP ports through DNS queries - https://www.vpnoverdns.com";
const USAGE: &str = "\
vpnoverdns [-dv]                    -u TOKEN
       vpnoverdns [-dv]                    -A
       vpnoverdns [-dvsgA] [NUMERIC_OPTS] -L [bind_address:]port:host:hostport [...]
       vpnoverdns [-dvsA]  [NUMERIC_OPTS] -S host [-o ssh_options] [-C command] [-p port]
       vpnoverdns [-dv]    [NUMERIC_OPTS] -r NUM";

#[derive(Parser, Debug)]
#[command(name = "vpnoverdns", version, about = ABOUT, override_usage = USAGE)]
struct Cli {
    /// Debug protocol (every query)
    #[arg(short = 'd', long)]
    debug: bool,
    /// Verbose output
    #[arg(short = 'v', long)]
    verbose: bool,
    /// At most 4 parallel requests (lower throughput, less noise)
    #[arg(short = 's', long)]
    silent: bool,
    /// Saves the API token given by https://www.vpnoverdns.com (call it once at first use)
    #[arg(short = 'u', long = "uuid", visible_alias = "token")]
    save_token: bool,
    /// Anonymous mode: ssh (port 22) only, each connection closed by the server after 2 minutes; alone, saves this mode
    /// as default; with -L or -S, for this run only
    #[arg(short = 'A', long)]
    anonymous: bool,
    /// Forwards local ports to host:hostport on the remote side, same meaning as ssh -L
    #[arg(short = 'L', long = "local", action = ArgAction::Count)]
    local: u8,
    /// Allows remote hosts to connect to local forwarded ports (same meaning as ssh -g)
    #[arg(short = 'g', long)]
    global: bool,
    /// Connects to the ssh server of a remote host through the tunnel
    #[arg(short = 'S', long)]
    ssh: bool,
    /// ssh command options, ex.: -S myhost -o "-l root"
    #[arg(short = 'o', long = "options", allow_hyphen_values = true, value_name = "SSH_OPTIONS")]
    ssh_options: Option<String>,
    /// Optional ssh remote command, ex.: -S myhost -C date
    #[arg(short = 'C', long = "command", allow_hyphen_values = true, value_name = "COMMAND")]
    ssh_command: Option<String>,
    /// Local port used by -S (default 8081)
    #[arg(short = 'p', long = "port", allow_negative_numbers = true)]
    port: Option<i64>,
    /// Checks the round-trip time with NUM requests
    #[arg(short = 'r', long = "rtt", value_name = "NUM", allow_negative_numbers = true)]
    rtt: Option<i64>,
    /// DNS resolver to use (default: the system one)
    #[arg(short = 'N', long = "resolver", value_name = "IP")]
    resolver: Option<String>,
    /// Answer encoding: auto (default), txt-raw, txt-b64, aaaa, a
    #[arg(short = 'e', long = "encoding", value_name = "ENC")]
    encoding: Option<String>,
    /// Maximum DNS message size, 512 to 4096 (default: probed)
    #[arg(short = 'z', long = "size", allow_negative_numbers = true)]
    size: Option<i64>,
    /// Maximum number of parallel requests (default 16)
    #[arg(short = 'P', long = "parallel", allow_negative_numbers = true)]
    parallel: Option<i64>,
    /// Maximum byte count sent in one request (default 128)
    #[arg(short = 'm', long = "maxwrite", allow_negative_numbers = true)]
    maxwrite: Option<i64>,
    /// Seconds before a request is considered lost, at most (default 3)
    #[arg(short = 'a', long = "maxdelay", allow_negative_numbers = true)]
    maxdelay: Option<i64>,
    /// Maximum number of requests per second (default 400)
    #[arg(short = 'q', long = "rate", allow_negative_numbers = true)]
    rate: Option<i64>,
    #[arg(value_name = "ARGS")]
    args: Vec<String>,
}

fn usage_error(msg: impl AsRef<str>) -> ! {
    eprintln!("vpnoverdns: {}\n(see 'vpnoverdns -h')", msg.as_ref());
    std::process::exit(2);
}

fn conf_file() -> PathBuf {
    let home = std::env::var_os("HOME").or_else(|| std::env::var_os("USERPROFILE")).unwrap_or_else(|| ".".into());
    PathBuf::from(home).join(".vpnoverdns3")
}

fn save(content: &str) -> std::io::Result<()> {
    let path = conf_file();
    std::fs::write(&path, format!("{content}\n"))?;
    #[cfg(unix)]
    {
        use std::os::unix::fs::PermissionsExt;
        std::fs::set_permissions(&path, std::fs::Permissions::from_mode(0o600))?;
    }
    Ok(())
}

fn saved_credentials() -> Result<Credentials, String> {
    let path = conf_file();
    let s = std::fs::read_to_string(&path).map_err(|e| {
        format!(
            "can not open file {}: {e}\nPlease, first launch vpnoverdns with '-u TOKEN' (API token from https://www.vpnoverdns.com) \
             or with '-A' (anonymous mode: ssh only, limited duration).",
            path.display()
        )
    })?;
    let s = s.trim();
    if s == "anonymous" {
        return Ok(Credentials::Anonymous);
    }
    Token::parse(s).map(Credentials::Token).map_err(|e| format!("{}: {e}", path.display()))
}

/// Same checks as the Perl client, all before any network access.
struct Plan {
    config: Config,
    mode: Mode,
}

enum Mode {
    SaveToken(Token),
    SaveAnonymous,
    Rtt(u32),
    Local { anonymous: bool, forwards: Vec<Forward> },
    Ssh { anonymous: bool, host: String, port: u16, options: Vec<String>, command: Vec<String> },
}

fn plan(c: &Cli) -> Plan {
    let local = c.local > 0;
    let tunnel = local || c.ssh;
    let modes = c.save_token as u8 + local as u8 + c.ssh as u8 + c.rtt.is_some() as u8 + (c.anonymous && !tunnel) as u8;
    let which = "-u, -A, -L, -S and -r (-A may be combined with -L or -S)";
    if modes == 0 {
        usage_error(format!("need one parameter among {which}"));
    }
    if modes > 1 {
        usage_error(format!("need only one parameter among {which}"));
    }
    if c.global && !local {
        usage_error("-g only applies to -L");
    }
    if (c.ssh_options.is_some() || c.ssh_command.is_some()) && !c.ssh {
        usage_error("-o and -C only apply to -S");
    }
    if c.port.is_some() && !c.ssh {
        usage_error("-p only applies to -S");
    }
    let net_opts = c.silent
        || c.resolver.is_some()
        || c.encoding.is_some()
        || c.size.is_some()
        || c.parallel.is_some()
        || c.maxwrite.is_some()
        || c.maxdelay.is_some()
        || c.rate.is_some();
    if (c.save_token || (c.anonymous && !tunnel)) && net_opts {
        usage_error("-s, -N, -e, -z, -P, -m, -a and -q do not apply to -u or -A alone (nothing is sent)");
    }
    if c.rtt.is_some() && (c.encoding.is_some() || c.size.is_some() || c.maxwrite.is_some()) {
        usage_error("-e, -z and -m do not apply to -r");
    }

    let range = |v: Option<i64>, lo: i64, hi: i64, msg: &str| -> Option<i64> {
        v.map(|x| if x < lo || x > hi { usage_error(msg) } else { x })
    };
    let rtt = range(c.rtt, 1, 10000, "-r needs a number of requests between 1 and 10000");
    let port = range(c.port, 1, 65535, "-p needs a port between 1 and 65535").unwrap_or(8081) as u16;
    let mut config = Config::default();
    if let Some(e) = &c.encoding {
        if e != "auto" {
            config.encoding =
                Some(Encoding::from_name(e).unwrap_or_else(|| usage_error(format!("unknown encoding '{e}' (auto, txt-raw, txt-b64, aaaa or a)"))));
        }
    }
    config.size = range(c.size, 512, 4096, "-z needs a size between 512 and 4096").map(|v| v as u16);
    config.parallel = range(c.parallel, 1, 256, "-P needs a value between 1 and 256").unwrap_or(16) as usize;
    if c.silent {
        config.parallel = config.parallel.min(4);
    }
    config.max_write = range(c.maxwrite, 1, 4096, "-m needs a positive value").unwrap_or(0) as usize;
    config.max_timeout = Duration::from_secs(range(c.maxdelay, 1, 60, "-a needs a value between 1 and 60 seconds").unwrap_or(3) as u64);
    config.rate = range(c.rate, 1, 100_000, "-q needs a value between 1 and 100000").unwrap_or(400) as u32;
    if let Some(r) = &c.resolver {
        config.resolver = Some(r.parse::<IpAddr>().unwrap_or_else(|_| usage_error("-N needs the IP address of a DNS resolver")));
    }
    config.log_level = if c.debug {
        LogLevel::Debug
    } else if c.verbose {
        LogLevel::Verbose
    } else {
        LogLevel::Info
    };

    let args = &c.args;
    let mode = if c.save_token {
        if args.len() != 1 {
            usage_error("-u needs exactly one argument: the API token");
        }
        Mode::SaveToken(Token::parse(&args[0]).unwrap_or_else(|_| {
            usage_error(format!("invalid token '{}' (expected: vod3_xxxxxxxx_ followed by 52 characters, from https://www.vpnoverdns.com)", args[0]))
        }))
    } else if let Some(n) = rtt {
        if !args.is_empty() {
            usage_error("-r takes no argument besides its number");
        }
        Mode::Rtt(n as u32)
    } else if c.ssh {
        if args.len() != 1 {
            usage_error("-S needs exactly one argument: the ssh server");
        }
        let host = &args[0];
        let ok = host.bytes().all(|b| b.is_ascii_alphanumeric() || b".-_:[]".contains(&b)) && !host.is_empty();
        if !ok {
            usage_error(format!("invalid host name '{host}'"));
        }
        let split = |s: &Option<String>, what: &str| match s {
            None => Vec::new(),
            Some(s) => shell_words::split(s).unwrap_or_else(|e| usage_error(format!("invalid {what}: {e}"))),
        };
        Mode::Ssh {
            anonymous: c.anonymous,
            host: host.trim_start_matches('[').trim_end_matches(']').to_string(),
            port,
            options: split(&c.ssh_options, "-o"),
            command: split(&c.ssh_command, "-C"),
        }
    } else if local {
        if args.is_empty() {
            usage_error("-L needs at least one [bind_address:]port:host:hostport");
        }
        let mut forwards: Vec<Forward> = Vec::new();
        for spec in args {
            let f = Forward::parse(spec, c.global).unwrap_or_else(|e| usage_error(e));
            if forwards.iter().any(|g| g.bind.port() == f.bind.port()) {
                usage_error(format!("local port {} given twice", f.bind.port()));
            }
            if c.anonymous && f.port != 22 {
                usage_error(format!("the anonymous mode only allows port 22 ('{spec}')"));
            }
            forwards.push(f);
        }
        Mode::Local { anonymous: c.anonymous, forwards }
    } else {
        if !args.is_empty() {
            usage_error("-A alone takes no argument");
        }
        Mode::SaveAnonymous
    };
    Plan { config, mode }
}

fn print_event(ev: &Event) {
    match ev {
        Event::Log { message, .. } => eprintln!("vpnoverdns: {message}"),
        Event::Probed { encoding, size } => eprintln!("vpnoverdns: encoding {}, messages up to {size} bytes", encoding.name()),
        Event::SessionOpened { session_id, anonymous: true, lifetime_seconds, .. } => println!(
            "anonymous session {session_id}: ssh (port 22) only, each connection closed by the server {} seconds after it opens",
            lifetime_seconds.unwrap_or(120)
        ),
        Event::SessionOpened { session_id, allowed_ports, .. } => {
            let ports: Vec<String> = allowed_ports.iter().map(|p| p.to_string()).collect();
            println!("session {session_id} opened, allowed destination ports: {}", ports.join(" "));
        }
        Event::ServerMessage(m) => println!("message from server: {m}"),
        Event::Listening(f) => eprintln!("vpnoverdns: listening on {}, forwarded to {}", f.bind, f.target()),
        Event::ForwardFailed { forward, error } => eprintln!("vpnoverdns: {forward}: {error}"),
        Event::StreamRefused { target, reason, .. } => eprintln!("vpnoverdns: connection to {target} refused by the server: {reason}"),
        Event::StreamOpened { stream, target } => eprintln!("vpnoverdns: stream {stream} connected to {target}"),
        Event::Quota { used_bytes, quota_bytes } => eprintln!(
            "vpnoverdns: monthly traffic: {:.1} MB of {:.1} MB",
            *used_bytes as f64 / 1e6,
            *quota_bytes as f64 / 1e6
        ),
        Event::StreamClosed { .. } | Event::Stats(_) | Event::SessionConnecting | Event::ForwardRemoved(_) => {}
        Event::SessionClosed { reason, .. } => eprintln!("vpnoverdns: session closed: {reason}"),
        Event::Closed { error: Some(e) } => eprintln!("vpnoverdns: {e}"),
        Event::Closed { error: None } => {}
    }
}

fn main() -> ExitCode {
    let cli = Cli::parse();
    let Plan { config, mode } = plan(&cli);
    let verbose = config.log_level >= LogLevel::Verbose;
    match mode {
        Mode::SaveToken(t) => {
            let raw = cli.args[0].trim();
            if let Err(e) = save(raw) {
                eprintln!("vpnoverdns: can not write {}: {e}", conf_file().display());
                return ExitCode::FAILURE;
            }
            let _ = t;
            println!("token saved in {}", conf_file().display());
            ExitCode::SUCCESS
        }
        Mode::SaveAnonymous => {
            if let Err(e) = save("anonymous") {
                eprintln!("vpnoverdns: can not write {}: {e}", conf_file().display());
                return ExitCode::FAILURE;
            }
            println!("anonymous mode saved in {}: ssh (port 22) only, each connection limited to 2 minutes", conf_file().display());
            ExitCode::SUCCESS
        }
        Mode::Rtt(n) => {
            let rt = tokio::runtime::Runtime::new().expect("tokio runtime");
            match rt.block_on(vpnoverdns_core::rtt_check(&config, n)) {
                Ok(r) => {
                    let failed = r.sent - r.answered;
                    println!("failed requests: {failed} / {} ({}%)", r.sent, 100 * failed / r.sent.max(1));
                    println!("average rtt for non failed requests: {:.3} s", r.average.as_secs_f64());
                    ExitCode::SUCCESS
                }
                Err(e) => {
                    eprintln!("vpnoverdns: {e}");
                    ExitCode::FAILURE
                }
            }
        }
        Mode::Local { anonymous, forwards } => {
            let creds = if anonymous { Ok(Credentials::Anonymous) } else { saved_credentials() };
            let creds = creds.unwrap_or_else(|e| {
                eprintln!("vpnoverdns: {e}");
                std::process::exit(1)
            });
            if matches!(creds, Credentials::Anonymous) {
                if let Some(f) = forwards.iter().find(|f| f.port != 22) {
                    usage_error(format!("anonymous mode: only port 22 is allowed ('{}')", f.target()));
                }
            }
            let rt = tokio::runtime::Runtime::new().expect("tokio runtime");
            rt.block_on(run_tunnel(config, creds, forwards, None, verbose))
        }
        Mode::Ssh { anonymous, host, port, options, command } => {
            let creds = if anonymous { Ok(Credentials::Anonymous) } else { saved_credentials() };
            let creds = creds.unwrap_or_else(|e| {
                eprintln!("vpnoverdns: {e}");
                std::process::exit(1)
            });
            let f = Forward { bind: (std::net::Ipv4Addr::LOCALHOST, port).into(), host: host.clone(), port: 22, label: String::new() };
            let mut args = vec!["-p".to_string(), port.to_string(), "-o".into(), format!("HostKeyAlias={host}")];
            args.extend(options);
            args.push("127.0.0.1".into());
            args.extend(command);
            let rt = tokio::runtime::Runtime::new().expect("tokio runtime");
            rt.block_on(run_tunnel(config, creds, vec![f], Some(args), verbose))
        }
    }
}

/// Runs the tunnel until Ctrl-C, the end of the session, or the end of the ssh child (-S).
async fn run_tunnel(config: Config, creds: Credentials, forwards: Vec<Forward>, ssh: Option<Vec<String>>, verbose: bool) -> ExitCode {
    let (tx, mut rx) = mpsc::unbounded_channel();
    let tunnel = match Tunnel::start(config, creds, forwards, tx).await {
        Ok(t) => t,
        Err(e) => {
            eprintln!("vpnoverdns: {e}");
            return ExitCode::FAILURE;
        }
    };
    let mut child: Option<tokio::process::Child> = None;
    let mut ssh_args = ssh;
    let mut result = ExitCode::SUCCESS;
    loop {
        tokio::select! {
            ev = rx.recv() => {
                let Some(ev) = ev else { break };
                if verbose || !matches!(ev, Event::Listening(_) | Event::Probed { .. } | Event::StreamOpened { .. } | Event::Quota { .. }) {
                    print_event(&ev);
                }
                match ev {
                    Event::SessionOpened { .. } => {
                        if ssh_args.is_none() {
                            println!("tunnel ready");
                        }
                        if let Some(args) = ssh_args.take() {
                            match tokio::process::Command::new("ssh").args(&args).spawn() {
                                Ok(c) => child = Some(c),
                                Err(e) => { eprintln!("vpnoverdns: can not launch ssh: {e}"); tunnel.stop(); result = ExitCode::FAILURE; }
                            }
                        }
                    }
                    Event::Closed { error } => { if error.is_some() { result = ExitCode::FAILURE; } break; }
                    _ => {}
                }
                let _ = std::io::stdout().flush();
            }
            status = async { match child.as_mut() { Some(c) => c.wait().await.ok(), None => std::future::pending().await } } => {
                if let Some(s) = status { if !s.success() { result = ExitCode::from(s.code().unwrap_or(1).clamp(1, 255) as u8); } }
                child = None;
                tunnel.stop();
            }
            _ = tokio::signal::ctrl_c() => tunnel.stop(),
        }
    }
    tunnel.join().await;
    result
}
