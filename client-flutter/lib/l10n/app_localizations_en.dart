// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get tabTerminal => 'Terminal';

  @override
  String get tabHosts => 'SSH hosts';

  @override
  String get tabTunnels => 'Tunnels';

  @override
  String get tabSettings => 'Settings';

  @override
  String get tabLog => 'Log';

  @override
  String get quotaReached => 'monthly quota reached';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get delete => 'Delete';

  @override
  String get edit => 'Edit';

  @override
  String get paste => 'Paste';

  @override
  String get copy => 'Copy';

  @override
  String get close => 'Close';

  @override
  String get ok => 'OK';

  @override
  String get accept => 'Accept';

  @override
  String get refuse => 'Decline';

  @override
  String get replaceKey => 'Replace key';

  @override
  String get none => 'None';

  @override
  String get requiredField => 'Required';

  @override
  String get portRange => 'Port from 1 to 65535';

  @override
  String get add => '+ Add';

  @override
  String get forget => 'Forget';

  @override
  String get port => 'Port';

  @override
  String get legendDown => 'download';

  @override
  String get legendUp => 'upload';

  @override
  String get stateConnected => 'Connected';

  @override
  String stateAnonPerConn(int seconds) {
    return 'anonymous · $seconds s per connection';
  }

  @override
  String stateAnonCut(String time) {
    return 'anonymous · cut off in $time';
  }

  @override
  String stateSession(String id, String duration) {
    return 'session $id, $duration';
  }

  @override
  String get stateConnecting => 'Connecting…';

  @override
  String get stateProbing => 'probing the resolver';

  @override
  String get stateDirect => 'Direct SSH';

  @override
  String get stateDirectSub => 'no DNS tunnel · routed network';

  @override
  String get stateIdle => 'Idle';

  @override
  String get stateIdleSub => 'session opened at the first connection';

  @override
  String get connect => 'Connect';

  @override
  String get disconnect => 'Disconnect';

  @override
  String get directTipIdle =>
      'When the network is routed to the Internet: new SSH terminals connect directly to hosts, without going through DNS (much faster). The tunnels in the Tunnels tab always go through DNS.';

  @override
  String get directTipBusy =>
      'Disconnect the DNS session first to switch to direct SSH';

  @override
  String get directLabel => 'Direct SSH, no DNS (routed network)';

  @override
  String get windowMinute => 'Last minute';

  @override
  String get windowHour => 'Last hour';

  @override
  String get windowDay => 'Last day';

  @override
  String get windowAll => 'Since launch';

  @override
  String get metricRtt => 'Round trip';

  @override
  String get metricLoss => 'Loss';

  @override
  String get metricQps => 'Queries/s';

  @override
  String get metricInFlight => 'In flight';

  @override
  String get metricEncoding => 'Encoding';

  @override
  String get metricResolver => 'Resolver';

  @override
  String get systemLower => 'system';

  @override
  String tunnelsSummary(int listening, String connections) {
    return '$listening listening · $connections';
  }

  @override
  String connectionsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n connections',
      one: '$n connection',
    );
    return '$_temp0';
  }

  @override
  String get noTunnelListening => 'No tunnel listening';

  @override
  String get listeningLower => 'listening';

  @override
  String get quotaMonth => 'Traffic this month';

  @override
  String get quotaNote =>
      'download + upload through the tunnel · reset on the 1st of the month';

  @override
  String get gaugeUnit => 'KBIT/S · DOWNLOAD';

  @override
  String gaugeSemantics(String down, String up) {
    return 'Rate: $down kbit/s download, $up kbit/s upload';
  }

  @override
  String peakRate(String rate) {
    return 'peak $rate kbit/s';
  }

  @override
  String get appStopped => 'application stopped';

  @override
  String bytesB(String v) {
    return '$v B';
  }

  @override
  String bytesK(String v) {
    return '$v KB';
  }

  @override
  String bytesM(String v) {
    return '$v MB';
  }

  @override
  String bytesG(String v) {
    return '$v GB';
  }

  @override
  String durHM(int h, int m) {
    return '$h h $m min';
  }

  @override
  String durM(int m) {
    return '$m min';
  }

  @override
  String durS(int s) {
    return '$s s';
  }

  @override
  String get encTitle => 'DNS answer encoding';

  @override
  String get encIntro =>
      'Data coming down from the server travels in DNS answers. The encoding sets the form it takes. At each connection, the application tries from the most efficient to the most tolerant and keeps the first one your resolver lets through intact.';

  @override
  String get encRowRaw => 'raw bytes: the fastest';

  @override
  String get encRowB64 => 'base64, if the resolver mangles non-printable bytes';

  @override
  String get encRowAaaa => 'IPv6 addresses, if TXT answers are filtered';

  @override
  String get encRowA => 'IPv4 addresses: works everywhere, the slowest';

  @override
  String get encType => 'Type';

  @override
  String get encThroughputHead => 'Throughput. ';

  @override
  String get encThroughputBody =>
      'The columns give the useful data per answer. Download throughput is roughly proportional to them: for the same number of queries, txt-raw is about 4.5 times faster than a. The upload direction (128 bytes per query) does not depend on the encoding.';

  @override
  String get enc1232Head => '1232 or 512. ';

  @override
  String get enc1232Body =>
      'Answer size that the path to you lets through: 1232 bytes with EDNS, 512 otherwise (about three times less throughput).';

  @override
  String get encForceHead => 'Forcing an encoding ';

  @override
  String get encForceBody =>
      '(Settings › Advanced) is only useful if “auto” chooses badly. An encoding too ambitious for the resolver causes losses, or no connection at all.';

  @override
  String get encNoSession =>
      'No session open: the encoding will be chosen at the next connection.';

  @override
  String get welcome => 'Welcome to VPN-over-DNS';

  @override
  String get welcomeSub =>
      'Your TCP connections go through DNS, where everything else is blocked.';

  @override
  String get cardAccount => 'With my account';

  @override
  String get cardAccountText =>
      'All your allowed ports, with no time limit. Create a token on the portal, then paste it here.';

  @override
  String get cardAnon => 'Anonymous trial';

  @override
  String get cardAnonText =>
      'No account: ssh (port 22) only, session cut off after 2 minutes.';

  @override
  String get apiToken => 'API token';

  @override
  String get noTokenYet =>
      'No token yet? Sign in to the portal https://www.vpnoverdns.com with Google.';

  @override
  String get openPortal => 'Sign in or create an account';

  @override
  String get tokenRefusedTitle => 'Token refused';

  @override
  String get tokenRefused =>
      'This token is no longer valid: it was deleted, or your account was deleted. Create a new token on the portal and save it in Settings › VPN-over-DNS account, or switch to anonymous mode.';

  @override
  String get anonInfo =>
      'The anonymous trial opens a 2-minute session to port 22 of the machine of your choice. A free account lifts these limits.';

  @override
  String get pathTest => 'DNS path test';

  @override
  String get inProgress => 'in progress…';

  @override
  String testResult(String resolver, int ms) {
    return 'resolver $resolver · $ms ms';
  }

  @override
  String get noAnswer => 'no answer';

  @override
  String get testingText =>
      'A few queries to the VPN-over-DNS server through your resolver…';

  @override
  String get testOkText => 'The server answers through your resolver.';

  @override
  String get testFailText =>
      'Your resolver does not relay the tunnel queries: choose another one in the settings.';

  @override
  String get continueButton => 'Continue';

  @override
  String get tokenInvalid =>
      'Invalid token: it starts with vod3_ and comes from the portal';

  @override
  String get permanentTunnels => 'Permanent tunnels';

  @override
  String get tunnelsIntro =>
      '“At startup” tunnels listen as soon as the application starts. The DNS session is only opened at the first local connection, then closed after a few minutes without any connection.';

  @override
  String get newTunnelButton => '+ New tunnel';

  @override
  String get noTunnelExample =>
      'No tunnel. Example: local port 2222 to mon-serveur.example.com:22.';

  @override
  String portsRefused(String name, String ports, int port) {
    return '“$name”: your account only allows ports $ports (port $port will be refused). Ports are set on the portal.';
  }

  @override
  String get colName => 'Name';

  @override
  String get colLocal => 'Local listening';

  @override
  String get colDest => 'Destination';

  @override
  String get colAuto => 'At startup';

  @override
  String get colState => 'Status';

  @override
  String get colTraffic => 'Traffic';

  @override
  String get stoppedLower => 'stopped';

  @override
  String get portBusy => 'local port in use';

  @override
  String get errorLower => 'error';

  @override
  String cutSuffix(String time) {
    return ' · cut off in $time';
  }

  @override
  String get deleteTunnelTitle => 'Delete the tunnel?';

  @override
  String deleteTunnelBody(String name) {
    return '“$name” will no longer be listening.';
  }

  @override
  String get newTunnelTitle => 'New tunnel';

  @override
  String get editTunnelTitle => 'Edit tunnel';

  @override
  String get tunnelNameHint => 'Home SSH';

  @override
  String get bindAddress => 'Listening address';

  @override
  String get localPort => 'Local port';

  @override
  String get bindHelp =>
      '127.0.0.1: this machine only; 0.0.0.0: the whole local network.';

  @override
  String get destination => 'Destination (name or address)';

  @override
  String get listenAtStart => 'Listen when the application starts';

  @override
  String get nameDestRequired => 'Name and destination required';

  @override
  String get portsBetween => 'Ports between 1 and 65535';

  @override
  String get copyForSupport => 'Copy for support';

  @override
  String get logCopied => 'Log copied';

  @override
  String get searchLabel => 'Search';

  @override
  String get searchHint => 'name, address…';

  @override
  String get unnamed => '(unnamed)';

  @override
  String get unsavedChanges => 'Unsaved changes';

  @override
  String get duplicateTip => 'Duplicate the host (name followed by #1, #2…)';

  @override
  String get deleteHostTip => 'Delete the host';

  @override
  String get newHostButton => '+ New host';

  @override
  String importTip(String path) {
    return 'Imports the hosts from $path';
  }

  @override
  String importButton(String path) {
    return 'Import $path';
  }

  @override
  String emptyHosts(String path) {
    return 'Add a host, or import your $path.';
  }

  @override
  String get hostBase => 'Host';

  @override
  String get deleteHostTitle => 'Delete the host?';

  @override
  String deleteHostBody(String name) {
    return '“$name” and its saved secrets will be deleted.';
  }

  @override
  String importNotFound(String path) {
    return '$path not found';
  }

  @override
  String importedHosts(int n, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n hosts imported from $path',
      one: '$n host imported from $path',
    );
    return '$_temp0';
  }

  @override
  String get persistNo => 'No';

  @override
  String get persistAuto => 'Auto (tmux, otherwise screen, otherwise zellij)';

  @override
  String get persistTitle => 'Persistent session on the server';

  @override
  String get sessionName => 'Session name';

  @override
  String get persistHelpOff =>
      'With a persistent session, your programs keep running on the server when the connection is lost, and the session can be resumed: the application reconnects by itself and you get your screen back.';

  @override
  String persistHelpOn(String name, String autoNote) {
    return 'Each terminal to this host has its own session on the server: “$name-1”, “$name-2”… (the first free number), created if it does not exist (the startup command runs only when it is created). Connection lost: automatic reconnection, up to 8 attempts over 4 minutes. A closed terminal leaves its session on the server: the next terminal finds it again. ${autoNote}To leave without closing the session: detach (tmux: Ctrl-b d, screen: Ctrl-a d, zellij: Ctrl-o d).';
  }

  @override
  String get persistAutoNote =>
      'Auto picks the first tool installed on the server; if there is none, a normal shell.';

  @override
  String fillIn(String fields) {
    return 'To fill in: $fields';
  }

  @override
  String fillInSaved(String fields) {
    return 'To fill in (saved settings): $fields';
  }

  @override
  String get openSavedTip =>
      'Opens the terminal with the saved settings; your changes stay in the form';

  @override
  String get openWithoutSave => 'Open a terminal without saving';

  @override
  String get openTerminal => 'Open a terminal';

  @override
  String get newHostTitle => 'New host';

  @override
  String get unsavedBanner => '● Unsaved changes';

  @override
  String get cancelChangesTip =>
      'Discard changes: the form goes back to the saved settings';

  @override
  String fillBeforeSave(String fields) {
    return 'To fill in before saving: $fields';
  }

  @override
  String get displayName => 'Display name';

  @override
  String get hostField => 'Host (name or IPv4 / IPv6 address)';

  @override
  String get userField => 'User';

  @override
  String get authTitle => 'Authentication';

  @override
  String get authInherit => 'Default';

  @override
  String get authKey => 'SSH key';

  @override
  String get authPassword => 'Password';

  @override
  String authDefaultKeysDir(String dir) {
    return 'Keys in $dir';
  }

  @override
  String get privateKey => 'Private key';

  @override
  String passphraseLabel(String store) {
    return 'Passphrase (kept in the $store; empty: asked if the key has one)';
  }

  @override
  String passwordLabel(String store) {
    return 'Password (kept in the $store; empty: asked at each connection)';
  }

  @override
  String get noPublicKey => 'no public key (.pub) next to it';

  @override
  String get copyPublicKey => 'Copy the public key';

  @override
  String get publicKeyCopied => 'Public key copied';

  @override
  String get generateKey => 'Generate a new key';

  @override
  String inheritText(String value) {
    return 'Default authentication, set in Settings: $value.';
  }

  @override
  String defaultAuthKey(String path) {
    return 'key $path';
  }

  @override
  String defaultAuthStdDir(String dir) {
    return 'standard keys in $dir (id_ed25519, id_ecdsa, id_rsa)';
  }

  @override
  String triesKeys(String path) {
    return 'Tries $path, id_ecdsa, then id_rsa.';
  }

  @override
  String get fingerprintLabel => 'Server fingerprint:';

  @override
  String get fingerprintNone => 'saved at the first connection';

  @override
  String fingerprintSeen(String date) {
    return '· seen on $date';
  }

  @override
  String get forwardsTitle =>
      'Forwardings of this host (inside the SSH session)';

  @override
  String get forwardsNone =>
      'None. Local (-L): a port of this machine to an address seen from the server; remote (-R): a port of the server to this machine.';

  @override
  String get startupCommand => 'Startup command';

  @override
  String get jumpHost => 'Jump host (ProxyJump)';

  @override
  String get keepalive => 'Keepalive (seconds, 0: none)';

  @override
  String get themeAndFont => 'Terminal theme and font';

  @override
  String get themeNight => 'Night';

  @override
  String get themeLight => 'Light';

  @override
  String themeOption(String theme, int size) {
    return '$theme, $size pt';
  }

  @override
  String get fwdLocal => 'Local -L';

  @override
  String get fwdRemote => 'Remote -R';

  @override
  String get portHint => 'port';

  @override
  String get destHostHint => 'destination host';

  @override
  String get hostOnlyProblem =>
      'The host only: the port goes in the field on the right';

  @override
  String get removeForward => 'Remove the forwarding';

  @override
  String get missName => 'the display name';

  @override
  String get missHost => 'the host';

  @override
  String get missPort => 'a valid port';

  @override
  String get missUser => 'the user';

  @override
  String get missKey => 'the private key';

  @override
  String get missForwards =>
      'the forwardings (ports from 1 to 65535, destination host)';

  @override
  String get cardAccountTitle => 'VPN-over-DNS account';

  @override
  String get apiTokenCreated => 'API token (created on the portal)';

  @override
  String get saveToken => 'Save the token';

  @override
  String allowedPorts(String ports) {
    return 'Allowed ports: $ports';
  }

  @override
  String get anonymousMode => 'Anonymous mode (ssh only, 2-minute sessions)';

  @override
  String get tokenRemoved => 'Token removed';

  @override
  String tokenSaved(String store) {
    return 'Token saved in the $store';
  }

  @override
  String get cardResolver => 'DNS resolver';

  @override
  String get resolverNote =>
      'The resolver has the greatest effect on throughput.';

  @override
  String get measuring => 'Measuring…';

  @override
  String get measureAll => 'Measure all';

  @override
  String get enterResolverIp =>
      'Enter the resolver’s IP address, then press Enter';

  @override
  String get invalidIp => 'Invalid IP address';

  @override
  String resolverUsed(String ip) {
    return 'Resolver $ip in use';
  }

  @override
  String resolverSystem(String addr) {
    return 'System ($addr)';
  }

  @override
  String get notFoundLower => 'not found';

  @override
  String get resolverCustom => 'Custom';

  @override
  String get customHint => 'resolver IP address, then Enter';

  @override
  String get fasterResolver => 'A faster resolver';

  @override
  String fasterBody(String best, int ms, String current, String status) {
    return '$best answers in $ms ms on average.\nThe one you are using, $current, $status.\n\nChanging reopens the current session.';
  }

  @override
  String get notMeasured => 'has not been measured';

  @override
  String answersIn(int ms) {
    return 'answers in $ms ms';
  }

  @override
  String get answersBadly => 'does not answer correctly';

  @override
  String staySame(String name) {
    return 'Stay on $name';
  }

  @override
  String switchTo(String name) {
    return 'Switch to $name';
  }

  @override
  String systemNamed(String addr) {
    return 'system ($addr)';
  }

  @override
  String get noReplyFilter => 'no answer (tunnel filtered?)';

  @override
  String lossSuffix(int loss) {
    return ' · $loss % lost';
  }

  @override
  String get cardSshAuth => 'Default SSH authentication';

  @override
  String get sshAuthNote =>
      'Used by hosts set to “Default” (the choice for new hosts).';

  @override
  String get cardApplication => 'Application';

  @override
  String get launchAtLogin =>
      'Launch at login (hidden window, tunnels listening)';

  @override
  String get stayMenuBar => 'Stay in the menu bar when the window is closed';

  @override
  String get stayTray =>
      'Stay in the notification area when the window is closed';

  @override
  String get autoReconnect =>
      'Reconnect automatically if the session drops during a connection';

  @override
  String get notifyOnDrop => 'Notify when a tunnel or the session drops';

  @override
  String get cardAdvanced => 'Advanced';

  @override
  String get parallel => 'In parallel';

  @override
  String get maxRate => 'Max queries/s';

  @override
  String get closeAfter => 'Close the session after (min without connection)';

  @override
  String get verboseLog => 'Verbose log';

  @override
  String get advancedNote =>
      'Above 400 queries per second, public resolvers throttle the server’s address. The encoding applies immediately (the session is reopened); the other settings apply at the next session.';

  @override
  String get resolverSystemName => 'System';

  @override
  String get copiedClipboard => 'Copied to the clipboard';

  @override
  String get resume => 'Resume';

  @override
  String get reconnectPersistTip => 'Reconnect and get the session back';

  @override
  String get reconnectTip => 'Reconnect';

  @override
  String detachedTitle(String name) {
    return 'Session “$name” detached';
  }

  @override
  String detachedBody(String host) {
    return 'It keeps running on $host and can be resumed where you left off.';
  }

  @override
  String get resumeSession => 'Resume the session';

  @override
  String get statusConnectingDirect => 'direct connection…';

  @override
  String get statusConnectingDns => 'connecting through the DNS tunnel…';

  @override
  String get statusViaDirect => 'Direct SSH, no DNS';

  @override
  String get statusViaDns => 'via the DNS tunnel';

  @override
  String statusFingerprint(String via) {
    return '$via · fingerprint verified';
  }

  @override
  String statusPersistent(String name) {
    return 'persistent session “$name”';
  }

  @override
  String statusAnonCut(String time) {
    return 'anonymous connection cut off in $time';
  }

  @override
  String get statusEnded => 'session ended';

  @override
  String statusDetached(String name) {
    return 'session “$name” detached';
  }

  @override
  String get statusOnServer => 'it keeps running on the server';

  @override
  String get statusFailed => 'connection failed';

  @override
  String get closeSshTip => 'Close the SSH session';

  @override
  String endSessionTitle(String name) {
    return 'End the session “$name”?';
  }

  @override
  String endSessionBody(String host) {
    return 'The programs running in this session on $host will be stopped.';
  }

  @override
  String get endSessionNotConnected =>
      'The tab is not connected: a connection will be reopened to do this (password or passphrase asked if not saved). If it fails, the tab is closed anyway and the session may remain on the server.';

  @override
  String get endButton => 'End';

  @override
  String get detachButton => 'Detach';

  @override
  String get detachTip =>
      'The tab stays; the session keeps running on the server and can be resumed';

  @override
  String endTip(String name) {
    return 'Stops the session “$name” on the server and closes the tab';
  }

  @override
  String get allTerminals => 'All terminals';

  @override
  String newTerminalTo(String host) {
    return 'New terminal to $host';
  }

  @override
  String fillInHosts(String fields) {
    return 'To fill in under SSH hosts: $fields';
  }

  @override
  String get newTerminal => 'New terminal';

  @override
  String hostIncomplete(String host) {
    return '$host (incomplete)';
  }

  @override
  String get noHostMenu => 'No host: add some in “SSH hosts”';

  @override
  String get noSession => 'No SSH session open';

  @override
  String get chooseHostDirect =>
      'Choose a host: direct SSH connection, without the DNS tunnel.';

  @override
  String get chooseHostDns =>
      'Choose a host: the connection goes through the DNS tunnel.';

  @override
  String get manageHosts => 'Manage hosts';

  @override
  String get prevTerminals => 'Previous terminals';

  @override
  String get nextTerminals => 'Next terminals';

  @override
  String get toAdd => 'incomplete';

  @override
  String sayDetachedHost(String name, String host) {
    return 'Session “$name” detached: it keeps running on $host and can be resumed (Resume button).';
  }

  @override
  String sayDetached(String name) {
    return 'Session “$name” detached: it keeps running on the server and can be resumed (Resume button).';
  }

  @override
  String sayConnectingDns(String host, int port) {
    return 'Connecting to $host:$port through the DNS tunnel…';
  }

  @override
  String sayEstablished(String seconds) {
    return 'SSH session established in $seconds s';
  }

  @override
  String sayPersistent(String name, String tool) {
    return 'Persistent session “$name” ($tool): if the connection is lost, it keeps running on the server and will be resumed on reconnection.';
  }

  @override
  String sayAnonCut(String limit, String name, int seconds) {
    return '$limit. The session “$name” keeps running on the server: Resume reopens it (for $seconds s), your token removes the limit.';
  }

  @override
  String sayDisconnected(String name) {
    return 'Disconnected. The session “$name” keeps running on the server and can be resumed (Resume button).';
  }

  @override
  String get sayConnectionLost => 'Connection lost';

  @override
  String get sayEnded => 'Session ended.';

  @override
  String sayAnonLimit(String limit) {
    return '$limit. For connections with no limit, enter your token in Settings › VPN-over-DNS account and uncheck “Anonymous mode”.';
  }

  @override
  String sayFailed(String error) {
    return 'Failed: $error';
  }

  @override
  String sayJump(String host) {
    return 'Jumping through $host…';
  }

  @override
  String sayDirect(String host, int port) {
    return 'Direct connection to $host:$port (without the DNS tunnel)…';
  }

  @override
  String sayKeyMissing(String path) {
    return 'Key not found: $path';
  }

  @override
  String askPassword(String host) {
    return 'Password for $host';
  }

  @override
  String askPassphrase(String path) {
    return 'Passphrase for key $path';
  }

  @override
  String sayKeyUnreadable(String path, String error) {
    return 'Key $path unreadable: $error';
  }

  @override
  String hostKeyChangedTitle(String host) {
    return 'The key of $host has changed!';
  }

  @override
  String hostKeyFirstTitle(String host) {
    return 'First connection to $host';
  }

  @override
  String get hostKeyChangedBody =>
      'The key presented differs from the one saved. This may be an attack (interception) or a reinstallation of the server.';

  @override
  String get hostKeyFirstBody =>
      'Check the server key fingerprint before accepting it:';

  @override
  String hostKeyStored(String fingerprint) {
    return 'Saved: $fingerprint';
  }

  @override
  String sayForwardLocal(int listen, String host, int port) {
    return 'Local forwarding 127.0.0.1:$listen → $host:$port';
  }

  @override
  String sayForwardRemoteRefused(int port) {
    return 'Remote forwarding of port $port refused by the server';
  }

  @override
  String sayForwardRemote(int listen, String host, int port) {
    return 'Remote forwarding port $listen of the server → $host:$port';
  }

  @override
  String sayForwardFailed(String type, int listen, String error) {
    return 'Forwarding $type $listen failed: $error';
  }

  @override
  String sayGiveUp(String why, int tries, String name) {
    return '$why: giving up after $tries attempts. The session “$name” keeps running on the server and can be resumed (Resume button).';
  }

  @override
  String sayRetry(String why, int delay, int n, int total) {
    return '$why: reconnecting in $delay s (attempt $n/$total), the session keeps running on the server and will be resumed…';
  }

  @override
  String sayEnding(String name) {
    return 'Ending the session “$name” on the server…';
  }

  @override
  String sayEndingNew(String name) {
    return 'Ending the session “$name” on the server (new connection)…';
  }

  @override
  String askWhyEnd(String name) {
    return 'To end the session “$name” on the server, a connection is reopened.';
  }

  @override
  String logEndFailed(String name, String host, String error) {
    return 'The session “$name” on $host could not be ended ($error): the tab is closed, but it may keep running on the server (it will reappear detached at the next connection to this host).';
  }

  @override
  String sayRetryCancelled(String name) {
    return 'Reconnection cancelled. The session “$name” keeps running on the server and can be resumed (Resume button).';
  }

  @override
  String sayResuming(String name) {
    return 'Resuming the session “$name”…';
  }

  @override
  String get errTooManyJumps => 'too many jumps (ProxyJump)';

  @override
  String anonymousLimit(int seconds) {
    return 'In anonymous mode, each connection is cut off by the server $seconds s after it opens';
  }

  @override
  String logServiceError(String error) {
    return 'Service: $error';
  }

  @override
  String logStarting(int n) {
    return 'Starting: $n tunnel(s) at startup';
  }

  @override
  String logCannotStart(String error) {
    return 'Unable to start the service: $error';
  }

  @override
  String logSettingsRefused(String error) {
    return 'Settings refused: $error';
  }

  @override
  String get logDirectOn =>
      'Direct SSH: new SSH connections go straight to the hosts, without the DNS tunnel';

  @override
  String get logDirectOff =>
      'SSH over DNS: new SSH connections go through the DNS tunnel';

  @override
  String get logTransportChanged =>
      'Resolver or encoding changed: the session is reopened with the new setting';

  @override
  String get errLocalPort => 'the local port could not be opened';

  @override
  String logProbe(String encoding, String size) {
    return 'Probe: $encoding $size selected';
  }

  @override
  String logOpening(String resolver) {
    return 'Opening the DNS session (resolver $resolver)…';
  }

  @override
  String logAnonOpened(int id, int seconds) {
    return 'Anonymous session $id opened: ssh only, $seconds s per connection';
  }

  @override
  String logOpened(int id, String ports) {
    return 'Session $id opened, allowed ports: $ports';
  }

  @override
  String get logClosedForChange =>
      'Session closed to change resolver or encoding: reopening';

  @override
  String logSessionFailed(String reason) {
    return 'Session failed: $reason';
  }

  @override
  String logSessionClosed(String reason) {
    return 'Session closed: $reason';
  }

  @override
  String get logAnonEnded =>
      'Anonymous session ended: maximum duration reached. Enter your token in Settings › VPN-over-DNS account for sessions with no limit.';

  @override
  String get notifAnonEndedTitle => 'Anonymous session ended';

  @override
  String get notifAnonEndedBody =>
      'Maximum duration of the anonymous session reached. With your token (Settings › VPN-over-DNS account), sessions have no limit.';

  @override
  String get notifDnsFailed => 'DNS connection failed';

  @override
  String get notifDnsClosed => 'DNS session closed';

  @override
  String get logReconnecting => 'Automatic reconnection…';

  @override
  String logServerMessage(String text) {
    return 'Server message: $text';
  }

  @override
  String get notifServerMessage => 'Message from the VPN-over-DNS server';

  @override
  String logTunnelListening(String name, String bind, int port, String target) {
    return 'Tunnel “$name” listening on $bind:$port → $target';
  }

  @override
  String logListenFailed(String bind, String error) {
    return 'Unable to listen on $bind: $error';
  }

  @override
  String get notifTunnelDown => 'Tunnel unavailable';

  @override
  String logStream(int stream, String target) {
    return 'Stream $stream connected to $target';
  }

  @override
  String logRefused(String target, String reason) {
    return 'Connection to $target refused by the server: $reason';
  }

  @override
  String get notifRefused => 'Connection refused';

  @override
  String logServiceStopped(String error) {
    return 'Service stopped: $error';
  }

  @override
  String keyExists(String path) {
    return '$path already exists: kept (not overwritten)';
  }

  @override
  String keygenFailed(String error) {
    return 'ssh-keygen failed: $error';
  }

  @override
  String keyCreated(String path) {
    return 'Key created: $path';
  }

  @override
  String logTray(String error) {
    return 'Menu bar icon unavailable: $error';
  }

  @override
  String get trayConnectedAnon => '● Connected · anonymous';

  @override
  String trayConnectedSession(String id) {
    return '● Connected · session $id';
  }

  @override
  String get trayConnecting => '◌ Connecting…';

  @override
  String get trayIdle => '○ Idle';

  @override
  String trayQuota(String used, String limit) {
    return 'Traffic this month: $used / $limit';
  }

  @override
  String get trayNoTunnel => 'No tunnel';

  @override
  String trayTunnelItem(String name, int port, String state) {
    return '$name (:$port) — $state';
  }

  @override
  String get trayOpenWindow => 'Open window';

  @override
  String get trayQuit => 'Quit VPN-over-DNS';

  @override
  String get storeWindows => 'Credential Manager';

  @override
  String get storeMac => 'Keychain';

  @override
  String get storeOther => 'system keyring';

  @override
  String get persistToolsAuto => 'tmux, screen or zellij';

  @override
  String get shortcutCopy => 'Ctrl+Shift+C · Enter';

  @override
  String get shortcutPaste => 'Ctrl+Shift+V · Shift+Insert';
}

/// The translations for English, as used in Australia (`en_AU`).
class AppLocalizationsEnAu extends AppLocalizationsEn {
  AppLocalizationsEnAu() : super('en_AU');

  @override
  String get tabTerminal => 'Terminal';

  @override
  String get tabHosts => 'SSH hosts';

  @override
  String get tabTunnels => 'Tunnels';

  @override
  String get tabSettings => 'Settings';

  @override
  String get tabLog => 'Log';

  @override
  String get quotaReached => 'monthly quota reached';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get delete => 'Delete';

  @override
  String get edit => 'Edit';

  @override
  String get paste => 'Paste';

  @override
  String get copy => 'Copy';

  @override
  String get close => 'Close';

  @override
  String get ok => 'OK';

  @override
  String get accept => 'Accept';

  @override
  String get refuse => 'Decline';

  @override
  String get replaceKey => 'Replace key';

  @override
  String get none => 'None';

  @override
  String get requiredField => 'Required';

  @override
  String get portRange => 'Port from 1 to 65535';

  @override
  String get add => '+ Add';

  @override
  String get forget => 'Forget';

  @override
  String get port => 'Port';

  @override
  String get legendDown => 'received';

  @override
  String get legendUp => 'sent';

  @override
  String get stateConnected => 'Connected';

  @override
  String stateAnonPerConn(int seconds) {
    return 'anonymous · $seconds s per connection';
  }

  @override
  String stateAnonCut(String time) {
    return 'anonymous · cut-off $time';
  }

  @override
  String stateSession(String id, String duration) {
    return 'session $id ($duration)';
  }

  @override
  String get stateConnecting => 'Connecting…';

  @override
  String get stateProbing => 'probing the resolver';

  @override
  String get stateDirect => 'Direct SSH';

  @override
  String get stateDirectSub => 'no DNS tunnel · routed network';

  @override
  String get stateIdle => 'Idle';

  @override
  String get stateIdleSub => 'session opened at the first connection';

  @override
  String get connect => 'Connect';

  @override
  String get disconnect => 'Disconnect';

  @override
  String get directTipIdle =>
      'When the network is routed to the Internet: new SSH terminals connect directly to the hosts, without going through DNS (much faster). The tunnels in the Tunnels tab always go through DNS.';

  @override
  String get directTipBusy =>
      'Disconnect the DNS session first to switch to direct SSH';

  @override
  String get directLabel => 'Direct SSH, no DNS (routed network)';

  @override
  String get windowMinute => 'Last minute';

  @override
  String get windowHour => 'Last hour';

  @override
  String get windowDay => 'Last day';

  @override
  String get windowAll => 'Since launch';

  @override
  String get metricRtt => 'Round trip';

  @override
  String get metricLoss => 'Loss';

  @override
  String get metricQps => 'Queries/s';

  @override
  String get metricInFlight => 'In flight';

  @override
  String get metricEncoding => 'Encoding';

  @override
  String get metricResolver => 'Resolver';

  @override
  String get systemLower => 'system';

  @override
  String tunnelsSummary(int listening, String connections) {
    return '$listening listening · $connections';
  }

  @override
  String connectionsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n connections',
      one: '$n connection',
    );
    return '$_temp0';
  }

  @override
  String get noTunnelListening => 'No tunnel listening';

  @override
  String get listeningLower => 'listening';

  @override
  String get quotaMonth => 'Traffic this month';

  @override
  String get quotaNote =>
      'received + sent through the tunnel · reset on the 1st of the month';

  @override
  String get gaugeUnit => 'KBIT/S · RECEIVED';

  @override
  String gaugeSemantics(String down, String up) {
    return 'Rate: $down kbit/s received, $up kbit/s sent';
  }

  @override
  String peakRate(String rate) {
    return 'peak $rate kbit/s';
  }

  @override
  String get appStopped => 'application stopped';

  @override
  String bytesB(String v) {
    return '$v B';
  }

  @override
  String bytesK(String v) {
    return '$v KB';
  }

  @override
  String bytesM(String v) {
    return '$v MB';
  }

  @override
  String bytesG(String v) {
    return '$v GB';
  }

  @override
  String durHM(int h, int m) {
    return '$h h $m min';
  }

  @override
  String durM(int m) {
    return '$m min';
  }

  @override
  String durS(int s) {
    return '$s s';
  }

  @override
  String get encTitle => 'Encoding of DNS answers';

  @override
  String get encIntro =>
      'Data coming down from the server travels in DNS answers. The encoding says in what form. At each connection, the application tries from the most efficient to the most tolerant and keeps the first one that your resolver lets through intact.';

  @override
  String get encRowRaw => 'raw bytes: the fastest';

  @override
  String get encRowB64 => 'base64, if the resolver mangles non-printable bytes';

  @override
  String get encRowAaaa => 'IPv6 addresses, if TXT answers are filtered';

  @override
  String get encRowA => 'IPv4 addresses: works everywhere, the slowest';

  @override
  String get encType => 'Type';

  @override
  String get encThroughputHead => 'Throughput. ';

  @override
  String get encThroughputBody =>
      'The columns give the useful data per answer. Download throughput is roughly proportional to it: for the same number of queries, txt-raw is about 4.5 times faster than a. The upload direction (128 bytes per query) does not depend on the encoding.';

  @override
  String get enc1232Head => '1232 or 512. ';

  @override
  String get enc1232Body =>
      'Answer size that the path to you lets through: 1232 bytes with EDNS, 512 otherwise (about three times less throughput).';

  @override
  String get encForceHead => 'Forcing an encoding ';

  @override
  String get encForceBody =>
      '(Settings › Advanced) is only useful if “auto” chooses badly. An encoding too ambitious for the resolver causes losses, or no connection at all.';

  @override
  String get encNoSession =>
      'No session open: the encoding will be chosen at the next connection.';

  @override
  String get welcome => 'Welcome to VPN-over-DNS';

  @override
  String get welcomeSub =>
      'Your TCP connections go through DNS, where everything else is blocked.';

  @override
  String get cardAccount => 'With my account';

  @override
  String get cardAccountText =>
      'All your allowed ports, with no time limit. Create a token on the portal, then paste it here.';

  @override
  String get cardAnon => 'Anonymous trial';

  @override
  String get cardAnonText =>
      'No account: ssh (port 22) only, session cut after 2 minutes.';

  @override
  String get apiToken => 'API token';

  @override
  String get noTokenYet =>
      'No token yet? Sign in to the portal https://www.vpnoverdns.com with Google.';

  @override
  String get openPortal => 'Sign in or create an account';

  @override
  String get tokenRefusedTitle => 'Token refused';

  @override
  String get tokenRefused =>
      'This token is no longer valid: it was deleted, or your account was deleted. Create a new token on the portal and save it in Settings › VPN-over-DNS account, or switch to anonymous mode.';

  @override
  String get anonInfo =>
      'The anonymous trial opens a 2-minute session to port 22 of the machine of your choice. A free account removes these limits.';

  @override
  String get pathTest => 'DNS path test';

  @override
  String get inProgress => 'in progress…';

  @override
  String testResult(String resolver, int ms) {
    return 'resolver $resolver · $ms ms';
  }

  @override
  String get noAnswer => 'no answer';

  @override
  String get testingText =>
      'A few queries to the VPN-over-DNS server through your resolver…';

  @override
  String get testOkText => 'The server answers through your resolver.';

  @override
  String get testFailText =>
      'Your resolver does not relay the tunnel queries: choose another one in the settings.';

  @override
  String get continueButton => 'Continue';

  @override
  String get tokenInvalid =>
      'Invalid token: it starts with vod3_ and comes from the portal';

  @override
  String get permanentTunnels => 'Permanent tunnels';

  @override
  String get tunnelsIntro =>
      'Tunnels set to “at launch” listen as soon as the application starts. The DNS session is only opened at the first local connection, then closed after a few minutes without a connection.';

  @override
  String get newTunnelButton => '+ New tunnel';

  @override
  String get noTunnelExample =>
      'No tunnel. Example: local port 2222 to mon-serveur.example.com:22.';

  @override
  String portsRefused(String name, String ports, int port) {
    return '“$name”: your account only allows ports $ports (port $port will be refused). Ports are set on the portal.';
  }

  @override
  String get colName => 'Name';

  @override
  String get colLocal => 'Local listener';

  @override
  String get colDest => 'Destination';

  @override
  String get colAuto => 'At launch';

  @override
  String get colState => 'State';

  @override
  String get colTraffic => 'Traffic';

  @override
  String get stoppedLower => 'stopped';

  @override
  String get portBusy => 'local port in use';

  @override
  String get errorLower => 'error';

  @override
  String cutSuffix(String time) {
    return ' · cut-off $time';
  }

  @override
  String get deleteTunnelTitle => 'Delete the tunnel?';

  @override
  String deleteTunnelBody(String name) {
    return '“$name” will no longer be listening.';
  }

  @override
  String get newTunnelTitle => 'New tunnel';

  @override
  String get editTunnelTitle => 'Edit tunnel';

  @override
  String get tunnelNameHint => 'Home SSH';

  @override
  String get bindAddress => 'Listening address';

  @override
  String get localPort => 'Local port';

  @override
  String get bindHelp =>
      '127.0.0.1: this machine only; 0.0.0.0: the whole local network.';

  @override
  String get destination => 'Destination (name or address)';

  @override
  String get listenAtStart => 'Listen when the application starts';

  @override
  String get nameDestRequired => 'Name and destination required';

  @override
  String get portsBetween => 'Ports between 1 and 65535';

  @override
  String get copyForSupport => 'Copy for support';

  @override
  String get logCopied => 'Log copied';

  @override
  String get searchLabel => 'Search';

  @override
  String get searchHint => 'name, address…';

  @override
  String get unnamed => '(unnamed)';

  @override
  String get unsavedChanges => 'Unsaved changes';

  @override
  String get duplicateTip => 'Duplicate the host (name followed by #1, #2…)';

  @override
  String get deleteHostTip => 'Delete the host';

  @override
  String get newHostButton => '+ New host';

  @override
  String importTip(String path) {
    return 'Imports the hosts from $path';
  }

  @override
  String importButton(String path) {
    return 'Import $path';
  }

  @override
  String emptyHosts(String path) {
    return 'Add a host, or import your $path.';
  }

  @override
  String get hostBase => 'Host';

  @override
  String get deleteHostTitle => 'Delete the host?';

  @override
  String deleteHostBody(String name) {
    return '“$name” and its saved secrets will be deleted.';
  }

  @override
  String importNotFound(String path) {
    return '$path not found';
  }

  @override
  String importedHosts(int n, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n hosts imported from $path',
      one: '$n host imported from $path',
    );
    return '$_temp0';
  }

  @override
  String get persistNo => 'No';

  @override
  String get persistAuto => 'Auto (tmux, otherwise screen, otherwise zellij)';

  @override
  String get persistTitle => 'Persistent session on the server';

  @override
  String get sessionName => 'Session name';

  @override
  String get persistHelpOff =>
      'With a persistent session, your programs keep running on the server when the connection is lost, and the session can be resumed: the application reconnects by itself and you get your screen back.';

  @override
  String persistHelpOn(String name, String autoNote) {
    return 'Each terminal to this host has its own session on the server: “$name-1”, “$name-2”… (the first free number), created if it does not exist (the startup command is only run when it is created). Connection lost: automatic reconnection, up to 8 attempts over 4 minutes. A closed terminal leaves its session on the server: the next terminal finds it again. ${autoNote}To leave without closing the session: detach (tmux: Ctrl-b d, screen: Ctrl-a d, zellij: Ctrl-o d).';
  }

  @override
  String get persistAutoNote =>
      'Auto takes the first tool installed on the server; if there is none, a normal shell.';

  @override
  String fillIn(String fields) {
    return 'To fill in: $fields';
  }

  @override
  String fillInSaved(String fields) {
    return 'To fill in (saved settings): $fields';
  }

  @override
  String get openSavedTip =>
      'Opens the terminal with the saved settings; your changes stay in the form';

  @override
  String get openWithoutSave => 'Open a terminal without saving';

  @override
  String get openTerminal => 'Open a terminal';

  @override
  String get newHostTitle => 'New host';

  @override
  String get unsavedBanner => '● Unsaved changes';

  @override
  String get cancelChangesTip =>
      'Discard changes: the form goes back to the saved settings';

  @override
  String fillBeforeSave(String fields) {
    return 'To fill in before saving: $fields';
  }

  @override
  String get displayName => 'Display name';

  @override
  String get hostField => 'Host (name or IPv4 / IPv6 address)';

  @override
  String get userField => 'User';

  @override
  String get authTitle => 'Authentication';

  @override
  String get authInherit => 'Default';

  @override
  String get authKey => 'SSH key';

  @override
  String get authPassword => 'Password';

  @override
  String authDefaultKeysDir(String dir) {
    return 'Keys in $dir';
  }

  @override
  String get privateKey => 'Private key';

  @override
  String passphraseLabel(String store) {
    return 'Passphrase (kept in the $store; empty: asked for if the key has one)';
  }

  @override
  String passwordLabel(String store) {
    return 'Password (kept in the $store; empty: asked for at each connection)';
  }

  @override
  String get noPublicKey => 'no public key (.pub) next to it';

  @override
  String get copyPublicKey => 'Copy the public key';

  @override
  String get publicKeyCopied => 'Public key copied';

  @override
  String get generateKey => 'Generate a new key';

  @override
  String inheritText(String value) {
    return 'Default authentication, set in Settings: $value.';
  }

  @override
  String defaultAuthKey(String path) {
    return 'key $path';
  }

  @override
  String defaultAuthStdDir(String dir) {
    return 'standard keys in $dir (id_ed25519, id_ecdsa, id_rsa)';
  }

  @override
  String triesKeys(String path) {
    return 'Tries $path, id_ecdsa, then id_rsa.';
  }

  @override
  String get fingerprintLabel => 'Server fingerprint:';

  @override
  String get fingerprintNone => 'saved at the first connection';

  @override
  String fingerprintSeen(String date) {
    return '· seen on $date';
  }

  @override
  String get forwardsTitle =>
      'Forwardings of this host (inside the SSH session)';

  @override
  String get forwardsNone =>
      'None. Local (-L): a port on this machine to an address seen from the server; remote (-R): a port on the server to this machine.';

  @override
  String get startupCommand => 'Startup command';

  @override
  String get jumpHost => 'Jump host (ProxyJump)';

  @override
  String get keepalive => 'Keepalive (seconds, 0: none)';

  @override
  String get themeAndFont => 'Terminal theme and font';

  @override
  String get themeNight => 'Night';

  @override
  String get themeLight => 'Light';

  @override
  String themeOption(String theme, int size) {
    return '$theme, $size pt';
  }

  @override
  String get fwdLocal => 'Local -L';

  @override
  String get fwdRemote => 'Remote -R';

  @override
  String get portHint => 'port';

  @override
  String get destHostHint => 'destination host';

  @override
  String get hostOnlyProblem =>
      'The host only: the port goes in the field on the right';

  @override
  String get removeForward => 'Delete the forwarding';

  @override
  String get missName => 'the display name';

  @override
  String get missHost => 'the host';

  @override
  String get missPort => 'a valid port';

  @override
  String get missUser => 'the user';

  @override
  String get missKey => 'the private key';

  @override
  String get missForwards =>
      'the forwardings (ports from 1 to 65535, destination host)';

  @override
  String get cardAccountTitle => 'VPN-over-DNS account';

  @override
  String get apiTokenCreated => 'API token (created on the portal)';

  @override
  String get saveToken => 'Save the token';

  @override
  String allowedPorts(String ports) {
    return 'Allowed ports: $ports';
  }

  @override
  String get anonymousMode => 'Anonymous mode (ssh only, 2-minute sessions)';

  @override
  String get tokenRemoved => 'Token deleted';

  @override
  String tokenSaved(String store) {
    return 'Token saved in the $store';
  }

  @override
  String get cardResolver => 'DNS resolver';

  @override
  String get resolverNote =>
      'The resolver has the greatest effect on throughput.';

  @override
  String get measuring => 'Measuring…';

  @override
  String get measureAll => 'Measure all';

  @override
  String get enterResolverIp =>
      'Enter the resolver’s IP address, then press Enter';

  @override
  String get invalidIp => 'Invalid IP address';

  @override
  String resolverUsed(String ip) {
    return 'Resolver $ip in use';
  }

  @override
  String resolverSystem(String addr) {
    return 'System ($addr)';
  }

  @override
  String get notFoundLower => 'not found';

  @override
  String get resolverCustom => 'Custom';

  @override
  String get customHint => 'resolver IP address, then Enter';

  @override
  String get fasterResolver => 'A faster resolver';

  @override
  String fasterBody(String best, int ms, String current, String status) {
    return '$best answers in $ms ms on average.\nThe one you are using, $current, $status.\n\nChanging reopens the current session.';
  }

  @override
  String get notMeasured => 'has not been measured';

  @override
  String answersIn(int ms) {
    return 'answers in $ms ms';
  }

  @override
  String get answersBadly => 'does not answer correctly';

  @override
  String staySame(String name) {
    return 'Stay on $name';
  }

  @override
  String switchTo(String name) {
    return 'Switch to $name';
  }

  @override
  String systemNamed(String addr) {
    return 'system ($addr)';
  }

  @override
  String get noReplyFilter => 'no answer (is the tunnel being filtered?)';

  @override
  String lossSuffix(int loss) {
    return ' · $loss % lost';
  }

  @override
  String get cardSshAuth => 'Default SSH authentication';

  @override
  String get sshAuthNote =>
      'Used by hosts set to “Default” (the choice for new hosts).';

  @override
  String get cardApplication => 'Application';

  @override
  String get launchAtLogin =>
      'Launch at login (hidden window, tunnels listening)';

  @override
  String get stayMenuBar => 'Stay in the menu bar when the window is closed';

  @override
  String get stayTray =>
      'Stay in the notification area when the window is closed';

  @override
  String get autoReconnect =>
      'Reconnect automatically if the session drops during a connection';

  @override
  String get notifyOnDrop => 'Notify when a tunnel or the session drops';

  @override
  String get cardAdvanced => 'Advanced';

  @override
  String get parallel => 'In parallel';

  @override
  String get maxRate => 'Max queries/s';

  @override
  String get closeAfter => 'Close the session after (min without a connection)';

  @override
  String get verboseLog => 'Verbose log';

  @override
  String get advancedNote =>
      'Above 400 queries per second, public resolvers throttle the server’s address. The encoding applies immediately (the session is reopened); the other settings apply at the next session.';

  @override
  String get resolverSystemName => 'System';

  @override
  String get copiedClipboard => 'Copied to the clipboard';

  @override
  String get resume => 'Resume';

  @override
  String get reconnectPersistTip => 'Reconnect and get the session back';

  @override
  String get reconnectTip => 'Reconnect';

  @override
  String detachedTitle(String name) {
    return 'Session “$name” detached';
  }

  @override
  String detachedBody(String host) {
    return 'It keeps running on $host and can be resumed where you left off.';
  }

  @override
  String get resumeSession => 'Resume the session';

  @override
  String get statusConnectingDirect => 'direct connection…';

  @override
  String get statusConnectingDns => 'connecting through the DNS tunnel…';

  @override
  String get statusViaDirect => 'direct SSH, no DNS';

  @override
  String get statusViaDns => 'through the DNS tunnel';

  @override
  String statusFingerprint(String via) {
    return '$via · fingerprint verified';
  }

  @override
  String statusPersistent(String name) {
    return 'persistent session “$name”';
  }

  @override
  String statusAnonCut(String time) {
    return 'anonymous connection cut off in $time';
  }

  @override
  String get statusEnded => 'session ended';

  @override
  String statusDetached(String name) {
    return 'session “$name” detached';
  }

  @override
  String get statusOnServer => 'it keeps running on the server';

  @override
  String get statusFailed => 'connection failed';

  @override
  String get closeSshTip => 'Close the SSH session';

  @override
  String endSessionTitle(String name) {
    return 'End the session “$name”?';
  }

  @override
  String endSessionBody(String host) {
    return 'The programs running in this session on $host will be stopped.';
  }

  @override
  String get endSessionNotConnected =>
      'The tab is not connected: a connection will be reopened to do this (password or passphrase requested if not saved). If it fails, the tab is closed anyway and the session may remain on the server.';

  @override
  String get endButton => 'End';

  @override
  String get detachButton => 'Detach';

  @override
  String get detachTip =>
      'The tab stays; the session keeps running on the server and can be resumed';

  @override
  String endTip(String name) {
    return 'Stops the session “$name” on the server and closes the tab';
  }

  @override
  String get allTerminals => 'All terminals';

  @override
  String newTerminalTo(String host) {
    return 'New terminal to $host';
  }

  @override
  String fillInHosts(String fields) {
    return 'To fill in under SSH hosts: $fields';
  }

  @override
  String get newTerminal => 'New terminal';

  @override
  String hostIncomplete(String host) {
    return '$host (incomplete)';
  }

  @override
  String get noHostMenu => 'No host: add some under “SSH hosts”';

  @override
  String get noSession => 'No SSH session open';

  @override
  String get chooseHostDirect =>
      'Choose a host: direct SSH connection, without the DNS tunnel.';

  @override
  String get chooseHostDns =>
      'Choose a host: the connection goes through the DNS tunnel.';

  @override
  String get manageHosts => 'Manage hosts';

  @override
  String get prevTerminals => 'Previous terminals';

  @override
  String get nextTerminals => 'Next terminals';

  @override
  String get toAdd => 'to complete';

  @override
  String sayDetachedHost(String name, String host) {
    return 'Session “$name” detached: it keeps running on $host and can be resumed (Resume button).';
  }

  @override
  String sayDetached(String name) {
    return 'Session “$name” detached: it keeps running on the server and can be resumed (Resume button).';
  }

  @override
  String sayConnectingDns(String host, int port) {
    return 'Connecting to $host:$port through the DNS tunnel…';
  }

  @override
  String sayEstablished(String seconds) {
    return 'SSH session established in $seconds s';
  }

  @override
  String sayPersistent(String name, String tool) {
    return 'Persistent session “$name” ($tool): if the connection is lost, it keeps running on the server and will be resumed on reconnection.';
  }

  @override
  String sayAnonCut(String limit, String name, int seconds) {
    return '$limit. The session “$name” keeps running on the server: Resume reopens it (for $seconds s), your token removes the limit.';
  }

  @override
  String sayDisconnected(String name) {
    return 'Disconnected. The session “$name” keeps running on the server and can be resumed (Resume button).';
  }

  @override
  String get sayConnectionLost => 'Connection lost';

  @override
  String get sayEnded => 'Session ended.';

  @override
  String sayAnonLimit(String limit) {
    return '$limit. For connections with no limit, enter your token in Settings › VPN-over-DNS account and untick “Anonymous mode”.';
  }

  @override
  String sayFailed(String error) {
    return 'Failed: $error';
  }

  @override
  String sayJump(String host) {
    return 'Jumping through $host…';
  }

  @override
  String sayDirect(String host, int port) {
    return 'Direct connection to $host:$port (without the DNS tunnel)…';
  }

  @override
  String sayKeyMissing(String path) {
    return 'Key not found: $path';
  }

  @override
  String askPassword(String host) {
    return 'Password for $host';
  }

  @override
  String askPassphrase(String path) {
    return 'Passphrase for the key $path';
  }

  @override
  String sayKeyUnreadable(String path, String error) {
    return 'Key $path unreadable: $error';
  }

  @override
  String hostKeyChangedTitle(String host) {
    return 'The key of $host has changed!';
  }

  @override
  String hostKeyFirstTitle(String host) {
    return 'First connection to $host';
  }

  @override
  String get hostKeyChangedBody =>
      'The key presented differs from the one saved. This may be an attack (interception) or a reinstallation of the server.';

  @override
  String get hostKeyFirstBody =>
      'Check the fingerprint of the server key before accepting it:';

  @override
  String hostKeyStored(String fingerprint) {
    return 'Saved: $fingerprint';
  }

  @override
  String sayForwardLocal(int listen, String host, int port) {
    return 'Local forwarding 127.0.0.1:$listen → $host:$port';
  }

  @override
  String sayForwardRemoteRefused(int port) {
    return 'Remote forwarding of port $port refused by the server';
  }

  @override
  String sayForwardRemote(int listen, String host, int port) {
    return 'Remote forwarding server port $listen → $host:$port';
  }

  @override
  String sayForwardFailed(String type, int listen, String error) {
    return 'Forwarding $type $listen not possible: $error';
  }

  @override
  String sayGiveUp(String why, int tries, String name) {
    return '$why: giving up after $tries attempts. The session “$name” keeps running on the server and can be resumed (Resume button).';
  }

  @override
  String sayRetry(String why, int delay, int n, int total) {
    return '$why: reconnecting in $delay s (attempt $n/$total), the session keeps running on the server and will be resumed…';
  }

  @override
  String sayEnding(String name) {
    return 'Ending the session “$name” on the server…';
  }

  @override
  String sayEndingNew(String name) {
    return 'Ending the session “$name” on the server (new connection)…';
  }

  @override
  String askWhyEnd(String name) {
    return 'To end the session “$name” on the server, a connection is reopened.';
  }

  @override
  String logEndFailed(String name, String host, String error) {
    return 'The session “$name” on $host could not be ended ($error): the tab is closed, but it may keep running on the server (it will reappear detached at the next connection to this host).';
  }

  @override
  String sayRetryCancelled(String name) {
    return 'Reconnection cancelled. The session “$name” keeps running on the server and can be resumed (Resume button).';
  }

  @override
  String sayResuming(String name) {
    return 'Resuming the session “$name”…';
  }

  @override
  String get errTooManyJumps => 'too many jump hosts (ProxyJump)';

  @override
  String anonymousLimit(int seconds) {
    return 'In anonymous mode, each connection is cut by the server $seconds s after it opens';
  }

  @override
  String logServiceError(String error) {
    return 'Service: $error';
  }

  @override
  String logStarting(int n) {
    return 'Starting: $n tunnel(s) at launch';
  }

  @override
  String logCannotStart(String error) {
    return 'Unable to start the service: $error';
  }

  @override
  String logSettingsRefused(String error) {
    return 'Settings refused: $error';
  }

  @override
  String get logDirectOn =>
      'Direct SSH: new SSH connections go straight to the hosts, without the DNS tunnel';

  @override
  String get logDirectOff =>
      'SSH over DNS: new SSH connections go through the DNS tunnel';

  @override
  String get logTransportChanged =>
      'Resolver or encoding changed: the session is reopened with the new setting';

  @override
  String get errLocalPort => 'the local port could not be opened';

  @override
  String logProbe(String encoding, String size) {
    return 'Probing: $encoding $size selected';
  }

  @override
  String logOpening(String resolver) {
    return 'Opening the DNS session (resolver $resolver)…';
  }

  @override
  String logAnonOpened(int id, int seconds) {
    return 'Anonymous session $id opened: ssh only, $seconds s per connection';
  }

  @override
  String logOpened(int id, String ports) {
    return 'Session $id opened, allowed ports: $ports';
  }

  @override
  String get logClosedForChange =>
      'Session closed to change resolver or encoding: reopening';

  @override
  String logSessionFailed(String reason) {
    return 'Session failed: $reason';
  }

  @override
  String logSessionClosed(String reason) {
    return 'Session closed: $reason';
  }

  @override
  String get logAnonEnded =>
      'Anonymous session ended: maximum duration reached. Enter your token in Settings › VPN-over-DNS account for sessions with no limit.';

  @override
  String get notifAnonEndedTitle => 'Anonymous session ended';

  @override
  String get notifAnonEndedBody =>
      'Maximum duration of the anonymous session reached. With your token (Settings › VPN-over-DNS account), sessions have no limit.';

  @override
  String get notifDnsFailed => 'DNS connection failed';

  @override
  String get notifDnsClosed => 'DNS session closed';

  @override
  String get logReconnecting => 'Automatic reconnection…';

  @override
  String logServerMessage(String text) {
    return 'Message from the server: $text';
  }

  @override
  String get notifServerMessage => 'Message from the VPN-over-DNS server';

  @override
  String logTunnelListening(String name, String bind, int port, String target) {
    return 'Tunnel “$name” listening on $bind:$port → $target';
  }

  @override
  String logListenFailed(String bind, String error) {
    return 'Unable to listen on $bind: $error';
  }

  @override
  String get notifTunnelDown => 'Tunnel unavailable';

  @override
  String logStream(int stream, String target) {
    return 'Stream $stream connected to $target';
  }

  @override
  String logRefused(String target, String reason) {
    return 'Connection to $target refused by the server: $reason';
  }

  @override
  String get notifRefused => 'Connection refused';

  @override
  String logServiceStopped(String error) {
    return 'Service stopped: $error';
  }

  @override
  String keyExists(String path) {
    return '$path already exists: kept (not overwritten)';
  }

  @override
  String keygenFailed(String error) {
    return 'ssh-keygen failed: $error';
  }

  @override
  String keyCreated(String path) {
    return 'Key created: $path';
  }

  @override
  String logTray(String error) {
    return 'Menu bar icon unavailable: $error';
  }

  @override
  String get trayConnectedAnon => '● Connected · anonymous';

  @override
  String trayConnectedSession(String id) {
    return '● Connected · session $id';
  }

  @override
  String get trayConnecting => '◌ Connecting…';

  @override
  String get trayIdle => '○ Idle';

  @override
  String trayQuota(String used, String limit) {
    return 'Traffic this month: $used / $limit';
  }

  @override
  String get trayNoTunnel => 'No tunnel';

  @override
  String trayTunnelItem(String name, int port, String state) {
    return '$name · :$port – $state';
  }

  @override
  String get trayOpenWindow => 'Open window';

  @override
  String get trayQuit => 'Quit VPN-over-DNS';

  @override
  String get storeWindows => 'Credential Manager';

  @override
  String get storeMac => 'Keychain';

  @override
  String get storeOther => 'system keyring';

  @override
  String get persistToolsAuto => 'tmux, screen or zellij';

  @override
  String get shortcutCopy => 'Ctrl+Shift+C · Enter';

  @override
  String get shortcutPaste => 'Ctrl+Shift+V · Shift+Insert';
}

/// The translations for English, as used in Canada (`en_CA`).
class AppLocalizationsEnCa extends AppLocalizationsEn {
  AppLocalizationsEnCa() : super('en_CA');

  @override
  String get tabTerminal => 'Terminal';

  @override
  String get tabHosts => 'SSH hosts';

  @override
  String get tabTunnels => 'Tunnels';

  @override
  String get tabSettings => 'Settings';

  @override
  String get tabLog => 'Log';

  @override
  String get quotaReached => 'monthly quota reached';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get delete => 'Delete';

  @override
  String get edit => 'Edit';

  @override
  String get paste => 'Paste';

  @override
  String get copy => 'Copy';

  @override
  String get close => 'Close';

  @override
  String get ok => 'OK';

  @override
  String get accept => 'Accept';

  @override
  String get refuse => 'Decline';

  @override
  String get replaceKey => 'Replace key';

  @override
  String get none => 'None';

  @override
  String get requiredField => 'Required';

  @override
  String get portRange => 'Port from 1 to 65535';

  @override
  String get add => '+ Add';

  @override
  String get forget => 'Forget';

  @override
  String get port => 'Port';

  @override
  String get legendDown => 'received';

  @override
  String get legendUp => 'sent';

  @override
  String get stateConnected => 'Connected';

  @override
  String stateAnonPerConn(int seconds) {
    return 'anonymous · $seconds s per connection';
  }

  @override
  String stateAnonCut(String time) {
    return 'anonymous · cut-off $time';
  }

  @override
  String stateSession(String id, String duration) {
    return 'session $id ($duration)';
  }

  @override
  String get stateConnecting => 'Connecting…';

  @override
  String get stateProbing => 'probing the resolver';

  @override
  String get stateDirect => 'Direct SSH';

  @override
  String get stateDirectSub => 'no DNS tunnel · routed network';

  @override
  String get stateIdle => 'Idle';

  @override
  String get stateIdleSub => 'session opened at the first connection';

  @override
  String get connect => 'Connect';

  @override
  String get disconnect => 'Disconnect';

  @override
  String get directTipIdle =>
      'When the network is routed to the Internet: new SSH terminals connect directly to the hosts, without going through DNS (much faster). The tunnels in the Tunnels tab always go through DNS.';

  @override
  String get directTipBusy =>
      'Disconnect the DNS session first to switch to direct SSH';

  @override
  String get directLabel => 'Direct SSH, no DNS (routed network)';

  @override
  String get windowMinute => 'Last minute';

  @override
  String get windowHour => 'Last hour';

  @override
  String get windowDay => 'Last day';

  @override
  String get windowAll => 'Since launch';

  @override
  String get metricRtt => 'Round trip';

  @override
  String get metricLoss => 'Loss';

  @override
  String get metricQps => 'Queries/s';

  @override
  String get metricInFlight => 'In flight';

  @override
  String get metricEncoding => 'Encoding';

  @override
  String get metricResolver => 'Resolver';

  @override
  String get systemLower => 'system';

  @override
  String tunnelsSummary(int listening, String connections) {
    return '$listening listening · $connections';
  }

  @override
  String connectionsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n connections',
      one: '$n connection',
    );
    return '$_temp0';
  }

  @override
  String get noTunnelListening => 'No tunnel listening';

  @override
  String get listeningLower => 'listening';

  @override
  String get quotaMonth => 'Traffic this month';

  @override
  String get quotaNote =>
      'received + sent through the tunnel · reset on the 1st of the month';

  @override
  String get gaugeUnit => 'KBIT/S · RECEIVED';

  @override
  String gaugeSemantics(String down, String up) {
    return 'Rate: $down kbit/s received, $up kbit/s sent';
  }

  @override
  String peakRate(String rate) {
    return 'peak $rate kbit/s';
  }

  @override
  String get appStopped => 'application stopped';

  @override
  String bytesB(String v) {
    return '$v B';
  }

  @override
  String bytesK(String v) {
    return '$v KB';
  }

  @override
  String bytesM(String v) {
    return '$v MB';
  }

  @override
  String bytesG(String v) {
    return '$v GB';
  }

  @override
  String durHM(int h, int m) {
    return '$h h $m min';
  }

  @override
  String durM(int m) {
    return '$m min';
  }

  @override
  String durS(int s) {
    return '$s s';
  }

  @override
  String get encTitle => 'Encoding of DNS answers';

  @override
  String get encIntro =>
      'Data coming down from the server travels in DNS answers. The encoding says in what form. At each connection, the application tries from the most efficient to the most tolerant and keeps the first one that your resolver lets through intact.';

  @override
  String get encRowRaw => 'raw bytes: the fastest';

  @override
  String get encRowB64 => 'base64, if the resolver mangles non-printable bytes';

  @override
  String get encRowAaaa => 'IPv6 addresses, if TXT answers are filtered';

  @override
  String get encRowA => 'IPv4 addresses: works everywhere, the slowest';

  @override
  String get encType => 'Type';

  @override
  String get encThroughputHead => 'Throughput. ';

  @override
  String get encThroughputBody =>
      'The columns give the useful data per answer. Download throughput is roughly proportional to it: for the same number of queries, txt-raw is about 4.5 times faster than a. The upload direction (128 bytes per query) does not depend on the encoding.';

  @override
  String get enc1232Head => '1232 or 512. ';

  @override
  String get enc1232Body =>
      'Answer size that the path to you lets through: 1232 bytes with EDNS, 512 otherwise (about three times less throughput).';

  @override
  String get encForceHead => 'Forcing an encoding ';

  @override
  String get encForceBody =>
      '(Settings › Advanced) is only useful if “auto” chooses badly. An encoding too ambitious for the resolver causes losses, or no connection at all.';

  @override
  String get encNoSession =>
      'No session open: the encoding will be chosen at the next connection.';

  @override
  String get welcome => 'Welcome to VPN-over-DNS';

  @override
  String get welcomeSub =>
      'Your TCP connections go through DNS, where everything else is blocked.';

  @override
  String get cardAccount => 'With my account';

  @override
  String get cardAccountText =>
      'All your allowed ports, with no time limit. Create a token on the portal, then paste it here.';

  @override
  String get cardAnon => 'Anonymous trial';

  @override
  String get cardAnonText =>
      'No account: ssh (port 22) only, session cut after 2 minutes.';

  @override
  String get apiToken => 'API token';

  @override
  String get noTokenYet =>
      'No token yet? Sign in to the portal https://www.vpnoverdns.com with Google.';

  @override
  String get openPortal => 'Sign in or create an account';

  @override
  String get tokenRefusedTitle => 'Token refused';

  @override
  String get tokenRefused =>
      'This token is no longer valid: it was deleted, or your account was deleted. Create a new token on the portal and save it in Settings › VPN-over-DNS account, or switch to anonymous mode.';

  @override
  String get anonInfo =>
      'The anonymous trial opens a 2-minute session to port 22 of the machine of your choice. A free account removes these limits.';

  @override
  String get pathTest => 'DNS path test';

  @override
  String get inProgress => 'in progress…';

  @override
  String testResult(String resolver, int ms) {
    return 'resolver $resolver · $ms ms';
  }

  @override
  String get noAnswer => 'no answer';

  @override
  String get testingText =>
      'A few queries to the VPN-over-DNS server through your resolver…';

  @override
  String get testOkText => 'The server answers through your resolver.';

  @override
  String get testFailText =>
      'Your resolver does not relay the tunnel queries: choose another one in the settings.';

  @override
  String get continueButton => 'Continue';

  @override
  String get tokenInvalid =>
      'Invalid token: it starts with vod3_ and comes from the portal';

  @override
  String get permanentTunnels => 'Permanent tunnels';

  @override
  String get tunnelsIntro =>
      'Tunnels set to “at launch” listen as soon as the application starts. The DNS session is only opened at the first local connection, then closed after a few minutes without a connection.';

  @override
  String get newTunnelButton => '+ New tunnel';

  @override
  String get noTunnelExample =>
      'No tunnel. Example: local port 2222 to mon-serveur.example.com:22.';

  @override
  String portsRefused(String name, String ports, int port) {
    return '“$name”: your account only allows ports $ports (port $port will be refused). Ports are set on the portal.';
  }

  @override
  String get colName => 'Name';

  @override
  String get colLocal => 'Local listener';

  @override
  String get colDest => 'Destination';

  @override
  String get colAuto => 'At launch';

  @override
  String get colState => 'State';

  @override
  String get colTraffic => 'Traffic';

  @override
  String get stoppedLower => 'stopped';

  @override
  String get portBusy => 'local port in use';

  @override
  String get errorLower => 'error';

  @override
  String cutSuffix(String time) {
    return ' · cut-off $time';
  }

  @override
  String get deleteTunnelTitle => 'Delete the tunnel?';

  @override
  String deleteTunnelBody(String name) {
    return '“$name” will no longer be listening.';
  }

  @override
  String get newTunnelTitle => 'New tunnel';

  @override
  String get editTunnelTitle => 'Edit tunnel';

  @override
  String get tunnelNameHint => 'Home SSH';

  @override
  String get bindAddress => 'Listening address';

  @override
  String get localPort => 'Local port';

  @override
  String get bindHelp =>
      '127.0.0.1: this machine only; 0.0.0.0: the whole local network.';

  @override
  String get destination => 'Destination (name or address)';

  @override
  String get listenAtStart => 'Listen when the application starts';

  @override
  String get nameDestRequired => 'Name and destination required';

  @override
  String get portsBetween => 'Ports between 1 and 65535';

  @override
  String get copyForSupport => 'Copy for support';

  @override
  String get logCopied => 'Log copied';

  @override
  String get searchLabel => 'Search';

  @override
  String get searchHint => 'name, address…';

  @override
  String get unnamed => '(unnamed)';

  @override
  String get unsavedChanges => 'Unsaved changes';

  @override
  String get duplicateTip => 'Duplicate the host (name followed by #1, #2…)';

  @override
  String get deleteHostTip => 'Delete the host';

  @override
  String get newHostButton => '+ New host';

  @override
  String importTip(String path) {
    return 'Imports the hosts from $path';
  }

  @override
  String importButton(String path) {
    return 'Import $path';
  }

  @override
  String emptyHosts(String path) {
    return 'Add a host, or import your $path.';
  }

  @override
  String get hostBase => 'Host';

  @override
  String get deleteHostTitle => 'Delete the host?';

  @override
  String deleteHostBody(String name) {
    return '“$name” and its saved secrets will be deleted.';
  }

  @override
  String importNotFound(String path) {
    return '$path not found';
  }

  @override
  String importedHosts(int n, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n hosts imported from $path',
      one: '$n host imported from $path',
    );
    return '$_temp0';
  }

  @override
  String get persistNo => 'No';

  @override
  String get persistAuto => 'Auto (tmux, otherwise screen, otherwise zellij)';

  @override
  String get persistTitle => 'Persistent session on the server';

  @override
  String get sessionName => 'Session name';

  @override
  String get persistHelpOff =>
      'With a persistent session, your programs keep running on the server when the connection is lost, and the session can be resumed: the application reconnects by itself and you get your screen back.';

  @override
  String persistHelpOn(String name, String autoNote) {
    return 'Each terminal to this host has its own session on the server: “$name-1”, “$name-2”… (the first free number), created if it does not exist (the startup command is only run when it is created). Connection lost: automatic reconnection, up to 8 attempts over 4 minutes. A closed terminal leaves its session on the server: the next terminal finds it again. ${autoNote}To leave without closing the session: detach (tmux: Ctrl-b d, screen: Ctrl-a d, zellij: Ctrl-o d).';
  }

  @override
  String get persistAutoNote =>
      'Auto takes the first tool installed on the server; if there is none, a normal shell.';

  @override
  String fillIn(String fields) {
    return 'To fill in: $fields';
  }

  @override
  String fillInSaved(String fields) {
    return 'To fill in (saved settings): $fields';
  }

  @override
  String get openSavedTip =>
      'Opens the terminal with the saved settings; your changes stay in the form';

  @override
  String get openWithoutSave => 'Open a terminal without saving';

  @override
  String get openTerminal => 'Open a terminal';

  @override
  String get newHostTitle => 'New host';

  @override
  String get unsavedBanner => '● Unsaved changes';

  @override
  String get cancelChangesTip =>
      'Discard changes: the form goes back to the saved settings';

  @override
  String fillBeforeSave(String fields) {
    return 'To fill in before saving: $fields';
  }

  @override
  String get displayName => 'Display name';

  @override
  String get hostField => 'Host (name or IPv4 / IPv6 address)';

  @override
  String get userField => 'User';

  @override
  String get authTitle => 'Authentication';

  @override
  String get authInherit => 'Default';

  @override
  String get authKey => 'SSH key';

  @override
  String get authPassword => 'Password';

  @override
  String authDefaultKeysDir(String dir) {
    return 'Keys in $dir';
  }

  @override
  String get privateKey => 'Private key';

  @override
  String passphraseLabel(String store) {
    return 'Passphrase (kept in the $store; empty: asked for if the key has one)';
  }

  @override
  String passwordLabel(String store) {
    return 'Password (kept in the $store; empty: asked for at each connection)';
  }

  @override
  String get noPublicKey => 'no public key (.pub) next to it';

  @override
  String get copyPublicKey => 'Copy the public key';

  @override
  String get publicKeyCopied => 'Public key copied';

  @override
  String get generateKey => 'Generate a new key';

  @override
  String inheritText(String value) {
    return 'Default authentication, set in Settings: $value.';
  }

  @override
  String defaultAuthKey(String path) {
    return 'key $path';
  }

  @override
  String defaultAuthStdDir(String dir) {
    return 'standard keys in $dir (id_ed25519, id_ecdsa, id_rsa)';
  }

  @override
  String triesKeys(String path) {
    return 'Tries $path, id_ecdsa, then id_rsa.';
  }

  @override
  String get fingerprintLabel => 'Server fingerprint:';

  @override
  String get fingerprintNone => 'saved at the first connection';

  @override
  String fingerprintSeen(String date) {
    return '· seen on $date';
  }

  @override
  String get forwardsTitle =>
      'Forwardings of this host (inside the SSH session)';

  @override
  String get forwardsNone =>
      'None. Local (-L): a port on this machine to an address seen from the server; remote (-R): a port on the server to this machine.';

  @override
  String get startupCommand => 'Startup command';

  @override
  String get jumpHost => 'Jump host (ProxyJump)';

  @override
  String get keepalive => 'Keepalive (seconds, 0: none)';

  @override
  String get themeAndFont => 'Terminal theme and font';

  @override
  String get themeNight => 'Night';

  @override
  String get themeLight => 'Light';

  @override
  String themeOption(String theme, int size) {
    return '$theme, $size pt';
  }

  @override
  String get fwdLocal => 'Local -L';

  @override
  String get fwdRemote => 'Remote -R';

  @override
  String get portHint => 'port';

  @override
  String get destHostHint => 'destination host';

  @override
  String get hostOnlyProblem =>
      'The host only: the port goes in the field on the right';

  @override
  String get removeForward => 'Delete the forwarding';

  @override
  String get missName => 'the display name';

  @override
  String get missHost => 'the host';

  @override
  String get missPort => 'a valid port';

  @override
  String get missUser => 'the user';

  @override
  String get missKey => 'the private key';

  @override
  String get missForwards =>
      'the forwardings (ports from 1 to 65535, destination host)';

  @override
  String get cardAccountTitle => 'VPN-over-DNS account';

  @override
  String get apiTokenCreated => 'API token (created on the portal)';

  @override
  String get saveToken => 'Save the token';

  @override
  String allowedPorts(String ports) {
    return 'Allowed ports: $ports';
  }

  @override
  String get anonymousMode => 'Anonymous mode (ssh only, 2-minute sessions)';

  @override
  String get tokenRemoved => 'Token deleted';

  @override
  String tokenSaved(String store) {
    return 'Token saved in the $store';
  }

  @override
  String get cardResolver => 'DNS resolver';

  @override
  String get resolverNote =>
      'The resolver has the greatest effect on throughput.';

  @override
  String get measuring => 'Measuring…';

  @override
  String get measureAll => 'Measure all';

  @override
  String get enterResolverIp =>
      'Enter the resolver’s IP address, then press Enter';

  @override
  String get invalidIp => 'Invalid IP address';

  @override
  String resolverUsed(String ip) {
    return 'Resolver $ip in use';
  }

  @override
  String resolverSystem(String addr) {
    return 'System ($addr)';
  }

  @override
  String get notFoundLower => 'not found';

  @override
  String get resolverCustom => 'Custom';

  @override
  String get customHint => 'resolver IP address, then Enter';

  @override
  String get fasterResolver => 'A faster resolver';

  @override
  String fasterBody(String best, int ms, String current, String status) {
    return '$best answers in $ms ms on average.\nThe one you are using, $current, $status.\n\nChanging reopens the current session.';
  }

  @override
  String get notMeasured => 'has not been measured';

  @override
  String answersIn(int ms) {
    return 'answers in $ms ms';
  }

  @override
  String get answersBadly => 'does not answer correctly';

  @override
  String staySame(String name) {
    return 'Stay on $name';
  }

  @override
  String switchTo(String name) {
    return 'Switch to $name';
  }

  @override
  String systemNamed(String addr) {
    return 'system ($addr)';
  }

  @override
  String get noReplyFilter => 'no answer (is the tunnel being filtered?)';

  @override
  String lossSuffix(int loss) {
    return ' · $loss % lost';
  }

  @override
  String get cardSshAuth => 'Default SSH authentication';

  @override
  String get sshAuthNote =>
      'Used by hosts set to “Default” (the choice for new hosts).';

  @override
  String get cardApplication => 'Application';

  @override
  String get launchAtLogin =>
      'Launch at login (hidden window, tunnels listening)';

  @override
  String get stayMenuBar => 'Stay in the menu bar when the window is closed';

  @override
  String get stayTray =>
      'Stay in the notification area when the window is closed';

  @override
  String get autoReconnect =>
      'Reconnect automatically if the session drops during a connection';

  @override
  String get notifyOnDrop => 'Notify when a tunnel or the session drops';

  @override
  String get cardAdvanced => 'Advanced';

  @override
  String get parallel => 'In parallel';

  @override
  String get maxRate => 'Max queries/s';

  @override
  String get closeAfter => 'Close the session after (min without a connection)';

  @override
  String get verboseLog => 'Verbose log';

  @override
  String get advancedNote =>
      'Above 400 queries per second, public resolvers throttle the server’s address. The encoding applies immediately (the session is reopened); the other settings apply at the next session.';

  @override
  String get resolverSystemName => 'System';

  @override
  String get copiedClipboard => 'Copied to the clipboard';

  @override
  String get resume => 'Resume';

  @override
  String get reconnectPersistTip => 'Reconnect and get the session back';

  @override
  String get reconnectTip => 'Reconnect';

  @override
  String detachedTitle(String name) {
    return 'Session “$name” detached';
  }

  @override
  String detachedBody(String host) {
    return 'It keeps running on $host and can be resumed where you left off.';
  }

  @override
  String get resumeSession => 'Resume the session';

  @override
  String get statusConnectingDirect => 'direct connection…';

  @override
  String get statusConnectingDns => 'connecting through the DNS tunnel…';

  @override
  String get statusViaDirect => 'direct SSH, no DNS';

  @override
  String get statusViaDns => 'through the DNS tunnel';

  @override
  String statusFingerprint(String via) {
    return '$via · fingerprint verified';
  }

  @override
  String statusPersistent(String name) {
    return 'persistent session “$name”';
  }

  @override
  String statusAnonCut(String time) {
    return 'anonymous connection cut off in $time';
  }

  @override
  String get statusEnded => 'session ended';

  @override
  String statusDetached(String name) {
    return 'session “$name” detached';
  }

  @override
  String get statusOnServer => 'it keeps running on the server';

  @override
  String get statusFailed => 'connection failed';

  @override
  String get closeSshTip => 'Close the SSH session';

  @override
  String endSessionTitle(String name) {
    return 'End the session “$name”?';
  }

  @override
  String endSessionBody(String host) {
    return 'The programs running in this session on $host will be stopped.';
  }

  @override
  String get endSessionNotConnected =>
      'The tab is not connected: a connection will be reopened to do this (password or passphrase requested if not saved). If it fails, the tab is closed anyway and the session may remain on the server.';

  @override
  String get endButton => 'End';

  @override
  String get detachButton => 'Detach';

  @override
  String get detachTip =>
      'The tab stays; the session keeps running on the server and can be resumed';

  @override
  String endTip(String name) {
    return 'Stops the session “$name” on the server and closes the tab';
  }

  @override
  String get allTerminals => 'All terminals';

  @override
  String newTerminalTo(String host) {
    return 'New terminal to $host';
  }

  @override
  String fillInHosts(String fields) {
    return 'To fill in under SSH hosts: $fields';
  }

  @override
  String get newTerminal => 'New terminal';

  @override
  String hostIncomplete(String host) {
    return '$host (incomplete)';
  }

  @override
  String get noHostMenu => 'No host: add some under “SSH hosts”';

  @override
  String get noSession => 'No SSH session open';

  @override
  String get chooseHostDirect =>
      'Choose a host: direct SSH connection, without the DNS tunnel.';

  @override
  String get chooseHostDns =>
      'Choose a host: the connection goes through the DNS tunnel.';

  @override
  String get manageHosts => 'Manage hosts';

  @override
  String get prevTerminals => 'Previous terminals';

  @override
  String get nextTerminals => 'Next terminals';

  @override
  String get toAdd => 'to complete';

  @override
  String sayDetachedHost(String name, String host) {
    return 'Session “$name” detached: it keeps running on $host and can be resumed (Resume button).';
  }

  @override
  String sayDetached(String name) {
    return 'Session “$name” detached: it keeps running on the server and can be resumed (Resume button).';
  }

  @override
  String sayConnectingDns(String host, int port) {
    return 'Connecting to $host:$port through the DNS tunnel…';
  }

  @override
  String sayEstablished(String seconds) {
    return 'SSH session established in $seconds s';
  }

  @override
  String sayPersistent(String name, String tool) {
    return 'Persistent session “$name” ($tool): if the connection is lost, it keeps running on the server and will be resumed on reconnection.';
  }

  @override
  String sayAnonCut(String limit, String name, int seconds) {
    return '$limit. The session “$name” keeps running on the server: Resume reopens it (for $seconds s), your token removes the limit.';
  }

  @override
  String sayDisconnected(String name) {
    return 'Disconnected. The session “$name” keeps running on the server and can be resumed (Resume button).';
  }

  @override
  String get sayConnectionLost => 'Connection lost';

  @override
  String get sayEnded => 'Session ended.';

  @override
  String sayAnonLimit(String limit) {
    return '$limit. For connections with no limit, enter your token in Settings › VPN-over-DNS account and uncheck “Anonymous mode”.';
  }

  @override
  String sayFailed(String error) {
    return 'Failed: $error';
  }

  @override
  String sayJump(String host) {
    return 'Jumping through $host…';
  }

  @override
  String sayDirect(String host, int port) {
    return 'Direct connection to $host:$port (without the DNS tunnel)…';
  }

  @override
  String sayKeyMissing(String path) {
    return 'Key not found: $path';
  }

  @override
  String askPassword(String host) {
    return 'Password for $host';
  }

  @override
  String askPassphrase(String path) {
    return 'Passphrase for the key $path';
  }

  @override
  String sayKeyUnreadable(String path, String error) {
    return 'Key $path unreadable: $error';
  }

  @override
  String hostKeyChangedTitle(String host) {
    return 'The key of $host has changed!';
  }

  @override
  String hostKeyFirstTitle(String host) {
    return 'First connection to $host';
  }

  @override
  String get hostKeyChangedBody =>
      'The key presented differs from the one saved. This may be an attack (interception) or a reinstallation of the server.';

  @override
  String get hostKeyFirstBody =>
      'Check the fingerprint of the server key before accepting it:';

  @override
  String hostKeyStored(String fingerprint) {
    return 'Saved: $fingerprint';
  }

  @override
  String sayForwardLocal(int listen, String host, int port) {
    return 'Local forwarding 127.0.0.1:$listen → $host:$port';
  }

  @override
  String sayForwardRemoteRefused(int port) {
    return 'Remote forwarding of port $port refused by the server';
  }

  @override
  String sayForwardRemote(int listen, String host, int port) {
    return 'Remote forwarding server port $listen → $host:$port';
  }

  @override
  String sayForwardFailed(String type, int listen, String error) {
    return 'Forwarding $type $listen not possible: $error';
  }

  @override
  String sayGiveUp(String why, int tries, String name) {
    return '$why: giving up after $tries attempts. The session “$name” keeps running on the server and can be resumed (Resume button).';
  }

  @override
  String sayRetry(String why, int delay, int n, int total) {
    return '$why: reconnecting in $delay s (attempt $n/$total), the session keeps running on the server and will be resumed…';
  }

  @override
  String sayEnding(String name) {
    return 'Ending the session “$name” on the server…';
  }

  @override
  String sayEndingNew(String name) {
    return 'Ending the session “$name” on the server (new connection)…';
  }

  @override
  String askWhyEnd(String name) {
    return 'To end the session “$name” on the server, a connection is reopened.';
  }

  @override
  String logEndFailed(String name, String host, String error) {
    return 'The session “$name” on $host could not be ended ($error): the tab is closed, but it may keep running on the server (it will reappear detached at the next connection to this host).';
  }

  @override
  String sayRetryCancelled(String name) {
    return 'Reconnection cancelled. The session “$name” keeps running on the server and can be resumed (Resume button).';
  }

  @override
  String sayResuming(String name) {
    return 'Resuming the session “$name”…';
  }

  @override
  String get errTooManyJumps => 'too many jump hosts (ProxyJump)';

  @override
  String anonymousLimit(int seconds) {
    return 'In anonymous mode, each connection is cut by the server $seconds s after it opens';
  }

  @override
  String logServiceError(String error) {
    return 'Service: $error';
  }

  @override
  String logStarting(int n) {
    return 'Starting: $n tunnel(s) at launch';
  }

  @override
  String logCannotStart(String error) {
    return 'Unable to start the service: $error';
  }

  @override
  String logSettingsRefused(String error) {
    return 'Settings refused: $error';
  }

  @override
  String get logDirectOn =>
      'Direct SSH: new SSH connections go straight to the hosts, without the DNS tunnel';

  @override
  String get logDirectOff =>
      'SSH over DNS: new SSH connections go through the DNS tunnel';

  @override
  String get logTransportChanged =>
      'Resolver or encoding changed: the session is reopened with the new setting';

  @override
  String get errLocalPort => 'the local port could not be opened';

  @override
  String logProbe(String encoding, String size) {
    return 'Probing: $encoding $size selected';
  }

  @override
  String logOpening(String resolver) {
    return 'Opening the DNS session (resolver $resolver)…';
  }

  @override
  String logAnonOpened(int id, int seconds) {
    return 'Anonymous session $id opened: ssh only, $seconds s per connection';
  }

  @override
  String logOpened(int id, String ports) {
    return 'Session $id opened, allowed ports: $ports';
  }

  @override
  String get logClosedForChange =>
      'Session closed to change resolver or encoding: reopening';

  @override
  String logSessionFailed(String reason) {
    return 'Session failed: $reason';
  }

  @override
  String logSessionClosed(String reason) {
    return 'Session closed: $reason';
  }

  @override
  String get logAnonEnded =>
      'Anonymous session ended: maximum duration reached. Enter your token in Settings › VPN-over-DNS account for sessions with no limit.';

  @override
  String get notifAnonEndedTitle => 'Anonymous session ended';

  @override
  String get notifAnonEndedBody =>
      'Maximum duration of the anonymous session reached. With your token (Settings › VPN-over-DNS account), sessions have no limit.';

  @override
  String get notifDnsFailed => 'DNS connection failed';

  @override
  String get notifDnsClosed => 'DNS session closed';

  @override
  String get logReconnecting => 'Automatic reconnection…';

  @override
  String logServerMessage(String text) {
    return 'Message from the server: $text';
  }

  @override
  String get notifServerMessage => 'Message from the VPN-over-DNS server';

  @override
  String logTunnelListening(String name, String bind, int port, String target) {
    return 'Tunnel “$name” listening on $bind:$port → $target';
  }

  @override
  String logListenFailed(String bind, String error) {
    return 'Unable to listen on $bind: $error';
  }

  @override
  String get notifTunnelDown => 'Tunnel unavailable';

  @override
  String logStream(int stream, String target) {
    return 'Stream $stream connected to $target';
  }

  @override
  String logRefused(String target, String reason) {
    return 'Connection to $target refused by the server: $reason';
  }

  @override
  String get notifRefused => 'Connection refused';

  @override
  String logServiceStopped(String error) {
    return 'Service stopped: $error';
  }

  @override
  String keyExists(String path) {
    return '$path already exists: kept (not overwritten)';
  }

  @override
  String keygenFailed(String error) {
    return 'ssh-keygen failed: $error';
  }

  @override
  String keyCreated(String path) {
    return 'Key created: $path';
  }

  @override
  String logTray(String error) {
    return 'Menu bar icon unavailable: $error';
  }

  @override
  String get trayConnectedAnon => '● Connected · anonymous';

  @override
  String trayConnectedSession(String id) {
    return '● Connected · session $id';
  }

  @override
  String get trayConnecting => '◌ Connecting…';

  @override
  String get trayIdle => '○ Idle';

  @override
  String trayQuota(String used, String limit) {
    return 'Traffic this month: $used / $limit';
  }

  @override
  String get trayNoTunnel => 'No tunnel';

  @override
  String trayTunnelItem(String name, int port, String state) {
    return '$name · :$port – $state';
  }

  @override
  String get trayOpenWindow => 'Open window';

  @override
  String get trayQuit => 'Quit VPN-over-DNS';

  @override
  String get storeWindows => 'Credential Manager';

  @override
  String get storeMac => 'Keychain';

  @override
  String get storeOther => 'system keyring';

  @override
  String get persistToolsAuto => 'tmux, screen or zellij';

  @override
  String get shortcutCopy => 'Ctrl+Shift+C · Enter';

  @override
  String get shortcutPaste => 'Ctrl+Shift+V · Shift+Insert';
}

/// The translations for English, as used in the United Kingdom (`en_GB`).
class AppLocalizationsEnGb extends AppLocalizationsEn {
  AppLocalizationsEnGb() : super('en_GB');

  @override
  String get tabTerminal => 'Terminal';

  @override
  String get tabHosts => 'SSH hosts';

  @override
  String get tabTunnels => 'Tunnels';

  @override
  String get tabSettings => 'Settings';

  @override
  String get tabLog => 'Log';

  @override
  String get quotaReached => 'monthly quota reached';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get delete => 'Delete';

  @override
  String get edit => 'Edit';

  @override
  String get paste => 'Paste';

  @override
  String get copy => 'Copy';

  @override
  String get close => 'Close';

  @override
  String get ok => 'OK';

  @override
  String get accept => 'Accept';

  @override
  String get refuse => 'Decline';

  @override
  String get replaceKey => 'Replace key';

  @override
  String get none => 'None';

  @override
  String get requiredField => 'Required';

  @override
  String get portRange => 'Port from 1 to 65535';

  @override
  String get add => '+ Add';

  @override
  String get forget => 'Forget';

  @override
  String get port => 'Port';

  @override
  String get legendDown => 'received';

  @override
  String get legendUp => 'sent';

  @override
  String get stateConnected => 'Connected';

  @override
  String stateAnonPerConn(int seconds) {
    return 'anonymous · $seconds s per connection';
  }

  @override
  String stateAnonCut(String time) {
    return 'anonymous · cut-off $time';
  }

  @override
  String stateSession(String id, String duration) {
    return 'session $id ($duration)';
  }

  @override
  String get stateConnecting => 'Connecting…';

  @override
  String get stateProbing => 'probing the resolver';

  @override
  String get stateDirect => 'Direct SSH';

  @override
  String get stateDirectSub => 'no DNS tunnel · routed network';

  @override
  String get stateIdle => 'Idle';

  @override
  String get stateIdleSub => 'session opened at the first connection';

  @override
  String get connect => 'Connect';

  @override
  String get disconnect => 'Disconnect';

  @override
  String get directTipIdle =>
      'When the network is routed to the Internet: new SSH terminals connect directly to the hosts, without going through DNS (much faster). The tunnels in the Tunnels tab always go through DNS.';

  @override
  String get directTipBusy =>
      'Disconnect the DNS session first to switch to direct SSH';

  @override
  String get directLabel => 'Direct SSH, no DNS (routed network)';

  @override
  String get windowMinute => 'Last minute';

  @override
  String get windowHour => 'Last hour';

  @override
  String get windowDay => 'Last day';

  @override
  String get windowAll => 'Since launch';

  @override
  String get metricRtt => 'Round trip';

  @override
  String get metricLoss => 'Loss';

  @override
  String get metricQps => 'Queries/s';

  @override
  String get metricInFlight => 'In flight';

  @override
  String get metricEncoding => 'Encoding';

  @override
  String get metricResolver => 'Resolver';

  @override
  String get systemLower => 'system';

  @override
  String tunnelsSummary(int listening, String connections) {
    return '$listening listening · $connections';
  }

  @override
  String connectionsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n connections',
      one: '$n connection',
    );
    return '$_temp0';
  }

  @override
  String get noTunnelListening => 'No tunnel listening';

  @override
  String get listeningLower => 'listening';

  @override
  String get quotaMonth => 'Traffic this month';

  @override
  String get quotaNote =>
      'received + sent through the tunnel · reset on the 1st of the month';

  @override
  String get gaugeUnit => 'KBIT/S · RECEIVED';

  @override
  String gaugeSemantics(String down, String up) {
    return 'Rate: $down kbit/s received, $up kbit/s sent';
  }

  @override
  String peakRate(String rate) {
    return 'peak $rate kbit/s';
  }

  @override
  String get appStopped => 'application stopped';

  @override
  String bytesB(String v) {
    return '$v B';
  }

  @override
  String bytesK(String v) {
    return '$v KB';
  }

  @override
  String bytesM(String v) {
    return '$v MB';
  }

  @override
  String bytesG(String v) {
    return '$v GB';
  }

  @override
  String durHM(int h, int m) {
    return '$h h $m min';
  }

  @override
  String durM(int m) {
    return '$m min';
  }

  @override
  String durS(int s) {
    return '$s s';
  }

  @override
  String get encTitle => 'Encoding of DNS answers';

  @override
  String get encIntro =>
      'Data coming down from the server travels in DNS answers. The encoding says in what form. At each connection, the application tries from the most efficient to the most tolerant and keeps the first one that your resolver lets through intact.';

  @override
  String get encRowRaw => 'raw bytes: the fastest';

  @override
  String get encRowB64 => 'base64, if the resolver mangles non-printable bytes';

  @override
  String get encRowAaaa => 'IPv6 addresses, if TXT answers are filtered';

  @override
  String get encRowA => 'IPv4 addresses: works everywhere, the slowest';

  @override
  String get encType => 'Type';

  @override
  String get encThroughputHead => 'Throughput. ';

  @override
  String get encThroughputBody =>
      'The columns give the useful data per answer. Download throughput is roughly proportional to it: for the same number of queries, txt-raw is about 4.5 times faster than a. The upload direction (128 bytes per query) does not depend on the encoding.';

  @override
  String get enc1232Head => '1232 or 512. ';

  @override
  String get enc1232Body =>
      'Answer size that the path to you lets through: 1232 bytes with EDNS, 512 otherwise (about three times less throughput).';

  @override
  String get encForceHead => 'Forcing an encoding ';

  @override
  String get encForceBody =>
      '(Settings › Advanced) is only useful if “auto” chooses badly. An encoding too ambitious for the resolver causes losses, or no connection at all.';

  @override
  String get encNoSession =>
      'No session open: the encoding will be chosen at the next connection.';

  @override
  String get welcome => 'Welcome to VPN-over-DNS';

  @override
  String get welcomeSub =>
      'Your TCP connections go through DNS, where everything else is blocked.';

  @override
  String get cardAccount => 'With my account';

  @override
  String get cardAccountText =>
      'All your allowed ports, with no time limit. Create a token on the portal, then paste it here.';

  @override
  String get cardAnon => 'Anonymous trial';

  @override
  String get cardAnonText =>
      'No account: ssh (port 22) only, session cut after 2 minutes.';

  @override
  String get apiToken => 'API token';

  @override
  String get noTokenYet =>
      'No token yet? Sign in to the portal https://www.vpnoverdns.com with Google.';

  @override
  String get openPortal => 'Sign in or create an account';

  @override
  String get tokenRefusedTitle => 'Token refused';

  @override
  String get tokenRefused =>
      'This token is no longer valid: it was deleted, or your account was deleted. Create a new token on the portal and save it in Settings › VPN-over-DNS account, or switch to anonymous mode.';

  @override
  String get anonInfo =>
      'The anonymous trial opens a 2-minute session to port 22 of the machine of your choice. A free account removes these limits.';

  @override
  String get pathTest => 'DNS path test';

  @override
  String get inProgress => 'in progress…';

  @override
  String testResult(String resolver, int ms) {
    return 'resolver $resolver · $ms ms';
  }

  @override
  String get noAnswer => 'no answer';

  @override
  String get testingText =>
      'A few queries to the VPN-over-DNS server through your resolver…';

  @override
  String get testOkText => 'The server answers through your resolver.';

  @override
  String get testFailText =>
      'Your resolver does not relay the tunnel queries: choose another one in the settings.';

  @override
  String get continueButton => 'Continue';

  @override
  String get tokenInvalid =>
      'Invalid token: it starts with vod3_ and comes from the portal';

  @override
  String get permanentTunnels => 'Permanent tunnels';

  @override
  String get tunnelsIntro =>
      'Tunnels set to “at launch” listen as soon as the application starts. The DNS session is only opened at the first local connection, then closed after a few minutes without a connection.';

  @override
  String get newTunnelButton => '+ New tunnel';

  @override
  String get noTunnelExample =>
      'No tunnel. Example: local port 2222 to mon-serveur.example.com:22.';

  @override
  String portsRefused(String name, String ports, int port) {
    return '“$name”: your account only allows ports $ports (port $port will be refused). Ports are set on the portal.';
  }

  @override
  String get colName => 'Name';

  @override
  String get colLocal => 'Local listener';

  @override
  String get colDest => 'Destination';

  @override
  String get colAuto => 'At launch';

  @override
  String get colState => 'State';

  @override
  String get colTraffic => 'Traffic';

  @override
  String get stoppedLower => 'stopped';

  @override
  String get portBusy => 'local port in use';

  @override
  String get errorLower => 'error';

  @override
  String cutSuffix(String time) {
    return ' · cut-off $time';
  }

  @override
  String get deleteTunnelTitle => 'Delete the tunnel?';

  @override
  String deleteTunnelBody(String name) {
    return '“$name” will no longer be listening.';
  }

  @override
  String get newTunnelTitle => 'New tunnel';

  @override
  String get editTunnelTitle => 'Edit tunnel';

  @override
  String get tunnelNameHint => 'Home SSH';

  @override
  String get bindAddress => 'Listening address';

  @override
  String get localPort => 'Local port';

  @override
  String get bindHelp =>
      '127.0.0.1: this machine only; 0.0.0.0: the whole local network.';

  @override
  String get destination => 'Destination (name or address)';

  @override
  String get listenAtStart => 'Listen when the application starts';

  @override
  String get nameDestRequired => 'Name and destination required';

  @override
  String get portsBetween => 'Ports between 1 and 65535';

  @override
  String get copyForSupport => 'Copy for support';

  @override
  String get logCopied => 'Log copied';

  @override
  String get searchLabel => 'Search';

  @override
  String get searchHint => 'name, address…';

  @override
  String get unnamed => '(unnamed)';

  @override
  String get unsavedChanges => 'Unsaved changes';

  @override
  String get duplicateTip => 'Duplicate the host (name followed by #1, #2…)';

  @override
  String get deleteHostTip => 'Delete the host';

  @override
  String get newHostButton => '+ New host';

  @override
  String importTip(String path) {
    return 'Imports the hosts from $path';
  }

  @override
  String importButton(String path) {
    return 'Import $path';
  }

  @override
  String emptyHosts(String path) {
    return 'Add a host, or import your $path.';
  }

  @override
  String get hostBase => 'Host';

  @override
  String get deleteHostTitle => 'Delete the host?';

  @override
  String deleteHostBody(String name) {
    return '“$name” and its saved secrets will be deleted.';
  }

  @override
  String importNotFound(String path) {
    return '$path not found';
  }

  @override
  String importedHosts(int n, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n hosts imported from $path',
      one: '$n host imported from $path',
    );
    return '$_temp0';
  }

  @override
  String get persistNo => 'No';

  @override
  String get persistAuto => 'Auto (tmux, otherwise screen, otherwise zellij)';

  @override
  String get persistTitle => 'Persistent session on the server';

  @override
  String get sessionName => 'Session name';

  @override
  String get persistHelpOff =>
      'With a persistent session, your programs keep running on the server when the connection is lost, and the session can be resumed: the application reconnects by itself and you get your screen back.';

  @override
  String persistHelpOn(String name, String autoNote) {
    return 'Each terminal to this host has its own session on the server: “$name-1”, “$name-2”… (the first free number), created if it does not exist (the startup command is only run when it is created). Connection lost: automatic reconnection, up to 8 attempts over 4 minutes. A closed terminal leaves its session on the server: the next terminal finds it again. ${autoNote}To leave without closing the session: detach (tmux: Ctrl-b d, screen: Ctrl-a d, zellij: Ctrl-o d).';
  }

  @override
  String get persistAutoNote =>
      'Auto takes the first tool installed on the server; if there is none, a normal shell.';

  @override
  String fillIn(String fields) {
    return 'To fill in: $fields';
  }

  @override
  String fillInSaved(String fields) {
    return 'To fill in (saved settings): $fields';
  }

  @override
  String get openSavedTip =>
      'Opens the terminal with the saved settings; your changes stay in the form';

  @override
  String get openWithoutSave => 'Open a terminal without saving';

  @override
  String get openTerminal => 'Open a terminal';

  @override
  String get newHostTitle => 'New host';

  @override
  String get unsavedBanner => '● Unsaved changes';

  @override
  String get cancelChangesTip =>
      'Discard changes: the form goes back to the saved settings';

  @override
  String fillBeforeSave(String fields) {
    return 'To fill in before saving: $fields';
  }

  @override
  String get displayName => 'Display name';

  @override
  String get hostField => 'Host (name or IPv4 / IPv6 address)';

  @override
  String get userField => 'User';

  @override
  String get authTitle => 'Authentication';

  @override
  String get authInherit => 'Default';

  @override
  String get authKey => 'SSH key';

  @override
  String get authPassword => 'Password';

  @override
  String authDefaultKeysDir(String dir) {
    return 'Keys in $dir';
  }

  @override
  String get privateKey => 'Private key';

  @override
  String passphraseLabel(String store) {
    return 'Passphrase (kept in the $store; empty: asked for if the key has one)';
  }

  @override
  String passwordLabel(String store) {
    return 'Password (kept in the $store; empty: asked for at each connection)';
  }

  @override
  String get noPublicKey => 'no public key (.pub) next to it';

  @override
  String get copyPublicKey => 'Copy the public key';

  @override
  String get publicKeyCopied => 'Public key copied';

  @override
  String get generateKey => 'Generate a new key';

  @override
  String inheritText(String value) {
    return 'Default authentication, set in Settings: $value.';
  }

  @override
  String defaultAuthKey(String path) {
    return 'key $path';
  }

  @override
  String defaultAuthStdDir(String dir) {
    return 'standard keys in $dir (id_ed25519, id_ecdsa, id_rsa)';
  }

  @override
  String triesKeys(String path) {
    return 'Tries $path, id_ecdsa, then id_rsa.';
  }

  @override
  String get fingerprintLabel => 'Server fingerprint:';

  @override
  String get fingerprintNone => 'saved at the first connection';

  @override
  String fingerprintSeen(String date) {
    return '· seen on $date';
  }

  @override
  String get forwardsTitle =>
      'Forwardings of this host (inside the SSH session)';

  @override
  String get forwardsNone =>
      'None. Local (-L): a port on this machine to an address seen from the server; remote (-R): a port on the server to this machine.';

  @override
  String get startupCommand => 'Startup command';

  @override
  String get jumpHost => 'Jump host (ProxyJump)';

  @override
  String get keepalive => 'Keepalive (seconds, 0: none)';

  @override
  String get themeAndFont => 'Terminal theme and font';

  @override
  String get themeNight => 'Night';

  @override
  String get themeLight => 'Light';

  @override
  String themeOption(String theme, int size) {
    return '$theme, $size pt';
  }

  @override
  String get fwdLocal => 'Local -L';

  @override
  String get fwdRemote => 'Remote -R';

  @override
  String get portHint => 'port';

  @override
  String get destHostHint => 'destination host';

  @override
  String get hostOnlyProblem =>
      'The host only: the port goes in the field on the right';

  @override
  String get removeForward => 'Delete the forwarding';

  @override
  String get missName => 'the display name';

  @override
  String get missHost => 'the host';

  @override
  String get missPort => 'a valid port';

  @override
  String get missUser => 'the user';

  @override
  String get missKey => 'the private key';

  @override
  String get missForwards =>
      'the forwardings (ports from 1 to 65535, destination host)';

  @override
  String get cardAccountTitle => 'VPN-over-DNS account';

  @override
  String get apiTokenCreated => 'API token (created on the portal)';

  @override
  String get saveToken => 'Save the token';

  @override
  String allowedPorts(String ports) {
    return 'Allowed ports: $ports';
  }

  @override
  String get anonymousMode => 'Anonymous mode (ssh only, 2-minute sessions)';

  @override
  String get tokenRemoved => 'Token deleted';

  @override
  String tokenSaved(String store) {
    return 'Token saved in the $store';
  }

  @override
  String get cardResolver => 'DNS resolver';

  @override
  String get resolverNote =>
      'The resolver has the greatest effect on throughput.';

  @override
  String get measuring => 'Measuring…';

  @override
  String get measureAll => 'Measure all';

  @override
  String get enterResolverIp =>
      'Enter the resolver’s IP address, then press Enter';

  @override
  String get invalidIp => 'Invalid IP address';

  @override
  String resolverUsed(String ip) {
    return 'Resolver $ip in use';
  }

  @override
  String resolverSystem(String addr) {
    return 'System ($addr)';
  }

  @override
  String get notFoundLower => 'not found';

  @override
  String get resolverCustom => 'Custom';

  @override
  String get customHint => 'resolver IP address, then Enter';

  @override
  String get fasterResolver => 'A faster resolver';

  @override
  String fasterBody(String best, int ms, String current, String status) {
    return '$best answers in $ms ms on average.\nThe one you are using, $current, $status.\n\nChanging reopens the current session.';
  }

  @override
  String get notMeasured => 'has not been measured';

  @override
  String answersIn(int ms) {
    return 'answers in $ms ms';
  }

  @override
  String get answersBadly => 'does not answer correctly';

  @override
  String staySame(String name) {
    return 'Stay on $name';
  }

  @override
  String switchTo(String name) {
    return 'Switch to $name';
  }

  @override
  String systemNamed(String addr) {
    return 'system ($addr)';
  }

  @override
  String get noReplyFilter => 'no answer (is the tunnel being filtered?)';

  @override
  String lossSuffix(int loss) {
    return ' · $loss % lost';
  }

  @override
  String get cardSshAuth => 'Default SSH authentication';

  @override
  String get sshAuthNote =>
      'Used by hosts set to “Default” (the choice for new hosts).';

  @override
  String get cardApplication => 'Application';

  @override
  String get launchAtLogin =>
      'Launch at login (hidden window, tunnels listening)';

  @override
  String get stayMenuBar => 'Stay in the menu bar when the window is closed';

  @override
  String get stayTray =>
      'Stay in the notification area when the window is closed';

  @override
  String get autoReconnect =>
      'Reconnect automatically if the session drops during a connection';

  @override
  String get notifyOnDrop => 'Notify when a tunnel or the session drops';

  @override
  String get cardAdvanced => 'Advanced';

  @override
  String get parallel => 'In parallel';

  @override
  String get maxRate => 'Max queries/s';

  @override
  String get closeAfter => 'Close the session after (min without a connection)';

  @override
  String get verboseLog => 'Verbose log';

  @override
  String get advancedNote =>
      'Above 400 queries per second, public resolvers throttle the server’s address. The encoding applies immediately (the session is reopened); the other settings apply at the next session.';

  @override
  String get resolverSystemName => 'System';

  @override
  String get copiedClipboard => 'Copied to the clipboard';

  @override
  String get resume => 'Resume';

  @override
  String get reconnectPersistTip => 'Reconnect and get the session back';

  @override
  String get reconnectTip => 'Reconnect';

  @override
  String detachedTitle(String name) {
    return 'Session “$name” detached';
  }

  @override
  String detachedBody(String host) {
    return 'It keeps running on $host and can be resumed where you left off.';
  }

  @override
  String get resumeSession => 'Resume the session';

  @override
  String get statusConnectingDirect => 'direct connection…';

  @override
  String get statusConnectingDns => 'connecting through the DNS tunnel…';

  @override
  String get statusViaDirect => 'direct SSH, no DNS';

  @override
  String get statusViaDns => 'through the DNS tunnel';

  @override
  String statusFingerprint(String via) {
    return '$via · fingerprint verified';
  }

  @override
  String statusPersistent(String name) {
    return 'persistent session “$name”';
  }

  @override
  String statusAnonCut(String time) {
    return 'anonymous connection cut off in $time';
  }

  @override
  String get statusEnded => 'session ended';

  @override
  String statusDetached(String name) {
    return 'session “$name” detached';
  }

  @override
  String get statusOnServer => 'it keeps running on the server';

  @override
  String get statusFailed => 'connection failed';

  @override
  String get closeSshTip => 'Close the SSH session';

  @override
  String endSessionTitle(String name) {
    return 'End the session “$name”?';
  }

  @override
  String endSessionBody(String host) {
    return 'The programs running in this session on $host will be stopped.';
  }

  @override
  String get endSessionNotConnected =>
      'The tab is not connected: a connection will be reopened to do this (password or passphrase requested if not saved). If it fails, the tab is closed anyway and the session may remain on the server.';

  @override
  String get endButton => 'End';

  @override
  String get detachButton => 'Detach';

  @override
  String get detachTip =>
      'The tab stays; the session keeps running on the server and can be resumed';

  @override
  String endTip(String name) {
    return 'Stops the session “$name” on the server and closes the tab';
  }

  @override
  String get allTerminals => 'All terminals';

  @override
  String newTerminalTo(String host) {
    return 'New terminal to $host';
  }

  @override
  String fillInHosts(String fields) {
    return 'To fill in under SSH hosts: $fields';
  }

  @override
  String get newTerminal => 'New terminal';

  @override
  String hostIncomplete(String host) {
    return '$host (incomplete)';
  }

  @override
  String get noHostMenu => 'No host: add some under “SSH hosts”';

  @override
  String get noSession => 'No SSH session open';

  @override
  String get chooseHostDirect =>
      'Choose a host: direct SSH connection, without the DNS tunnel.';

  @override
  String get chooseHostDns =>
      'Choose a host: the connection goes through the DNS tunnel.';

  @override
  String get manageHosts => 'Manage hosts';

  @override
  String get prevTerminals => 'Previous terminals';

  @override
  String get nextTerminals => 'Next terminals';

  @override
  String get toAdd => 'to complete';

  @override
  String sayDetachedHost(String name, String host) {
    return 'Session “$name” detached: it keeps running on $host and can be resumed (Resume button).';
  }

  @override
  String sayDetached(String name) {
    return 'Session “$name” detached: it keeps running on the server and can be resumed (Resume button).';
  }

  @override
  String sayConnectingDns(String host, int port) {
    return 'Connecting to $host:$port through the DNS tunnel…';
  }

  @override
  String sayEstablished(String seconds) {
    return 'SSH session established in $seconds s';
  }

  @override
  String sayPersistent(String name, String tool) {
    return 'Persistent session “$name” ($tool): if the connection is lost, it keeps running on the server and will be resumed on reconnection.';
  }

  @override
  String sayAnonCut(String limit, String name, int seconds) {
    return '$limit. The session “$name” keeps running on the server: Resume reopens it (for $seconds s), your token removes the limit.';
  }

  @override
  String sayDisconnected(String name) {
    return 'Disconnected. The session “$name” keeps running on the server and can be resumed (Resume button).';
  }

  @override
  String get sayConnectionLost => 'Connection lost';

  @override
  String get sayEnded => 'Session ended.';

  @override
  String sayAnonLimit(String limit) {
    return '$limit. For connections with no limit, enter your token in Settings › VPN-over-DNS account and untick “Anonymous mode”.';
  }

  @override
  String sayFailed(String error) {
    return 'Failed: $error';
  }

  @override
  String sayJump(String host) {
    return 'Jumping through $host…';
  }

  @override
  String sayDirect(String host, int port) {
    return 'Direct connection to $host:$port (without the DNS tunnel)…';
  }

  @override
  String sayKeyMissing(String path) {
    return 'Key not found: $path';
  }

  @override
  String askPassword(String host) {
    return 'Password for $host';
  }

  @override
  String askPassphrase(String path) {
    return 'Passphrase for the key $path';
  }

  @override
  String sayKeyUnreadable(String path, String error) {
    return 'Key $path unreadable: $error';
  }

  @override
  String hostKeyChangedTitle(String host) {
    return 'The key of $host has changed!';
  }

  @override
  String hostKeyFirstTitle(String host) {
    return 'First connection to $host';
  }

  @override
  String get hostKeyChangedBody =>
      'The key presented differs from the one saved. This may be an attack (interception) or a reinstallation of the server.';

  @override
  String get hostKeyFirstBody =>
      'Check the fingerprint of the server key before accepting it:';

  @override
  String hostKeyStored(String fingerprint) {
    return 'Saved: $fingerprint';
  }

  @override
  String sayForwardLocal(int listen, String host, int port) {
    return 'Local forwarding 127.0.0.1:$listen → $host:$port';
  }

  @override
  String sayForwardRemoteRefused(int port) {
    return 'Remote forwarding of port $port refused by the server';
  }

  @override
  String sayForwardRemote(int listen, String host, int port) {
    return 'Remote forwarding server port $listen → $host:$port';
  }

  @override
  String sayForwardFailed(String type, int listen, String error) {
    return 'Forwarding $type $listen not possible: $error';
  }

  @override
  String sayGiveUp(String why, int tries, String name) {
    return '$why: giving up after $tries attempts. The session “$name” keeps running on the server and can be resumed (Resume button).';
  }

  @override
  String sayRetry(String why, int delay, int n, int total) {
    return '$why: reconnecting in $delay s (attempt $n/$total), the session keeps running on the server and will be resumed…';
  }

  @override
  String sayEnding(String name) {
    return 'Ending the session “$name” on the server…';
  }

  @override
  String sayEndingNew(String name) {
    return 'Ending the session “$name” on the server (new connection)…';
  }

  @override
  String askWhyEnd(String name) {
    return 'To end the session “$name” on the server, a connection is reopened.';
  }

  @override
  String logEndFailed(String name, String host, String error) {
    return 'The session “$name” on $host could not be ended ($error): the tab is closed, but it may keep running on the server (it will reappear detached at the next connection to this host).';
  }

  @override
  String sayRetryCancelled(String name) {
    return 'Reconnection cancelled. The session “$name” keeps running on the server and can be resumed (Resume button).';
  }

  @override
  String sayResuming(String name) {
    return 'Resuming the session “$name”…';
  }

  @override
  String get errTooManyJumps => 'too many jump hosts (ProxyJump)';

  @override
  String anonymousLimit(int seconds) {
    return 'In anonymous mode, each connection is cut by the server $seconds s after it opens';
  }

  @override
  String logServiceError(String error) {
    return 'Service: $error';
  }

  @override
  String logStarting(int n) {
    return 'Starting: $n tunnel(s) at launch';
  }

  @override
  String logCannotStart(String error) {
    return 'Unable to start the service: $error';
  }

  @override
  String logSettingsRefused(String error) {
    return 'Settings refused: $error';
  }

  @override
  String get logDirectOn =>
      'Direct SSH: new SSH connections go straight to the hosts, without the DNS tunnel';

  @override
  String get logDirectOff =>
      'SSH over DNS: new SSH connections go through the DNS tunnel';

  @override
  String get logTransportChanged =>
      'Resolver or encoding changed: the session is reopened with the new setting';

  @override
  String get errLocalPort => 'the local port could not be opened';

  @override
  String logProbe(String encoding, String size) {
    return 'Probing: $encoding $size selected';
  }

  @override
  String logOpening(String resolver) {
    return 'Opening the DNS session (resolver $resolver)…';
  }

  @override
  String logAnonOpened(int id, int seconds) {
    return 'Anonymous session $id opened: ssh only, $seconds s per connection';
  }

  @override
  String logOpened(int id, String ports) {
    return 'Session $id opened, allowed ports: $ports';
  }

  @override
  String get logClosedForChange =>
      'Session closed to change resolver or encoding: reopening';

  @override
  String logSessionFailed(String reason) {
    return 'Session failed: $reason';
  }

  @override
  String logSessionClosed(String reason) {
    return 'Session closed: $reason';
  }

  @override
  String get logAnonEnded =>
      'Anonymous session ended: maximum duration reached. Enter your token in Settings › VPN-over-DNS account for sessions with no limit.';

  @override
  String get notifAnonEndedTitle => 'Anonymous session ended';

  @override
  String get notifAnonEndedBody =>
      'Maximum duration of the anonymous session reached. With your token (Settings › VPN-over-DNS account), sessions have no limit.';

  @override
  String get notifDnsFailed => 'DNS connection failed';

  @override
  String get notifDnsClosed => 'DNS session closed';

  @override
  String get logReconnecting => 'Automatic reconnection…';

  @override
  String logServerMessage(String text) {
    return 'Message from the server: $text';
  }

  @override
  String get notifServerMessage => 'Message from the VPN-over-DNS server';

  @override
  String logTunnelListening(String name, String bind, int port, String target) {
    return 'Tunnel “$name” listening on $bind:$port → $target';
  }

  @override
  String logListenFailed(String bind, String error) {
    return 'Unable to listen on $bind: $error';
  }

  @override
  String get notifTunnelDown => 'Tunnel unavailable';

  @override
  String logStream(int stream, String target) {
    return 'Stream $stream connected to $target';
  }

  @override
  String logRefused(String target, String reason) {
    return 'Connection to $target refused by the server: $reason';
  }

  @override
  String get notifRefused => 'Connection refused';

  @override
  String logServiceStopped(String error) {
    return 'Service stopped: $error';
  }

  @override
  String keyExists(String path) {
    return '$path already exists: kept (not overwritten)';
  }

  @override
  String keygenFailed(String error) {
    return 'ssh-keygen failed: $error';
  }

  @override
  String keyCreated(String path) {
    return 'Key created: $path';
  }

  @override
  String logTray(String error) {
    return 'Menu bar icon unavailable: $error';
  }

  @override
  String get trayConnectedAnon => '● Connected · anonymous';

  @override
  String trayConnectedSession(String id) {
    return '● Connected · session $id';
  }

  @override
  String get trayConnecting => '◌ Connecting…';

  @override
  String get trayIdle => '○ Idle';

  @override
  String trayQuota(String used, String limit) {
    return 'Traffic this month: $used / $limit';
  }

  @override
  String get trayNoTunnel => 'No tunnel';

  @override
  String trayTunnelItem(String name, int port, String state) {
    return '$name · :$port – $state';
  }

  @override
  String get trayOpenWindow => 'Open window';

  @override
  String get trayQuit => 'Quit VPN-over-DNS';

  @override
  String get storeWindows => 'Credential Manager';

  @override
  String get storeMac => 'Keychain';

  @override
  String get storeOther => 'system keyring';

  @override
  String get persistToolsAuto => 'tmux, screen or zellij';

  @override
  String get shortcutCopy => 'Ctrl+Shift+C · Enter';

  @override
  String get shortcutPaste => 'Ctrl+Shift+V · Shift+Insert';
}
