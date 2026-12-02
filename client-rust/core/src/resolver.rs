//! System DNS resolver discovery.

use std::io;
use std::net::IpAddr;

use std::sync::Mutex;
use std::time::{Duration, Instant};

/// The last answer, kept a little while: the GUI asks often, and on Windows each lookup runs a program.
static CACHE: Mutex<Option<(Instant, IpAddr)>> = Mutex::new(None);
const CACHE_FOR: Duration = Duration::from_secs(30);

/// The first usable resolver of the system: `/etc/resolv.conf` on Unix (macOS included), `nslookup` elsewhere.
pub fn system_resolver() -> io::Result<IpAddr> {
    if let Some((at, ip)) = *CACHE.lock().unwrap() {
        if at.elapsed() < CACHE_FOR {
            return Ok(ip);
        }
    }
    let ip = lookup()?;
    *CACHE.lock().unwrap() = Some((Instant::now(), ip));
    Ok(ip)
}

fn lookup() -> io::Result<IpAddr> {
    if let Ok(conf) = std::fs::read_to_string("/etc/resolv.conf") {
        if let Some(ip) = parse_resolv_conf(&conf) {
            return Ok(ip);
        }
    }
    // Windows (and Unix systems without resolv.conf): ask nslookup which server it uses
    let mut cmd = std::process::Command::new("nslookup");
    cmd.arg("localhost");
    #[cfg(windows)]
    {
        // a GUI application would otherwise open a console window at each call
        use std::os::windows::process::CommandExt;
        const CREATE_NO_WINDOW: u32 = 0x0800_0000;
        cmd.creation_flags(CREATE_NO_WINDOW);
    }
    if let Ok(out) = cmd.output() {
        if let Some(ip) = parse_nslookup(&String::from_utf8_lossy(&out.stdout)) {
            return Ok(ip);
        }
    }
    Err(io::Error::new(io::ErrorKind::NotFound, "can not find the system DNS resolver: give one explicitly"))
}

fn parse_resolv_conf(conf: &str) -> Option<IpAddr> {
    conf.lines()
        .filter_map(|l| l.trim().strip_prefix("nameserver"))
        .filter_map(|v| v.trim().parse::<IpAddr>().ok()) // link-local addresses with a %scope are skipped
        .next()
}

fn parse_nslookup(out: &str) -> Option<IpAddr> {
    // "Server:  box.home\nAddress:  192.168.1.254\n\nName: ..." (localized labels: take the first address line)
    out.lines()
        .filter_map(|l| l.split_once(':').map(|(_, v)| v.trim()))
        .filter_map(|v| v.split_whitespace().next().and_then(|a| a.parse::<IpAddr>().ok()))
        .next()
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn resolv_conf() {
        let c = "# comment\nsearch home\nnameserver fe80::1%en0\nnameserver 192.168.1.254\n";
        assert_eq!(parse_resolv_conf(c), Some("192.168.1.254".parse().unwrap()));
        let n = "Serveur :   box.home\nAddress:  2a01:e0a::1\n\nNom :    localhost\n";
        assert_eq!(parse_nslookup(n), Some("2a01:e0a::1".parse().unwrap()));
    }
}
