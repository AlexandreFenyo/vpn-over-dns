import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:path_provider/path_provider.dart';

int _idSeq = 0;
final _idRandom = Random();

/// Unique even for several ids made at once (the Windows clock moves by steps, so the time alone repeated: two hosts
/// imported together had the same id, and deleting one deleted both).
String newId() =>
    '${DateTime.now().microsecondsSinceEpoch.toRadixString(36)}${(_idSeq++ % 1296).toRadixString(36).padLeft(2, '0')}'
    '${_idRandom.nextInt(1296).toRadixString(36).padLeft(2, '0')}';

/// A permanent tunnel: a local port forwarded through the DNS tunnel.
class TunnelDef {
  TunnelDef({
    String? id,
    this.name = '',
    this.bindAddress = '127.0.0.1',
    this.localPort = 2222,
    this.host = '',
    this.port = 22,
    this.autoStart = true,
  }) : id = id ?? newId();

  final String id;
  String name;
  String bindAddress;
  int localPort;
  String host;
  int port;
  bool autoStart;

  String get label => 'tun:$id';

  Map<String, dynamic> toJson() =>
      {'id': id, 'name': name, 'bindAddress': bindAddress, 'localPort': localPort, 'host': host, 'port': port, 'autoStart': autoStart};

  factory TunnelDef.fromJson(Map<String, dynamic> j) => TunnelDef(
        id: j['id'] as String?,
        name: j['name'] as String? ?? '',
        bindAddress: j['bindAddress'] as String? ?? '127.0.0.1',
        localPort: j['localPort'] as int? ?? 0,
        host: j['host'] as String? ?? '',
        port: j['port'] as int? ?? 22,
        autoStart: j['autoStart'] as bool? ?? false,
      );
}

/// A port forwarding inside an SSH session: 'L' (local port -> remote host:port, seen from the ssh server) or
/// 'R' (port of the ssh server -> local host:port).
class SshForward {
  SshForward({this.type = 'L', this.listenPort = 0, this.targetHost = '127.0.0.1', this.targetPort = 0, this.note = ''});
  String type;
  int listenPort;
  String targetHost;
  int targetPort;
  String note;

  static bool validPort(int p) => p >= 1 && p <= 65535;

  /// A destination host, without a port (the old single field took "host:port"; an IPv6 address has several ':').
  static bool validHost(String h) => h.trim().isNotEmpty && !RegExp(r'^[^:]*:\d+$').hasMatch(h.trim());

  /// Both ports valid and a destination host.
  bool get valid => validPort(listenPort) && validPort(targetPort) && validHost(targetHost);

  Map<String, dynamic> toJson() =>
      {'type': type, 'listenPort': listenPort, 'targetHost': targetHost, 'targetPort': targetPort, 'note': note};

  factory SshForward.fromJson(Map<String, dynamic> j) => SshForward(
        type: j['type'] as String? ?? 'L',
        listenPort: j['listenPort'] as int? ?? 0,
        targetHost: j['targetHost'] as String? ?? '127.0.0.1',
        targetPort: j['targetPort'] as int? ?? 0,
        note: j['note'] as String? ?? '',
      );
}

/// An SSH destination. Passwords and key passphrases are in the system keychain, not here.
class HostDef {
  HostDef({
    String? id,
    this.name = '',
    this.host = '',
    this.port = 22,
    this.user = '',
    this.auth = 'inherit',
    this.keyPath = '~/.ssh/id_ed25519',
    this.jumpHostId,
    this.startupCommand = '',
    this.persist = 'off',
    this.sessionName = 'vpnoverdns',
    this.keepAlive = 30,
    this.theme = 'night',
    this.fontSize = 13,
    List<SshForward>? forwards,
    this.fingerprint,
    this.fingerprintDate,
  })  : id = id ?? newId(),
        forwards = forwards ?? [];

  final String id;
  String name;
  String host;
  int port;
  String user;

  /// 'inherit' (the default authentication of the settings), 'key', 'password' or 'default' (the standard keys of
  /// ~/.ssh). Configs without the field are 'key' (older versions).
  String auth;
  String keyPath;
  String? jumpHostId;
  String startupCommand;

  /// Persistent session on the server: 'off', 'auto' (tmux, else screen, else zellij), 'tmux', 'screen' or 'zellij'.
  String persist;

  /// Name of the persistent session (letters, digits, '-', '_').
  String sessionName;
  int keepAlive;
  String theme;
  double fontSize;
  List<SshForward> forwards;

  /// Host key accepted at the first connection (trust on first use).
  String? fingerprint;
  String? fingerprintDate;

  String get title => name.isNotEmpty ? name : host;
  String get userAtHost => user.isEmpty ? host : '$user@$host';

  /// Fields that must be filled before a terminal can be opened (empty: ready).
  List<String> get missing =>
      missingFields(name: name, host: host, port: port, user: user, auth: auth, keyPath: keyPath, forwards: forwards);

  static List<String> missingFields(
          {required String name, required String host, required int? port, required String user, required String auth, required String keyPath,
          List<SshForward> forwards = const []}) =>
      [
        if (name.trim().isEmpty) 'le nom affiché',
        if (host.trim().isEmpty) 'l’hôte',
        if (port == null || port < 1 || port > 65535) 'un port valide',
        if (user.trim().isEmpty) 'l’utilisateur',
        if (auth == 'key' && keyPath.trim().isEmpty) 'la clé privée',
        if (forwards.any((f) => !f.valid)) 'les redirections (ports de 1 à 65535, hôte de destination)',
      ];

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'host': host,
        'port': port,
        'user': user,
        'auth': auth,
        'keyPath': keyPath,
        'jumpHostId': jumpHostId,
        'startupCommand': startupCommand,
        'persist': persist,
        'sessionName': sessionName,
        'keepAlive': keepAlive,
        'theme': theme,
        'fontSize': fontSize,
        'forwards': forwards.map((f) => f.toJson()).toList(),
        'fingerprint': fingerprint,
        'fingerprintDate': fingerprintDate,
      };

  factory HostDef.fromJson(Map<String, dynamic> j) => HostDef(
        id: j['id'] as String?,
        name: j['name'] as String? ?? '',
        host: j['host'] as String? ?? '',
        port: j['port'] as int? ?? 22,
        user: j['user'] as String? ?? '',
        auth: j['auth'] as String? ?? 'key',
        keyPath: j['keyPath'] as String? ?? '~/.ssh/id_ed25519',
        jumpHostId: j['jumpHostId'] as String?,
        startupCommand: j['startupCommand'] as String? ?? '',
        persist: j['persist'] as String? ?? 'off',
        sessionName: j['sessionName'] as String? ?? 'vpnoverdns',
        keepAlive: j['keepAlive'] as int? ?? 30,
        theme: j['theme'] as String? ?? 'night',
        fontSize: (j['fontSize'] as num?)?.toDouble() ?? 13,
        forwards: (j['forwards'] as List? ?? []).map((f) => SshForward.fromJson(f as Map<String, dynamic>)).toList(),
        fingerprint: j['fingerprint'] as String?,
        fingerprintDate: j['fingerprintDate'] as String?,
      );
}

class AppSettings {
  bool onboarded = false;
  bool anonymous = false;

  /// '' = the system resolver, else an IP address.
  String resolver = '';
  String encoding = 'auto';
  int parallel = 16;
  int rate = 400;
  int idleMinutes = 5;
  bool verbose = false;
  bool launchAtLogin = false;
  bool stayInMenuBar = true;
  bool autoReconnect = true;
  bool notifications = true;

  /// SSH terminals connect straight to the host (routed network), not through the DNS tunnel.
  bool direct = false;

  /// Default SSH authentication, used by hosts set to 'inherit': 'default' (the standard keys of ~/.ssh) or 'key'
  /// ([defaultKeyPath], its passphrase in the keychain).
  String defaultAuth = 'default';
  String defaultKeyPath = '~/.ssh/id_ed25519';

  /// Window of the rate graph: minute, hour, day or all (since the launch).
  String historyWindow = 'minute';

  /// Tabs of persistent sessions ({host: id, n: number}), shown again (detached) at the next launch.
  List<Map<String, dynamic>> sessions = [];

  /// The selected tab ({host, n}) when it is a persistent session, selected again at the next launch.
  Map<String, dynamic>? currentSession;

  Map<String, dynamic> toJson() => {
        'onboarded': onboarded,
        'anonymous': anonymous,
        'resolver': resolver,
        'encoding': encoding,
        'parallel': parallel,
        'rate': rate,
        'idleMinutes': idleMinutes,
        'verbose': verbose,
        'launchAtLogin': launchAtLogin,
        'stayInMenuBar': stayInMenuBar,
        'autoReconnect': autoReconnect,
        'notifications': notifications,
        'direct': direct,
        'defaultAuth': defaultAuth,
        'defaultKeyPath': defaultKeyPath,
        'historyWindow': historyWindow,
        'sessions': sessions,
        'currentSession': currentSession,
      };

  void load(Map<String, dynamic> j) {
    onboarded = j['onboarded'] as bool? ?? false;
    anonymous = j['anonymous'] as bool? ?? false;
    resolver = j['resolver'] as String? ?? '';
    encoding = j['encoding'] as String? ?? 'auto';
    parallel = j['parallel'] as int? ?? 16;
    rate = j['rate'] as int? ?? 400;
    idleMinutes = j['idleMinutes'] as int? ?? 5;
    verbose = j['verbose'] as bool? ?? false;
    direct = j['direct'] as bool? ?? false;
    launchAtLogin = j['launchAtLogin'] as bool? ?? false;
    stayInMenuBar = j['stayInMenuBar'] as bool? ?? true;
    autoReconnect = j['autoReconnect'] as bool? ?? true;
    notifications = j['notifications'] as bool? ?? true;
    defaultAuth = j['defaultAuth'] as String? ?? 'default';
    defaultKeyPath = j['defaultKeyPath'] as String? ?? '~/.ssh/id_ed25519';
    historyWindow = j['historyWindow'] as String? ?? 'minute';
    sessions = [for (final e in j['sessions'] as List? ?? []) Map<String, dynamic>.from(e as Map)];
    currentSession = j['currentSession'] == null ? null : Map<String, dynamic>.from(j['currentSession'] as Map);
  }
}

/// Settings, tunnels and hosts, in a JSON file of the application support directory.
class Store {
  final settings = AppSettings();
  final tunnels = <TunnelDef>[];
  final hosts = <HostDef>[];
  File? _file;

  /// Directory of the configuration (application support), once loaded.
  Directory? get dir => _file?.parent;

  Future<void> load() async {
    final dir = await getApplicationSupportDirectory();
    await dir.create(recursive: true);
    _file = File('${dir.path}/config.json');
    if (!await _file!.exists()) return;
    try {
      final j = jsonDecode(await _file!.readAsString()) as Map<String, dynamic>;
      settings.load(j['settings'] as Map<String, dynamic>? ?? {});
      // ids repeated by older versions (same clock tick): later ones get a new id
      final seen = <String>{};
      var fixed = false;
      for (final h in (j['hosts'] as List? ?? []).cast<Map<String, dynamic>>()) {
        final dup = h['id'] == null || !seen.add(h['id'] as String);
        if (dup) fixed = true;
        hosts.add(HostDef.fromJson(dup ? {...h, 'id': null} : h));
      }
      seen.clear();
      for (final t in (j['tunnels'] as List? ?? []).cast<Map<String, dynamic>>()) {
        final dup = t['id'] == null || !seen.add(t['id'] as String);
        if (dup) fixed = true;
        tunnels.add(TunnelDef.fromJson(dup ? {...t, 'id': null} : t));
      }
      if (fixed) await save();
    } catch (_) {
      await _file!.copy('${_file!.path}.broken');
    }
  }

  Future<void> save() async {
    final f = _file;
    if (f == null) return;
    final tmp = File('${f.path}.tmp');
    await tmp.writeAsString(const JsonEncoder.withIndent('  ').convert({
      'version': 1,
      'settings': settings.toJson(),
      'tunnels': tunnels.map((t) => t.toJson()).toList(),
      'hosts': hosts.map((h) => h.toJson()).toList(),
    }));
    await tmp.rename(f.path);
  }
}

String expandHome(String path) {
  if (!path.startsWith('~')) return path;
  final home = Platform.environment['HOME'] ?? Platform.environment['USERPROFILE'] ?? '';
  return home + path.substring(1);
}

/// A path as the user reads and types it: on Windows the full path with backslashes (C:\Users\x\.ssh\id_rsa),
/// elsewhere as stored (~/.ssh/id_rsa).
String shownPath(String path) => Platform.isWindows ? expandHome(path).replaceAll('/', r'\') : path;

/// The inverse of [shownPath]: what is saved in the config (~/... with slashes when under the home folder), so the
/// same config reads the same on every system.
String storedPath(String path) {
  if (!Platform.isWindows) return path;
  final s = path.replaceAll(r'\', '/');
  final home = (Platform.environment['USERPROFILE'] ?? Platform.environment['HOME'] ?? '').replaceAll(r'\', '/');
  if (home.isNotEmpty && s.toLowerCase().startsWith('${home.toLowerCase()}/')) return '~${s.substring(home.length)}';
  return s;
}

/// Hosts of ~/.ssh/config (Host, HostName, User, Port, IdentityFile, ProxyJump); wildcard entries are skipped.
List<HostDef> parseSshConfig(String text) {
  final out = <HostDef>[];
  HostDef? cur;
  String? jump;
  final jumps = <HostDef, String>{};
  for (final raw in text.split('\n')) {
    final line = raw.trim();
    if (line.isEmpty || line.startsWith('#')) continue;
    final m = RegExp(r'^(\S+)\s*=?\s*(.*)$').firstMatch(line);
    if (m == null) continue;
    final key = m.group(1)!.toLowerCase();
    final value = m.group(2)!.trim();
    if (key == 'host') {
      if (cur != null && jump != null) jumps[cur] = jump;
      jump = null;
      final name = value.split(RegExp(r'\s+')).first;
      if (name.contains('*') || name.contains('?')) {
        cur = null;
        continue;
      }
      cur = HostDef(name: name, host: name, auth: 'default');
      out.add(cur);
    } else if (cur != null) {
      switch (key) {
        case 'hostname':
          cur.host = value;
        case 'user':
          cur.user = value;
        case 'port':
          cur.port = int.tryParse(value) ?? 22;
        case 'identityfile':
          cur.keyPath = storedPath(value);
          cur.auth = 'key';
        case 'proxyjump':
          jump = value;
      }
    }
  }
  if (cur != null && jump != null) jumps[cur] = jump;
  for (final e in jumps.entries) {
    final target = out.where((h) => h.name == e.value).firstOrNull;
    if (target != null) e.key.jumpHostId = target.id;
  }
  return out;
}
