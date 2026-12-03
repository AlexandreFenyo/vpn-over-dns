# VPN-over-DNS

Open-source tunneling software over DNS:
- Java server,
- GUI and command-line clients for:
  - Android,
  - Windows,
  - Mac OS X,
  - Unix/Linux

More than 20000 lines of Java, Adobe Flex action scripts and Perl scripts.

See http://vpnoverdns.com


Avi Prasad (aprasad6@illinois.edu) and Eunsoo Roh (roh7@illinois.edu) made an open source software to reassembly VPN-over-DNS protocol packets: https://github.com/toukoaozaki/vpnoverdns-reassembler

Note (2026): this tree is kept for reference only; the service now runs the new code at the root of the repository.
It is not built (the `mgmt-tools` module it depends on is not published). In December 2026 the versions of
hibernate-core, commons-io, google-oauth-client, commons-lang3 and the Spring BOM were raised to the first releases
without known vulnerabilities, without compiling: some APIs changed (Hibernate 5.3, google-oauth-client 1.31).
