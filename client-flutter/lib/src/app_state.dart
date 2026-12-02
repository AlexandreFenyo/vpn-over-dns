import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'model.dart';
import 'rust/api/vod.dart' as vod;
import 'secrets.dart';
import 'ssh_session.dart';

enum SessionState { idle, connecting, open }

class LogEntry {
  LogEntry(this.message, {this.kind = LogKind.info}) : time = DateTime.now();
  final DateTime time;
  final String message;
  final LogKind kind;
}

enum LogKind { info, ok, warn, error }

enum HistoryWindow { minute, hour, day, all }

/// Rates (kbit/s) of a history window, oldest first, in slots of equal duration covering [end - span, end], and
/// the highest one-second rates in it.
class RateHistory {
  RateHistory(this.down, this.up, this.peakDown, this.peakUp, this.span, this.end);
  final List<double?> down, up;
  final double peakDown, peakUp;
  final Duration span;
  final DateTime end;
}

/// One minute of one-second rate samples.
class _Minute {
  _Minute(this.start);
  final DateTime start;
  int n = 0;
  double downSum = 0, upSum = 0, downMax = 0, upMax = 0;

  void add(double down, double up) {
    n++;
    downSum += down;
    upSum += up;
    downMax = math.max(downMax, down);
    upMax = math.max(upMax, up);
  }
}

/// State of a permanent tunnel's local port.
class TunnelStatus {
  bool listening = false;
  String? error;
  String bind = '';
  int localPort = 0;
}

/// Everything the user interface shows, fed by the events of the Rust core.
class AppState extends ChangeNotifier {
  AppState(this.store);

  final Store store;
  final navigatorKey = GlobalKey<NavigatorState>();
  String? token;

  // session
  SessionState session = SessionState.idle;
  int? sessionId;
  DateTime? sessionStart;
  bool anonymousSession = false;
  int? lifetimeSeconds;

  /// Anonymous mode: the server resets each connection (stream) this many seconds after it opened, the others
  /// go on (as the 2012 server did); the session itself has a longer limit.
  int get anonymousConnectionSeconds => lifetimeSeconds ?? 120;

  /// Seconds left before the server cuts a connection opened at [start] (anonymous session open), else null.
  int? anonymousLeft(DateTime? start) {
    if (session != SessionState.open || !anonymousSession || start == null) return null;
    return math.max(0, anonymousConnectionSeconds - DateTime.now().difference(start).inSeconds);
  }

  /// A connection opened at [start] reached the anonymous limit (or nearly: it may end a moment early).
  bool anonymousReached(DateTime? start) =>
      anonymousSession && start != null && DateTime.now().difference(start).inSeconds >= anonymousConnectionSeconds - 3;

  String get anonymousLimitText => 'En mode anonyme, chaque connexion est coupée par le serveur $anonymousConnectionSeconds s après son ouverture';

  /// Open streams of the core (id -> target "host:port", opening time), for the countdown of the tunnels.
  final _streams = <int, (String, DateTime)>{};

  /// Opening time of the oldest open connection, or null.
  DateTime? get oldestAnyStream {
    DateTime? best;
    for (final (_, at) in _streams.values) {
      if (best == null || at.isBefore(best)) best = at;
    }
    return best;
  }

  /// Opening time of the oldest open connection to [target], or null.
  DateTime? oldestStream(String target) {
    DateTime? best;
    for (final (t, at) in _streams.values) {
      if (t == target && (best == null || at.isBefore(best))) best = at;
    }
    return best;
  }
  List<int> allowedPorts = [];
  String encoding = '';
  String resolverInUse = '';
  int? quotaUsed;
  int? quotaLimit;

  // traffic
  double downRate = 0, upRate = 0; // kbit/s (1 kbit = 1000 bits)
  final downHistory = List<double>.filled(60, 0, growable: true);
  final upHistory = List<double>.filled(60, 0, growable: true);
  final startedAt = DateTime.now();
  final _minutes = <_Minute>[]; // completed minutes since launch (at most a month)
  _Minute _minute = _Minute(DateTime.now());
  int srttMs = 0;
  int inFlight = 0;
  double queriesPerSecond = 0;
  double lossPercent = 0;
  int streams = 0;
  final forwardStats = <String, vod.UiForwardStats>{}; // by label
  final tunnelStatus = <String, TunnelStatus>{}; // by tunnel id
  _Counters? _last;
  DateTime _lastStats = DateTime.fromMillisecondsSinceEpoch(0);

  final logs = <LogEntry>[];
  final terminals = <SshTerminal>[];
  int currentTerminal = 0;
  String tab = 'terminal';

  HistoryWindow get historyWindow =>
      HistoryWindow.values.where((w) => w.name == settings.historyWindow).firstOrNull ?? HistoryWindow.minute;
  set historyWindow(HistoryWindow w) {
    settings.historyWindow = w.name;
    store.save();
    notifyListeners();
  }

  /// Desktop notifications (subject for throttling, title, text); set by the desktop integration.
  void Function(String subject, String title, String body)? notifier;
  int _streamsBeforeClose = 0;

  StreamSubscription<vod.UiEvent>? _sub;
  Timer? _ticker;
  final _waitingForwards = <String, Completer<int>>{};
  int _ephemeral = 0;

  AppSettings get settings => store.settings;

  // ------------------------------------------------------------------ service

  Future<void> init() async {
    token = await Secrets.read(Secrets.token);
    _restoreSessions();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
    await startService();
  }

  vod.AppConfig _config() => vod.AppConfig(
        token: settings.anonymous ? null : token,
        resolver: settings.resolver.isEmpty ? null : settings.resolver,
        encoding: settings.encoding,
        parallel: settings.parallel,
        rate: settings.rate,
        idleSeconds: settings.idleMinutes * 60,
        verbose: settings.verbose,
      );

  bool get hasCredentials => settings.anonymous || (token != null && token!.isNotEmpty);

  /// (Re)starts the core service: the automatic tunnels listen at once.
  Future<void> startService() async {
    await _sub?.cancel();
    tunnelStatus.clear();
    final forwards = store.tunnels.where((t) => t.autoStart).map(_spec).toList();
    try {
      final stream = vod.start(config: _config(), forwards: forwards);
      _sub = stream.listen(_onEvent, onError: (Object e) => log('Service : $e', LogKind.error));
      log('Démarrage : ${forwards.length} tunnel(s) au démarrage');
    } catch (e) {
      log('Impossible de démarrer le service : $e', LogKind.error);
    }
    notifyListeners();
  }

  vod.ForwardSpec _spec(TunnelDef t) =>
      vod.ForwardSpec(bindAddress: t.bindAddress, localPort: t.localPort, host: t.host, port: t.port, label: t.label);

  /// New settings or token: used by the next session.
  Future<void> applySettings() async {
    await store.save();
    try {
      vod.update(config: _config());
    } catch (e) {
      log('Réglages refusés : $e', LogKind.error);
    }
    notifyListeners();
  }

  /// Direct mode: new SSH connections go straight to the hosts (routed network), not through the DNS tunnel. Only
  /// changed while no DNS session is open; the terminals already open keep their connection.
  Future<void> setDirect(bool v) async {
    if (session != SessionState.idle || settings.direct == v) return;
    settings.direct = v;
    await store.save();
    log(v
        ? 'SSH direct : les nouvelles connexions SSH vont directement aux hôtes, sans le tunnel DNS'
        : 'SSH par DNS : les nouvelles connexions SSH passent par le tunnel DNS');
    notifyListeners();
  }

  /// Changes the resolver or the encoding: the open session is reopened at once with it (the persistent terminals
  /// reconnect by themselves), instead of keeping the old one until the next session.
  Future<void> setTransport({String? resolver, String? encoding}) async {
    final changed = (resolver != null && resolver != settings.resolver) || (encoding != null && encoding != settings.encoding);
    if (resolver != null) settings.resolver = resolver;
    if (encoding != null) settings.encoding = encoding;
    await applySettings();
    if (changed && session != SessionState.idle) {
      log('Résolveur ou encodage changé : la session est rouverte avec le nouveau réglage');
      _reopenAfterClose = true;
      vod.disconnect();
    }
  }

  bool _reopenAfterClose = false;

  Future<void> setToken(String? value) async {
    token = (value == null || value.trim().isEmpty) ? null : value.trim();
    await Secrets.write(Secrets.token, token);
    await applySettings();
  }

  /// The user pressed Disconnect: terminals do not reconnect by themselves (until the next connection the user asks
  /// for, or the next session).
  bool disconnectedByUser = false;

  void connectNow() {
    disconnectedByUser = false;
    vod.connect();
  }

  void disconnect() {
    disconnectedByUser = true;
    for (final t in terminals) {
      t.cancelRetry();
    }
    vod.disconnect();
  }

  // ------------------------------------------------------------------ tunnels

  Future<void> saveTunnel(TunnelDef t, {TunnelDef? previous}) async {
    if (previous != null) {
      _unlisten(previous);
      final i = store.tunnels.indexWhere((x) => x.id == previous.id);
      if (i >= 0) store.tunnels[i] = t;
    } else {
      store.tunnels.add(t);
    }
    if (t.autoStart) _listen(t);
    await store.save();
    notifyListeners();
  }

  Future<void> deleteTunnel(TunnelDef t) async {
    _unlisten(t);
    store.tunnels.removeWhere((x) => x.id == t.id);
    await store.save();
    notifyListeners();
  }

  Future<void> toggleTunnel(TunnelDef t, bool on) async {
    t.autoStart = on;
    on ? _listen(t) : _unlisten(t);
    await store.save();
    notifyListeners();
  }

  void _listen(TunnelDef t) {
    try {
      vod.addForward(forward: _spec(t));
    } catch (e) {
      (tunnelStatus[t.id] ??= TunnelStatus()).error = '$e';
    }
  }

  void _unlisten(TunnelDef t) {
    final st = tunnelStatus[t.id];
    if (st != null && st.listening) {
      vod.removeForward(bindAddress: st.bind, localPort: st.localPort);
    }
    tunnelStatus.remove(t.id);
    forwardStats.remove(t.label);
  }

  /// A temporary local port to host:port through the DNS tunnel (terminals); returns the port.
  Future<({String label, int port})> ephemeralForward(String host, int port) async {
    final label = 'eph:${++_ephemeral}';
    final c = Completer<int>();
    _waitingForwards[label] = c;
    vod.addForward(forward: vod.ForwardSpec(bindAddress: '127.0.0.1', localPort: 0, host: host, port: port, label: label));
    final p = await c.future.timeout(const Duration(seconds: 5), onTimeout: () => throw 'le port local n’a pas pu être ouvert');
    return (label: label, port: p);
  }

  void releaseForward(int port) {
    try {
      vod.removeForward(bindAddress: '127.0.0.1', localPort: port);
    } catch (_) {}
  }

  // ------------------------------------------------------------------ hosts and terminals

  Future<void> saveHost(HostDef h) async {
    final i = store.hosts.indexWhere((x) => x.id == h.id);
    if (i >= 0) {
      store.hosts[i] = h;
    } else {
      store.hosts.add(h);
    }
    await store.save();
    notifyListeners();
  }

  /// Changes of host forms not saved yet, by host id: kept while the user goes to another tab or host (memory only).
  final hostDrafts = <String, ({HostDef host, String secret})>{};

  Future<void> deleteHost(HostDef h) async {
    hostDrafts.remove(h.id);
    store.hosts.removeWhere((x) => x.id == h.id);
    for (final o in store.hosts) {
      if (o.jumpHostId == h.id) o.jumpHostId = null;
    }
    await Secrets.write(Secrets.hostPassword(h.id), null);
    await Secrets.write(Secrets.keyPassphrase(h.id), null);
    await store.save();
    notifyListeners();
  }

  HostDef? hostById(String? id) => id == null ? null : store.hosts.where((h) => h.id == id).firstOrNull;

  Future<void> openTerminal(HostDef h) async {
    if (h.missing.isNotEmpty) return; // the buttons are disabled: required fields are empty
    disconnectedByUser = false;
    // persistent sessions: the smallest number no open terminal to this host uses (so a session left on the server,
    // after closing a terminal or quitting, is found again)
    final used = {for (final t in terminals) if (t.host.id == h.id) t.sessionNumber};
    var n = 1;
    while (used.contains(n)) {
      n++;
    }
    final t = SshTerminal(this, h, sessionNumber: n);
    terminals.add(t);
    currentTerminal = terminals.length - 1;
    saveSessions();
    tab = 'terminal';
    notifyListeners();
    await t.open();
  }

  void closeTerminal(SshTerminal t) {
    t.close();
    t.deleteScreen();
    terminals.remove(t);
    if (currentTerminal >= terminals.length) currentTerminal = terminals.isEmpty ? 0 : terminals.length - 1;
    saveSessions();
    notifyListeners();
  }

  void selectTerminal(int i) {
    currentTerminal = i;
    saveSessions();
    notifyListeners();
  }

  /// Drag and drop of a tab: the tab at [from] goes to the place of the tab at [to].
  void moveTerminal(int from, int to) {
    if (from == to || from < 0 || to < 0 || from >= terminals.length || to >= terminals.length) return;
    final current = terminals[currentTerminal.clamp(0, terminals.length - 1)];
    final t = terminals.removeAt(from);
    terminals.insert(to, t);
    currentTerminal = terminals.indexOf(current);
    saveSessions();
    notifyListeners();
  }

  /// A tab for a persistent session found on the server (or remembered), if it has none yet.
  void addDetachedSession(HostDef h, int n) {
    if (terminals.any((t) => t.host.id == h.id && t.sessionNumber == n)) return;
    terminals.add(SshTerminal(this, h, sessionNumber: n, detached: true));
    saveSessions();
    notifyListeners();
  }

  /// Remembers the tabs of persistent sessions (not the ended ones), to show them again at the next launch.
  void saveSessions() {
    final list = [
      for (final t in terminals)
        if (t.persistent && t.state != TermState.closed && t.state != TermState.failed && hostById(t.host.id) != null)
          {'host': t.host.id, 'n': t.sessionNumber},
    ];
    final cur = terminals.isEmpty ? null : terminals[currentTerminal.clamp(0, terminals.length - 1)];
    final selected = cur != null && cur.persistent && hostById(cur.host.id) != null ? {'host': cur.host.id, 'n': cur.sessionNumber} : null;
    if (jsonEncode(list) == jsonEncode(settings.sessions) && jsonEncode(selected) == jsonEncode(settings.currentSession)) return;
    settings.sessions = list;
    settings.currentSession = selected;
    store.save();
  }

  void _restoreSessions() {
    for (final e in settings.sessions) {
      final h = hostById(e['host'] as String?);
      final n = e['n'] as int?;
      if (h == null || n == null || h.persist == 'off') continue;
      if (terminals.any((t) => t.host.id == h.id && t.sessionNumber == n)) continue;
      terminals.add(SshTerminal(this, h, sessionNumber: n, detached: true));
    }
    final sel = settings.currentSession;
    if (sel != null) {
      final i = terminals.indexWhere((t) => t.host.id == sel['host'] && t.sessionNumber == sel['n']);
      if (i >= 0) currentTerminal = i;
    }
  }

  void selectTab(String t) {
    tab = t;
    notifyListeners();
  }

  void changed() => notifyListeners();

  // ------------------------------------------------------------------ events

  void log(String message, [LogKind kind = LogKind.info]) {
    logs.add(LogEntry(message, kind: kind));
    if (logs.length > 2000) logs.removeRange(0, logs.length - 2000);
    notifyListeners();
  }

  TunnelDef? _tunnelByLabel(String label) =>
      label.startsWith('tun:') ? store.tunnels.where((t) => t.label == label).firstOrNull : null;

  void _onEvent(vod.UiEvent e) {
    switch (e) {
      case vod.UiEvent_Log(:final message, :final verbose):
        if (!verbose || settings.verbose) log(message);
      case vod.UiEvent_Probed(:final encoding, :final size):
        this.encoding = '$encoding $size';
        log('Sondage : $encoding $size retenu');
      case vod.UiEvent_SessionConnecting():
        session = SessionState.connecting;
        resolverInUse = settings.resolver.isEmpty ? (vod.systemResolver() ?? 'système') : settings.resolver;
        log('Ouverture de la session DNS (résolveur $resolverInUse)…');
      case vod.UiEvent_SessionOpened(:final sessionId, :final anonymous, :final lifetimeSeconds, :final allowedPorts):
        session = SessionState.open;
        disconnectedByUser = false;
        this.sessionId = sessionId;
        sessionStart = DateTime.now();
        anonymousSession = anonymous;
        this.lifetimeSeconds = lifetimeSeconds;
        this.allowedPorts = allowedPorts.toList();
        log(anonymous
            ? 'Session anonyme $sessionId ouverte : ssh seulement, ${lifetimeSeconds ?? 120} s par connexion'
            : 'Session $sessionId ouverte, ports autorisés : ${allowedPorts.join(' ')}', LogKind.ok);
      case vod.UiEvent_SessionClosed(:final reason, :final error):
        session = SessionState.idle;
        sessionId = null;
        _streams.clear();
        if (_reopenAfterClose) {
          _reopenAfterClose = false;
          log('Session fermée pour changer de résolveur ou d’encodage : réouverture');
          Future<void>.delayed(const Duration(milliseconds: 300), connectNow);
          notifyListeners();
          return;
        }
        log(error ? 'Échec de la session : $reason' : 'Session fermée : $reason', error ? LogKind.error : LogKind.info);
        final byUser = reason == 'disconnected' || reason.startsWith('no connection for');
        if (!byUser && anonymousSession && reason.contains('expired')) {
          log('Session anonyme terminée : durée maximale atteinte. Renseignez votre jeton dans Réglages › Compte VPN-over-DNS '
              'pour des sessions sans limite.', LogKind.warn);
          notifier?.call('session', 'Session anonyme terminée',
              'Durée maximale de la session anonyme atteinte. Avec votre jeton (Réglages › Compte VPN-over-DNS), les sessions n’ont pas de limite.');
        } else if (!byUser) {
          notifier?.call('session', error ? 'Connexion DNS impossible' : 'Session DNS fermée', reason);
          // connections were open: reopen at once (the core would otherwise wait for a new local connection)
          if (settings.autoReconnect && _streamsBeforeClose > 0 && !reason.contains('quota') && !reason.contains('expired')) {
            log('Reconnexion automatique…');
            Future<void>.delayed(const Duration(seconds: 2), connectNow);
          }
        }
        _streamsBeforeClose = 0;
      case vod.UiEvent_ServerMessage(:final text):
        log('Message du serveur : $text', LogKind.warn);
        notifier?.call('msg:$text', 'Message du serveur VPN-over-DNS', text);
      case vod.UiEvent_Listening(:final label, :final bind, :final localPort, :final target):
        final w = _waitingForwards.remove(label);
        if (w != null) {
          w.complete(localPort);
        } else {
          final t = _tunnelByLabel(label);
          if (t != null) {
            final st = tunnelStatus[t.id] ??= TunnelStatus();
            st
              ..listening = true
              ..error = null
              ..bind = bind
              ..localPort = localPort;
            log('Tunnel « ${t.name} » en écoute sur $bind:$localPort → $target');
          }
        }
      case vod.UiEvent_ForwardFailed(:final label, :final bind, :final error):
        final w = _waitingForwards.remove(label);
        if (w != null) {
          w.completeError(error);
        } else {
          final t = _tunnelByLabel(label);
          if (t != null) (tunnelStatus[t.id] ??= TunnelStatus()).error = error;
          log('Écoute impossible sur $bind : $error', LogKind.error);
          notifier?.call('fwd:$label', 'Tunnel indisponible', '${t?.name ?? bind} : $error');
        }
      case vod.UiEvent_ForwardRemoved():
        break;
      case vod.UiEvent_StreamOpened(:final stream, :final target):
        _streams[stream] = (target, DateTime.now());
        if (settings.verbose) log('Flux $stream connecté à $target');
      case vod.UiEvent_StreamRefused(:final target, :final reason):
        log('Connexion à $target refusée par le serveur : $reason', LogKind.error);
        notifier?.call('refused:$target', 'Connexion refusée', '$target : $reason');
      case vod.UiEvent_StreamClosed(:final stream):
        _streams.remove(stream);
      case vod.UiEvent_Stats(:final stats):
        _onStats(stats);
      case vod.UiEvent_Quota(:final usedBytes, :final quotaBytes):
        quotaUsed = usedBytes.toInt();
        quotaLimit = quotaBytes.toInt();
      case vod.UiEvent_Closed(:final error):
        session = SessionState.idle;
        if (error != null) log('Service arrêté : $error', LogKind.error);
    }
    notifyListeners();
  }

  void _onStats(vod.UiStats s) {
    final now = DateTime.now();
    final c = _Counters(s.bytesUp.toInt(), s.bytesDown.toInt(), s.queries.toInt(), s.lost.toInt(), now);
    final last = _last;
    if (last != null && c.down >= last.down && c.up >= last.up && c.queries >= last.queries) {
      final dt = now.difference(last.time).inMilliseconds / 1000.0;
      if (dt > 0.2) {
        downRate = (c.down - last.down) * 8 / 1000 / dt;
        upRate = (c.up - last.up) * 8 / 1000 / dt;
        final dq = c.queries - last.queries;
        queriesPerSecond = dq / dt;
        lossPercent = dq > 0 ? 100.0 * (c.lost - last.lost) / dq : 0;
        _push(downRate, upRate);
        _lastStats = now;
      }
    }
    _last = c;
    srttMs = s.srttMs;
    inFlight = s.inFlight;
    streams = s.streams;
    if (session == SessionState.open) _streamsBeforeClose = s.streams;
    for (final f in s.forwards) {
      forwardStats[f.label] = f;
    }
  }

  void _push(double down, double up) {
    final now = DateTime.now();
    if (now.difference(_minute.start) >= const Duration(minutes: 1)) {
      if (_minute.n > 0) _minutes.add(_minute);
      if (_minutes.length > 31 * 1440) _minutes.removeAt(0);
      _minute = _Minute(now);
    }
    _minute.add(down, up);
    downHistory
      ..removeAt(0)
      ..add(down);
    upHistory
      ..removeAt(0)
      ..add(up);
  }

  /// Development only: a day and a half of made-up traffic, to look at the graphs.
  void debugFillHistory() {
    final now = DateTime.now();
    final rnd = math.Random(7);
    for (var m = 36 * 60; m > 0; m--) {
      final x = _Minute(now.subtract(Duration(minutes: m)));
      final busy = (m ~/ 90) % 3 == 0;
      for (var i = 0; i < 60; i++) {
        final d = busy ? 800 + rnd.nextDouble() * 1200 : rnd.nextDouble() * 20;
        x.add(d, d / 6);
      }
      _minutes.add(x);
    }
    for (var i = 0; i < 60; i++) {
      final d = 200 + rnd.nextDouble() * 1600;
      _push(d, d / 5);
    }
  }

  /// Rates over a window, as a fixed number of slots (null: the application was not running yet).
  RateHistory history(HistoryWindow w) {
    if (w == HistoryWindow.minute) {
      return RateHistory(downHistory, upHistory, downHistory.fold(0.0, math.max), upHistory.fold(0.0, math.max),
          const Duration(seconds: 60), DateTime.now());
    }
    final all = [..._minutes, if (_minute.n > 0) _minute];
    final span = switch (w) {
      HistoryWindow.hour => 60,
      HistoryWindow.day => 1440,
      _ => math.max(1, all.length),
    };
    final slots = switch (w) {
      HistoryWindow.hour => 60,
      HistoryWindow.day => 96, // 15 minutes each
      _ => math.min(span, 120),
    };
    final recent = all.length > span ? all.sublist(all.length - span) : all;
    final lead = span - recent.length; // minutes of the window before the launch
    final down = <double?>[], up = <double?>[];
    var peakDown = 0.0, peakUp = 0.0;
    for (var i = 0; i < slots; i++) {
      final from = i * span ~/ slots, to = math.max(from + 1, (i + 1) * span ~/ slots);
      var n = 0;
      var sd = 0.0, su = 0.0;
      for (var m = from; m < to; m++) {
        if (m < lead) continue;
        final x = recent[m - lead];
        sd += x.downSum / x.n;
        su += x.upSum / x.n;
        n++;
      }
      down.add(n == 0 ? null : sd / n);
      up.add(n == 0 ? null : su / n);
    }
    for (final x in recent) {
      peakDown = math.max(peakDown, x.downMax);
      peakUp = math.max(peakUp, x.upMax);
    }
    return RateHistory(down, up, peakDown, peakUp, Duration(minutes: span), DateTime.now());
  }

  int _ticks = 0;

  /// Saves the screens of the persistent sessions (when quitting).
  void saveScreens() {
    for (final t in terminals) {
      if (t.state == TermState.open) t.saveScreen();
    }
  }

  void _tick() {
    if (++_ticks % 20 == 0) {
      for (final t in terminals) {
        t.saveScreenIfChanged();
      }
    }
    if (DateTime.now().difference(_lastStats) > const Duration(milliseconds: 1600)) {
      downRate = 0;
      upRate = 0;
      queriesPerSecond = 0;
      _push(0, 0);
      if (session != SessionState.open) _last = null;
    }
    notifyListeners();
  }

  @override
  void dispose() {
    _ticker?.cancel();
    _sub?.cancel();
    for (final t in terminals) {
      t.close();
    }
    super.dispose();
  }

  /// The public key next to a private key file (`.pub`).
  static Future<String?> publicKey(String keyPath) async {
    final f = File('${expandHome(keyPath)}.pub');
    return await f.exists() ? (await f.readAsString()).trim() : null;
  }

  /// A new ed25519 key at [stored] (a config path, ~/... allowed) with [passphrase]; an existing file is never
  /// overwritten. Returns the message to show.
  static Future<String> generateKey(String stored, String passphrase) async {
    final path = expandHome(stored);
    if (await File(path).exists()) return '${shownPath(stored)} existe déjà : gardée (pas écrasée)';
    await File(path).parent.create(recursive: true);
    final r = await Process.run('ssh-keygen', ['-t', 'ed25519', '-f', path, '-N', passphrase, '-C', 'vpnoverdns-app']);
    if (r.exitCode != 0) return 'ssh-keygen a échoué : ${r.stderr}';
    return 'Clé créée : ${shownPath(stored)}';
  }
}

class _Counters {
  _Counters(this.up, this.down, this.queries, this.lost, this.time);
  final int up, down, queries, lost;
  final DateTime time;
}
