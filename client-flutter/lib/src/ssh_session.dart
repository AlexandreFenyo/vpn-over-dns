import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:dartssh2/dartssh2.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:xterm/xterm.dart';

import 'app_state.dart';
import 'model.dart';
import 'persist.dart';
import 'screen_snapshot.dart';
import 'secrets.dart';
import 'ui/theme.dart';

/// detached: a persistent session left running on the server (the tab stays, "Reprendre" attaches to it again).
enum TermState { connecting, open, closed, failed, detached }

/// One SSH session in a terminal tab, through the DNS tunnel (a temporary local port of the core), with the
/// host's own port forwardings (-L / -R) carried by the SSH connection.
class SshTerminal {
  /// When the current SSH connection went through the tunnel (anonymous mode: cut by the server after
  /// [AppState.anonymousConnectionSeconds]).
  DateTime? connectedAt;
  /// The first hop of the last connection went straight to the host (direct mode), not through the DNS tunnel.
  bool direct = false;

  /// Seconds before the server cuts this terminal's connection (anonymous mode, terminal open), else null.
  int? get anonymousSecondsLeft => state == TermState.open ? app.anonymousLeft(connectedAt) : null;

  /// Selection of the view (copy with Enter, Ctrl+Insert, Ctrl+Shift+C or the right-click menu).
  final controller = TerminalController();

  SshTerminal(this.app, this.host, {this.sessionNumber = 1, bool detached = false}) : terminal = Terminal(maxLines: 20000) {
    if (detached) {
      state = TermState.detached;
      // the screen it had when the application last saw it, written once the view gives the terminal its real
      // size (written at the default 24 lines, the top of a full screen would go into the history)
      String? saved;
      try {
        final f = _screenFile;
        if (f != null && f.existsSync()) saved = f.readAsStringSync();
      } catch (_) {}
      if (saved == null || saved.isEmpty) {
        _say('Session « $sessionLabel » détachée : elle continue sur ${host.title} et pourra être reprise (bouton Reprendre).',
            warn: true);
      } else {
        final screen = saved;
        terminal.onResize = (w, h, pw, ph) {
          terminal.onResize = null;
          // called before the buffers take the new size: write just after
          Future<void>(() {
            if (state == TermState.detached) terminal.write(fitSnapshot(screen, terminal.viewHeight));
          });
        };
      }
    }
  }

  /// Persistent sessions: each terminal to a host has its own session on the server, `name-number`.
  final int sessionNumber;

  final AppState app;
  final HostDef host;
  final Terminal terminal;
  TermState state = TermState.connecting;
  String detail = '';
  final _clients = <SSHClient>[];
  final _ports = <int>[];
  final _servers = <ServerSocket>[];
  SSHSession? _session;
  bool _closed = false;

  /// Reconnection attempts in a row after a lost connection (persistent sessions only).
  int _retries = 0;
  static const _retryDelays = [2, 5, 10, 20, 30, 30, 60, 60];
  Timer? _retryTimer;

  bool get persistent => host.persist != 'off';

  String get persistLabel => host.persist == 'auto' ? 'tmux, screen ou zellij' : host.persist;

  String get title => persistent ? '${host.userAtHost} #$sessionNumber' : host.userAtHost;

  void _say(String text, {bool error = false, bool warn = false}) {
    if (terminal.buffer.cursorX != 0) terminal.write('\r\n'); // e.g. after the remote prompt
    terminal.write('\x1b[${error ? '31' : warn ? '33' : '90'}m· $text\x1b[0m\r\n');
  }

  void _set(TermState s, [String d = '']) {
    state = s;
    detail = d;
    app.changed();
  }

  Future<void> open() async {
    final started = DateTime.now();
    try {
      if (!app.settings.direct) _say('Connexion à ${host.host}:${host.port} par le tunnel DNS…');
      final client = await _connect(host, 0);
      final elapsed = DateTime.now().difference(started).inMilliseconds / 1000;
      _say('Session SSH établie en ${elapsed.toStringAsFixed(1).replaceAll('.', ',')} s');
      final pty = SSHPtyConfig(width: terminal.viewWidth, height: terminal.viewHeight);
      final SSHSession session;
      if (persistent) {
        _say('Session persistante « $sessionLabel » ($persistLabel) : '
            'si la connexion est perdue, elle continue sur le serveur et sera reprise à la reconnexion.');
        session = await client.execute(persistCommand(host.persist, sessionLabel, host.startupCommand), pty: pty);
      } else {
        session = await client.shell(pty: pty);
      }
      _session = session;
      _retries = 0;
      _set(TermState.open);
      if (persistent) {
        app.saveSessions();
        unawaited(_discover(client));
      }
      session.stdout.cast<List<int>>().transform(const Utf8Decoder(allowMalformed: true)).listen(_output);
      session.stderr.cast<List<int>>().transform(const Utf8Decoder(allowMalformed: true)).listen(terminal.write);
      terminal.onOutput = (data) => session.write(Uint8List.fromList(utf8.encode(data)));
      terminal.onResize = (w, h, pw, ph) => session.resizeTerminal(w, h, pw, ph);
      if (!persistent && host.startupCommand.trim().isNotEmpty) {
        session.write(Uint8List.fromList(utf8.encode('${host.startupCommand.trim()}\n')));
      }
      for (final f in host.forwards) {
        await _startForward(client, f);
      }
      unawaited(session.done.then((_) async {
        if (_closed || state == TermState.detached || _session != session) return;
        // no exit status: the connection was lost (the remote program did not end)
        if (persistent && session.exitCode == null && session.exitSignal == null) {
          if (app.anonymousReached(connectedAt)) {
            // cut by the anonymous limit: not reopened behind the user's back, Resume reopens it
            _toDetached('${app.anonymousLimitText}. La session « $sessionLabel » continue sur le serveur : '
                'Reprendre la rouvre (pour ${app.anonymousConnectionSeconds} s), votre jeton supprime la limite.');
          } else if (app.disconnectedByUser) {
            _toDetached('Déconnecté. La session « $sessionLabel » continue sur le serveur et pourra être reprise (bouton Reprendre).');
          } else {
            _cleanup();
            _scheduleRetry('Connexion perdue');
          }
          return;
        }
        // the program ended: detached (Ctrl-b d...) if the session is still on the server, else ended
        if (persistent && await _stillOnServer(client)) {
          _toDetached('Session « $sessionLabel » détachée : elle continue sur le serveur et pourra être reprise (bouton Reprendre).');
          return;
        }
        {
          _say('Session terminée.');
          if (app.anonymousReached(connectedAt)) {
            _say('${app.anonymousLimitText}. Pour des connexions sans limite, renseignez votre jeton dans Réglages › Compte VPN-over-DNS '
                'et décochez « Mode anonyme ».', warn: true);
          }
          _set(TermState.closed);
          _cleanup();
          if (persistent) {
            app.saveSessions();
            deleteScreen();
          }
        }
      }));
    } catch (e) {
      if (_retries > 0 && !_closed && !app.disconnectedByUser) {
        _cleanup();
        _scheduleRetry('Échec : $e');
        return;
      }
      _say('Échec : $e', error: true);
      app.log('Terminal ${host.userAtHost} : $e', LogKind.error);
      _set(TermState.failed, '$e');
      _cleanup();
    }
  }

  /// SSH client to h, through the DNS tunnel, or through its jump host (ProxyJump) when it has one.
  Future<SSHClient> _connect(HostDef h, int depth) async {
    if (depth > 3) throw 'trop de rebonds (ProxyJump)';
    final jump = app.hostById(h.jumpHostId);
    final SSHSocket socket;
    if (jump != null) {
      _say('Rebond par ${jump.userAtHost}…');
      final jc = await _connect(jump, depth + 1);
      socket = await jc.forwardLocal(h.host, h.port);
    } else if (app.settings.direct) {
      // routed network: straight to the host, no DNS tunnel (no anonymous limit)
      _say('Connexion directe à ${h.host}:${h.port} (sans le tunnel DNS)…');
      connectedAt = null;
      direct = true;
      socket = await SSHSocket.connect(h.host, h.port, timeout: const Duration(seconds: 20));
    } else {
      final f = await app.ephemeralForward(h.host, h.port);
      _ports.add(f.port);
      direct = false;
      connectedAt = DateTime.now(); // the connection through the tunnel (anonymous limit counted from here)
      socket = await SSHSocket.connect('127.0.0.1', f.port, timeout: const Duration(seconds: 60));
    }
    final identities = await _identities(h);
    final client = SSHClient(
      socket,
      username: h.user.isEmpty ? (Platform.environment['USER'] ?? 'root') : h.user,
      identities: identities,
      onPasswordRequest: () => _password(h),
      onVerifyHostKey: (type, fingerprint) => _verifyHostKey(h, type, fingerprint),
      keepAliveInterval: h.keepAlive > 0 ? Duration(seconds: h.keepAlive) : null,
    );
    _clients.add(client);
    await client.authenticated;
    return client;
  }

  Future<List<SSHKeyPair>> _identities(HostDef h) async {
    if (h.auth == 'password') return [];
    // 'inherit': the default authentication of the settings
    final s = app.store.settings;
    final inherit = h.auth == 'inherit';
    final auth = inherit ? s.defaultAuth : h.auth;
    final passKey = inherit ? Secrets.defaultKeyPassphrase : Secrets.keyPassphrase(h.id);
    final paths = auth == 'key' ? [inherit ? s.defaultKeyPath : h.keyPath] : ['~/.ssh/id_ed25519', '~/.ssh/id_ecdsa', '~/.ssh/id_rsa'];
    final out = <SSHKeyPair>[];
    for (final p in paths) {
      final f = File(expandHome(p));
      if (!await f.exists()) {
        if (auth == 'key') _say('Clé introuvable : ${shownPath(p)}', error: true);
        continue;
      }
      final pem = await f.readAsString();
      String? passphrase;
      if (SSHKeyPair.isEncryptedPem(pem)) {
        passphrase = await Secrets.read(passKey);
        passphrase ??= await _ask('Passphrase de la clé ${shownPath(p)}', obscure: true);
        if (passphrase == null) continue;
      }
      try {
        out.addAll(SSHKeyPair.fromPem(pem, passphrase));
      } catch (e) {
        _say('Clé $p illisible : $e', error: true);
      }
    }
    return out;
  }

  Future<String?> _password(HostDef h) async {
    final saved = await Secrets.read(Secrets.hostPassword(h.id));
    if (saved != null && saved.isNotEmpty) return saved;
    return _ask('Mot de passe de ${h.userAtHost}', obscure: true);
  }

  /// OpenSSH style: SHA256:base64 (or MD5 hex for a 16-byte digest).
  /// dartssh2 4 gives the OpenSSH text ("SHA256:..."); raw digests are shown the OpenSSH way too.
  String _hex(Uint8List b) {
    if (b.isNotEmpty && b.every((x) => x >= 0x20 && x < 0x7f)) return String.fromCharCodes(b);
    return b.length == 32
        ? 'SHA256:${base64.encode(b).replaceAll('=', '')}'
        : b.map((x) => x.toRadixString(16).padLeft(2, '0')).join(':');
  }

  /// Trust on first use: the key is recorded at the first connection, a different key later is refused.
  Future<bool> _verifyHostKey(HostDef h, String type, Uint8List fingerprint) async {
    final fp = '$type ${_hex(fingerprint)}';
    if (h.fingerprint == fp) return true;
    if (kDebugMode && Platform.environment['VOD_ACCEPT_HOSTKEYS'] == '1') {
      h.fingerprint = fp; // automated tests only
      if (app.hostById(h.id) != null) await app.saveHost(h);
      return true;
    }
    final ctx = app.navigatorKey.currentContext;
    if (ctx == null) return false;
    final changed = h.fingerprint != null;
    if (!ctx.mounted) return false;
    final ok = await showDialog<bool>(
      context: ctx,
      barrierDismissible: false,
      builder: (c) => AlertDialog(
        title: Text(changed ? 'La clé de ${h.host} a changé !' : 'Première connexion à ${h.host}',
            style: TextStyle(fontSize: 17, color: changed ? C.redText : C.text)),
        content: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(changed
              ? 'La clé présentée diffère de celle enregistrée. C’est peut-être une attaque (interception) ou une réinstallation du serveur.'
              : 'Vérifiez l’empreinte de la clé du serveur avant de l’accepter :'),
          const SizedBox(height: 12),
          SelectableText(fp, style: mono(size: 12, color: changed ? C.redText : C.greenText)),
          if (changed) ...[
            const SizedBox(height: 8),
            SelectableText('Enregistrée : ${h.fingerprint}', style: mono(size: 12, color: C.muted)),
          ],
        ]),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Refuser')),
          FilledButton(onPressed: () => Navigator.pop(c, true), child: Text(changed ? 'Remplacer la clé' : 'Accepter')),
        ],
      ),
    );
    if (ok != true) return false;
    h.fingerprint = fp;
    final d = DateTime.now();
    h.fingerprintDate = '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';
    await app.saveHost(h);
    return true;
  }

  Future<String?> _ask(String prompt, {bool obscure = false}) async {
    final ctx = app.navigatorKey.currentContext;
    if (ctx == null || !ctx.mounted) return null;
    final ctl = TextEditingController();
    return showDialog<String>(
      context: ctx,
      builder: (c) => AlertDialog(
        title: Text(prompt, style: const TextStyle(fontSize: 16)),
        // why it is asked, when not for opening the terminal (ending a session from a disconnected tab)
        content: SizedBox(
          width: 360,
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            if (_why != null) Padding(padding: const EdgeInsets.only(bottom: 12), child: Text(_why!, style: const TextStyle(fontSize: 13))),
            TextField(controller: ctl, obscureText: obscure, autofocus: true, onSubmitted: (v) => Navigator.pop(c, v)),
          ]),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c), child: const Text('Annuler')),
          FilledButton(onPressed: () => Navigator.pop(c, ctl.text), child: const Text('OK')),
        ],
      ),
    );
  }

  Future<void> _startForward(SSHClient client, SshForward f) async {
    try {
      if (f.type == 'L') {
        final server = await ServerSocket.bind(InternetAddress.loopbackIPv4, f.listenPort);
        _servers.add(server);
        server.listen((sock) async {
          try {
            final ch = await client.forwardLocal(f.targetHost, f.targetPort);
            _pipe(sock, ch);
          } catch (e) {
            sock.destroy();
          }
        });
        _say('Redirection locale 127.0.0.1:${f.listenPort} → ${f.targetHost}:${f.targetPort}');
      } else {
        final fwd = await client.forwardRemote(port: f.listenPort);
        if (fwd == null) {
          _say('Redirection distante du port ${f.listenPort} refusée par le serveur', error: true);
          return;
        }
        fwd.connections.listen((ch) async {
          try {
            final sock = await Socket.connect(f.targetHost, f.targetPort, timeout: const Duration(seconds: 10));
            _pipe(sock, ch);
          } catch (e) {
            ch.close();
          }
        });
        _say('Redirection distante port ${f.listenPort} du serveur → ${f.targetHost}:${f.targetPort}');
      }
    } catch (e) {
      _say('Redirection ${f.type} ${f.listenPort} impossible : $e', error: true);
    }
  }

  void _pipe(Socket sock, SSHForwardChannel ch) {
    ch.stream.cast<List<int>>().pipe(sock).catchError((_) {});
    sock.cast<List<int>>().pipe(ch.sink).catchError((_) {});
  }

  void _cleanup() {
    for (final s in _servers) {
      s.close();
    }
    _servers.clear();
    for (final c in _clients.reversed) {
      c.close();
    }
    _clients.clear();
    for (final p in _ports) {
      app.releaseForward(p);
    }
    _ports.clear();
  }

  /// After a lost connection, reconnects (and so reattaches to the persistent session) with growing delays.
  void _scheduleRetry(String why) {
    if (_retries >= _retryDelays.length) {
      _toDetached('$why : abandon après ${_retryDelays.length} tentatives. La session « $sessionLabel » '
          'continue sur le serveur et pourra être reprise (bouton Reprendre).');
      return;
    }
    final d = _retryDelays[_retries++];
    _say('$why : reconnexion dans $d s (tentative $_retries/${_retryDelays.length}), la session continue sur le serveur et sera reprise…',
        warn: true);
    _set(TermState.connecting);
    _retryTimer = Timer(Duration(seconds: d), () {
      if (!_closed) open();
    });
  }

  String get sessionLabel => '${sanitizeSessionName(host.sessionName)}-$sessionNumber';

  /// Ends the persistent session on the server (tmux, screen or zellij), then closes the terminal. Uses the open
  /// connection, or a new one if the terminal is disconnected.
  /// A disconnected terminal (detached, waiting for a reconnection, restored at launch) opens a new connection,
  /// which may ask for the password or the passphrase again: the question says why, and if it is cancelled or
  /// fails, the tab stays (detached) instead of closing with the session still on the server.
  Future<void> endPersistentSession() async {
    _retryTimer?.cancel();
    final reconnect = !connected;
    _say('Fin de la session « $sessionLabel » sur le serveur${reconnect ? ' (nouvelle connexion)' : ''}…');
    _why = reconnect ? 'Pour terminer la session « $sessionLabel » sur le serveur, une connexion est rouverte.' : null;
    try {
      final c = _clients.isNotEmpty ? _clients.last : await _connect(host, 0);
      final s = await c.execute(killPersistentCommand(sessionLabel));
      await s.done.timeout(const Duration(seconds: 20));
    } catch (e) {
      // the tab is closed anyway (the user asked for it); a session left on the server comes back as a
      // detached tab at the next connection to this host (_discover)
      app.log(
          'La session « $sessionLabel » sur ${host.title} n’a pas pu être terminée ($e) : l’onglet est fermé, '
          'mais elle peut continuer sur le serveur (elle réapparaîtra détachée à la prochaine connexion à cet hôte).',
          LogKind.warn);
    } finally {
      _why = null;
    }
    app.closeTerminal(this);
  }

  /// An SSH connection of this terminal is open.
  bool get connected => _clients.isNotEmpty;

  /// Why a password or passphrase is asked, when it is not for opening the terminal (shown under the question).
  String? _why;

  /// Stops a pending reconnection (the user disconnected).
  void cancelRetry() {
    if (_retryTimer?.isActive ?? false) {
      _retryTimer!.cancel();
      _toDetached('Reconnexion annulée. La session « $sessionLabel » continue sur le serveur et pourra être reprise (bouton Reprendre).');
    }
  }

  /// The user detaches the terminal: the tab stays, the session goes on running on the server.
  void detach() {
    _toDetached('Session « $sessionLabel » détachée : elle continue sur le serveur et pourra être reprise (bouton Reprendre).');
  }

  void _toDetached(String message) {
    _retryTimer?.cancel();
    _retries = 0;
    saveScreen();
    state = TermState.detached; // before closing: the end of the SSH session must not start a reconnection
    final s = _session;
    _session = null;
    s?.close();
    _cleanup();
    terminal.onOutput = null;
    _say(message, warn: true);
    _set(TermState.detached);
    app.saveSessions();
  }

  // ------------------------------------------------------------------ saved screens (persistent sessions)

  bool _dirty = false;

  /// Screen of tmux / screen just before it left the alternate screen (on a detach, Ctrl-b d): what to keep, rather
  /// than the normal screen it gives back.
  String? _lastAlt;

  void _output(String data) {
    if (persistent && terminal.isUsingAltBuffer && data.contains('\x1b[?1049l')) _lastAlt = snapshotAnsi(terminal);
    if (persistent && data.contains('\x1b[?1049h')) _lastAlt = null;
    terminal.write(data);
    _dirty = true;
  }

  File? get _screenFile {
    final d = app.store.dir;
    return d == null ? null : File('${d.path}/screens/${host.id}-$sessionNumber.ans');
  }

  /// Saves the screen of a persistent session, shown again when the application restarts with this tab detached.
  void saveScreen() {
    if (!persistent) return;
    final f = _screenFile;
    if (f == null) return;
    try {
      f.parent.createSync(recursive: true);
      f.writeAsStringSync(terminal.isUsingAltBuffer ? snapshotAnsi(terminal) : (_lastAlt ?? snapshotAnsi(terminal)));
      _dirty = false;
    } catch (_) {}
  }

  /// Every 20 s (from the application's ticker): saves the screen if it changed.
  void saveScreenIfChanged() {
    if (_dirty && state == TermState.open) saveScreen();
  }

  void deleteScreen() {
    try {
      _screenFile?.deleteSync();
    } catch (_) {}
  }

  /// Is this terminal's persistent session still on the server? (asked on the SSH connection still open)
  Future<bool> _stillOnServer(SSHClient client) async {
    try {
      final out = utf8.decode(await client.run(listPersistentCommand).timeout(const Duration(seconds: 15)), allowMalformed: true);
      return out.split('\n').map((l) => l.trim()).contains(sessionLabel);
    } catch (_) {
      return false;
    }
  }

  /// Adds a detached tab for each session of this host found on the server without a tab (left by an earlier run,
  /// another computer, a lost configuration).
  Future<void> _discover(SSHClient client) async {
    try {
      final out = utf8.decode(await client.run(listPersistentCommand).timeout(const Duration(seconds: 20)), allowMalformed: true);
      final re = RegExp('^${RegExp.escape(sanitizeSessionName(host.sessionName))}-([0-9]+)\$');
      for (final line in out.split('\n')) {
        final m = re.firstMatch(line.trim());
        if (m != null) app.addDetachedSession(host, int.parse(m.group(1)!));
      }
    } catch (_) {}
  }

  /// Opens the connection again (button of a closed or failed terminal, or "Reprendre" of a detached one).
  Future<void> reconnect() async {
    app.disconnectedByUser = false;
    _retryTimer?.cancel();
    if (state == TermState.detached) _say('Reprise de la session « $sessionLabel »…');
    _retries = 0;
    _cleanup();
    _set(TermState.connecting);
    await open();
  }

  void close() {
    _retryTimer?.cancel();
    _closed = true;
    _session?.close();
    _cleanup();
  }
}
