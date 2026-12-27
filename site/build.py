#!/usr/bin/env python3
"""Builds the VPN-over-DNS web site: each pages/X.html fragment gets the common header (menu entry of the page
highlighted), the bottom band and the footer, and becomes out/X.html. Static assets are copied to out/.

    python3 build.py            -> out/
Deploy: copy out/* into /root/www/vpnoverdns/ on the server (never replace the directory itself: bind mount).
"""
import html
import pathlib
import shutil

ROOT = pathlib.Path(__file__).resolve().parent
OUT = ROOT / "out"

# (file, menu label, title, description); None label: not in the menu
PAGES = [
    ("index", "Home", "VPN-over-DNS: SSH and TCP tunnels over DNS",
     "VPN-over-DNS tunnels SSH and TCP connections through DNS queries: when everything else is blocked, "
     "a DNS resolver is enough. Free desktop, mobile and command line clients."),
    ("download", "Download", "Download VPN-over-DNS",
     "Download the VPN-over-DNS clients: Windows, macOS, iPhone and iPad, Unix and Linux, with their SHA-256 checksums."),
    ("pc", "Windows", "VPN-over-DNS for Windows",
     "VPN-over-DNS desktop application and command line client for Windows: SSH terminals and TCP tunnels over DNS."),
    ("mac", "macOS", "VPN-over-DNS for macOS",
     "VPN-over-DNS for macOS: native SwiftUI application, desktop application and command line client."),
    ("ios", "iPhone &amp; iPad", "SSH-over-DNS for iPhone and iPad",
     "SSH-over-DNS, the free application of VPN-over-DNS for iPhone and iPad, on the App Store: SSH terminals and tunnels over DNS."),
    ("perl", "Unix/Linux", "VPN-over-DNS for Unix and Linux",
     "VPN-over-DNS command line clients for Unix and Linux: Perl client with core modules only, bootstrappable through the DNS."),
    ("doc", "Manual", "VPN-over-DNS user's manual",
     "VPN-over-DNS user's manual: accounts, SSH hosts, authentication, port forwarding, persistent sessions, tunnels, command line options."),
    ("faq", "FAQ", "VPN-over-DNS FAQ", "Frequently asked questions about VPN-over-DNS and DNS tunneling."),
    ("technology", "Technology", "VPN-over-DNS technology",
     "How VPN-over-DNS carries TCP streams inside DNS queries and answers: protocol v3, encodings, reliability, security."),
    ("hack", None, "Blind hacker's DNS tunneling approach",
     "Bootstrap a full VPN client with nothing but dig and a core Perl installation: the client is downloaded through DNS queries."),
    ("privacy", None, "Terms of use and privacy policy of VPN-over-DNS",
     "Terms of use of the VPN-over-DNS service and what we record about you (GDPR)."),
    ("support", "Support", "VPN-over-DNS support", "Getting support for VPN-over-DNS."),
    ("contact", "Contact", "Contact VPN-over-DNS", "Contacting the VPN-over-DNS team."),
]

TOP = """<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>{title}</title>
<meta name="description" content="{description}">
<link rel="stylesheet" href="/style.css">
<link rel="icon" href="/assets/favicon.png">
<script src="/assets/account.js"></script>
</head>
<body>
<div class="page">
<!--header start -->
<div id="header">
<div id="account"><a href="/account/login">Sign in</a><a href="/account/login?mode=signup" class="signup">Create account</a></div>
<nav id="nav">
<button class="toggle" type="button" onclick="this.parentNode.classList.toggle('open')">&#9776; Menu</button>
<ul>
{menu}
</ul>
</nav>
<div class="sky">
<a href="/"><img src="/assets/vpnoverdns.png" alt="VPN-over-DNS" width="316" height="72" class="logo"></a>
<div class="slogan">
<h1>VPN over DNS tunneling</h1>
<p>This tool is for penetration testing and for networks you are allowed to use. <span>Never tunnel through a network without the permission of its owner.</span></p>
</div>
</div>
<div class="ground">
<img src="/assets/top_icon.png" alt="hosted in the cloud" width="174" height="80">
<p>SSH and TCP connections tunneled inside DNS queries, when everything else is blocked
<span>open-source software: Java server, Rust core, desktop, mobile, Perl and Rust clients are <a href="https://github.com/AlexandreFenyo/vpn-over-dns">available on GitHub</a></span></p>
</div>
</div>
<!--header end -->

<!--body start -->
<div id="body">
"""

BOTTOM = """</div>
<!--body end -->

<!--bodyBottom start -->
<div id="bodyBottom">
<div class="news">
<h2>Latest News</h2>
<h3>On 27th December 2026</h3>
<p><b>SSH-over-DNS is on the App Store</b>
The application for iPhone and iPad is available, free: <a href="https://apps.apple.com/app/ssh-over-dns/id6842443793">SSH-over-DNS on the App Store</a>. See <a href="/ios.html">iPhone &amp; iPad</a>.</p>
<p><b>Version 3.2.1 for Windows and macOS</b>
Applications in 49 languages, better resistance to resolvers that refuse queries. See <a href="/download.html">Download</a>.</p>
<h3>On 2nd December 2026</h3>
<p><b>Version 3.1: native apps for iPhone, iPad and Mac</b>
A new native application (SwiftUI) joins the desktop application, and the direct SSH mode skips the DNS when the network is routed.
See <a href="/download.html">Download</a>.</p>
<h3>On 26th November 2026</h3>
<p><b>Desktop application for Windows</b>
Built-in SSH terminals, permanent tunnels and a speedometer, portable: no installation needed.</p>
<h3>November 2026</h3>
<p><b>New server, protocol v3</b>
The service is back, 10 to 30 times faster than before.</p>
<h3>On 31st July 2016</h3>
<p><b>Server and clients are open-source: GPLv3</b>
Explore the source tree on <a href="https://github.com/AlexandreFenyo/vpn-over-dns">GitHub</a>.</p>
</div>
<div class="links">
<h2>Technology informations</h2>
<h3>Related technologies and software</h3>
<ul>
<li><a href="https://code.kryo.se/iodine/">Iodine, IPv4 over DNS, by Kryo</a></li>
<li><a href="https://github.com/alex-sector/dns2tcp">Dns2tcp, TCP over DNS</a></li>
<li><a href="https://github.com/iagox86/dnscat2">dnscat2, a command channel over DNS</a></li>
<li><a href="https://savannah.nongnu.org/projects/nstx/">NSTX, the Nameserver Transfer Protocol</a></li>
<li><a href="https://www.cs.uit.no/~daniels/PingTunnel/">Ping Tunnel: TCP over ICMP</a></li>
<li><a href="https://datatracker.ietf.org/doc/html/rfc1035">RFC 1035: Domain names, implementation and specification</a></li>
</ul>
</div>
<div class="account">
<h2 class="bar">Your account</h2>
<div class="form">
<p><a href="/doc.html#anonymous">Anonymous access</a> needs no account: SSH (port 22) only, each connection lasts 2 minutes.</p>
<p>An account gives you tokens: no time limit, a monthly quota. <a href="/account/">Sign in with Google</a> to create one.</p>
</div>
</div>
</div>
<!--bodyBottom end -->

<!--footer start -->
<div id="footer">
<div>
<ul>
{footer_menu}
</ul>
<p class="copyright">&copy; VPN-over-DNS. Free software, GPLv3. An Internet company by <a href="https://www.fenyo.net">Alexandre FENYO</a>.
<a href="/privacy.html">Terms of use and privacy</a></p>
</div>
<div class="side">
<a class="old" href="/original/">VPN-over-DNS original web site (2012-2016)</a><br>
<a href="https://github.com/AlexandreFenyo/vpn-over-dns">Source code on GitHub</a>
</div>
</div>
<!--footer end -->
</div>
</body>
</html>
"""


def menu(current):
    items = []
    for name, label, _, _ in PAGES:
        if label is None:
            continue
        href = "/" if name == "index" else f"/{name}.html"
        cls = ' class="hover"' if name == current else ""
        items.append(f'<li><a href="{href}"{cls}>{label}</a></li>')
    return "\n".join(items)


def footer_menu():
    out = []
    for name, label, _, _ in PAGES:
        if label is None:
            continue
        href = "/" if name == "index" else f"/{name}.html"
        out.append(f'<li><a href="{href}">{label}</a></li>')
    return "\n".join(out)


def main():
    OUT.mkdir(exist_ok=True)
    for p in OUT.iterdir():  # empties out/ but keeps it (a preview server may run in it)
        shutil.rmtree(p) if p.is_dir() else p.unlink()
    for name, _, title, desc in PAGES:
        body = (ROOT / "pages" / f"{name}.html").read_text(encoding="utf-8")
        page = TOP.format(title=html.escape(title), description=html.escape(desc), menu=menu(name)) + body \
            + BOTTOM.format(footer_menu=footer_menu())
        (OUT / f"{name}.html").write_text(page, encoding="utf-8", newline="\n")
    # the old home page URL
    shutil.copy(OUT / "index.html", OUT / "home.html")
    # layout of the portal pages, filled by the Java server (/account/): title and body markers
    page = TOP.format(title="<!--PORTAL-TITLE-->", description="VPN-over-DNS account", menu=menu(None)) \
        + "<!--PORTAL-BODY-->\n" + BOTTOM.format(footer_menu=footer_menu())
    (OUT / "portal-template.html").write_text(page, encoding="utf-8", newline="\n")
    shutil.copy(ROOT / "style.css", OUT / "style.css")
    shutil.copytree(ROOT / "assets", OUT / "assets")
    print("built", len(PAGES) + 1, "pages in", OUT)


if __name__ == "__main__":
    main()
