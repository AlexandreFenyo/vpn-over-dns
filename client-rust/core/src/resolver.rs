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
    // iOS: no resolv.conf for applications, no programs to run: ask libresolv
    #[cfg(target_os = "ios")]
    if let Some(ip) = libresolv::first_server() {
        return Ok(ip);
    }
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

/// The DNS servers of the system as libresolv sees them (`res_ninit`, `res_getservers`).
#[cfg(target_os = "ios")]
mod libresolv {
    use std::net::{IpAddr, Ipv4Addr, Ipv6Addr};

    /// `struct __res_9_state` (552 bytes on 64-bit systems), opaque here.
    #[repr(C, align(8))]
    struct ResState([u8; 2048]);

    /// `union res_9_sockaddr_union` (128 bytes): a sockaddr_in or sockaddr_in6.
    #[repr(C, align(8))]
    #[derive(Clone, Copy)]
    struct SockUnion([u8; 128]);

    #[link(name = "resolv")]
    extern "C" {
        fn res_9_ninit(state: *mut ResState) -> i32;
        fn res_9_getservers(state: *mut ResState, set: *mut SockUnion, cnt: i32) -> i32;
        fn res_9_ndestroy(state: *mut ResState);
    }

    const AF_INET: u8 = 2;
    const AF_INET6: u8 = 30;

    pub fn first_server() -> Option<IpAddr> {
        let mut state = Box::new(ResState([0; 2048]));
        let mut set = [SockUnion([0; 128]); 8];
        // SAFETY: the buffers are larger than the C structures; res_ndestroy frees what res_ninit allocated
        let n = unsafe {
            if res_9_ninit(&mut *state) != 0 {
                return None;
            }
            let n = res_9_getservers(&mut *state, set.as_mut_ptr(), set.len() as i32);
            res_9_ndestroy(&mut *state);
            n
        };
        set.iter().take(n.max(0) as usize).find_map(|s| {
            let b = &s.0;
            match b[1] {
                AF_INET => Some(IpAddr::V4(Ipv4Addr::new(b[4], b[5], b[6], b[7]))),
                AF_INET6 => {
                    let a: [u8; 16] = b[8..24].try_into().ok()?;
                    let ip = Ipv6Addr::from(a);
                    // link-local addresses need a scope: skipped, as in resolv.conf
                    ((ip.segments()[0] & 0xffc0) != 0xfe80).then_some(IpAddr::V6(ip))
                }
                _ => None,
            }
        })
    }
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
