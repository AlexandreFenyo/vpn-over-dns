# VPN-over-DNS

TCP connections (SSH) tunneled inside DNS queries: reach your servers from networks where only DNS gets through.
https://www.vpnoverdns.com/

This is the 2026 rebuild of the 2012-2016 service. The original code (Tomcat/Spring server, Perl, Android, Flex
and AIR clients) is kept, unchanged, in [`legacy/`](legacy/).

## Contents

- `server/` - standalone Java 21 DNS server (protocols v0-v2 of the original clients, and the new protocol v3), with
  PostgreSQL (`db/`); deployed with `docker-compose.yml` (plus `web/` Apache for the web site, `mail/` outgoing mail,
  `host/` cron jobs, `manage.sh` account administration).
- `docs/protocol-v3.md` - protocol v3: reliable transport and stream multiplexing over DNS, token authentication.
- `client-perl/` - Perl clients: `vpnoverdns3.pl` (protocol v3, core Perl 5.10+ only, also downloadable through the
  DNS: `dig bootstrap.vpnoverdns.com txt +short`) and `vpnoverdns.pl` (v2, legacy protocol).
- `client-rust/` - Rust client: `core` library (probe, session, transport, multiplexing) and `cli` (command line
  client `vpnoverdns`).
- `client-flutter/` - desktop application (macOS, Windows; Linux to come): rate gauge, built-in SSH terminals with
  persistent sessions (tmux/screen), port forwardings, permanent tunnels; uses the Rust core through
  flutter_rust_bridge.
- `tools/` - tests and publishing scripts.

## Downloads

Perl clients, Windows portable application and command line client: https://www.vpnoverdns.com/

## License

See [LICENSE](LICENSE).
