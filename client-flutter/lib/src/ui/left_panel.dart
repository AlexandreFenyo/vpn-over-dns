import 'package:flutter/material.dart';

import '../app_state.dart';
import 'encoding_help.dart';
import 'gauge.dart';
import 'theme.dart';
import 'widgets.dart';

class LeftPanel extends StatelessWidget {
  const LeftPanel({super.key, required this.app});
  final AppState app;

  @override
  Widget build(BuildContext context) {
    final history = app.history(app.historyWindow);
    return Container(
      width: 400,
      decoration: const BoxDecoration(color: C.panel, border: Border(right: BorderSide(color: C.border))),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          _state(),
          const SizedBox(height: 8),
          _directSwitch(),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.fromLTRB(8, 8, 8, 16),
            decoration: BoxDecoration(
              gradient: const RadialGradient(center: Alignment(0, 0.1), radius: 0.9, colors: [Color(0xFF161C28), Color(0xFF10141C)]),
              border: Border.all(color: C.border),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(children: [
              SpeedGauge(down: app.downRate, up: app.upRate),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Row(children: [
                  Expanded(child: FittedBox(fit: BoxFit.scaleDown, child: _legend(C.accent, 'réception', app.downRate))),
                  const SizedBox(width: 12),
                  Expanded(child: FittedBox(fit: BoxFit.scaleDown, child: _legend(C.blue, 'émission', app.upRate))),
                ]),
              ),
            ]),
          ),
          const SizedBox(height: 16),
          Panel(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Sparkline(history: history, title: _windowMenu()),
            ]),
          ),
          const SizedBox(height: 16),
          _metrics(),
          const SizedBox(height: 16),
          _tunnels(),
          if (app.quotaLimit != null) ...[const SizedBox(height: 16), _quota()],
        ]),
      ),
    );
  }

  Widget _legend(Color c, String label, double v) => Row(children: [
        Container(width: 10, height: 10, decoration: BoxDecoration(color: c, borderRadius: BorderRadius.circular(2))),
        const SizedBox(width: 8),
        Text(label, style: const TextStyle(fontSize: 12, color: C.muted)),
        const SizedBox(width: 8),
        Text('${fmtRate(v)} kbit/s', style: mono(size: 13)),
      ]);

  Widget _state() {
    // anonymous mode: the next connection the server will cut (each one has its own limit)
    final left = app.anonymousLeft(app.oldestAnyStream);
    final ending = left != null && left <= 20;
    final (Color bg, Color border, Color dot, String title, String sub) = switch (app.session) {
      SessionState.open when app.anonymousSession => (
          ending ? C.warnBg : C.greenBg,
          ending ? C.warnBorder : C.greenBorder,
          ending ? C.accent : C.green,
          'Connecté',
          left == null
              ? 'anonyme · ${app.anonymousConnectionSeconds} s par connexion'
              : 'anonyme · coupure ${left ~/ 60}:${(left % 60).toString().padLeft(2, '0')}'
        ),
      SessionState.open => (
          C.greenBg,
          C.greenBorder,
          C.green,
          'Connecté',
          'session ${app.sessionId} · ${fmtDuration(DateTime.now().difference(app.sessionStart ?? DateTime.now()))}'
        ),
      SessionState.connecting => (const Color(0xFF1A1712), C.warnBorder, C.accent, 'Connexion…', 'sondage du résolveur'),
      SessionState.idle when app.settings.direct => (C.card, C.border, C.blue, 'SSH direct', 'sans tunnel DNS · réseau routé'),
      SessionState.idle => (C.card, C.border, C.dim, 'En veille', 'session ouverte à la première connexion'),
    };
    return Row(children: [
      Flexible(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(color: bg, border: Border.all(color: border), borderRadius: BorderRadius.circular(999)),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Dot(dot),
            const SizedBox(width: 8),
            Text(title,
                style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: ending ? C.warnText : (app.session == SessionState.open ? C.greenText : C.text))),
            const SizedBox(width: 8),
            Flexible(child: Text(sub, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12, color: C.muted))),
          ]),
        ),
      ),
      const SizedBox(width: 10),
      app.session == SessionState.idle
          ? SecondaryButton('Connecter', small: true, onPressed: app.hasCredentials && !app.settings.direct ? app.connectNow : null)
          : SecondaryButton('Déconnecter', small: true, danger: true, onPressed: app.disconnect),
    ]);
  }

  /// Direct mode (routed network): the SSH terminals connect straight to the hosts, fast; only changed while no DNS
  /// session is open.
  Widget _directSwitch() {
    final idle = app.session == SessionState.idle;
    return Tooltip(
      message: idle
          ? 'Quand le réseau est routé vers Internet : les nouveaux terminaux SSH se connectent directement aux hôtes, '
              'sans passer par le DNS (bien plus rapide). Les tunnels de l’onglet Tunnels passent toujours par le DNS.'
          : 'Déconnectez d’abord la session DNS pour passer en SSH direct',
      child: Row(children: [
        SizedBox(
          height: 28,
          child: FittedBox(
            child: Switch(value: app.settings.direct, onChanged: idle ? (v) => app.setDirect(v) : null),
          ),
        ),
        const SizedBox(width: 6),
        Flexible(
          child: Text('SSH direct, sans DNS (réseau routé)',
              overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 12.5, color: idle ? C.text2 : C.dim)),
        ),
      ]),
    );
  }

  static const _windows = {
    HistoryWindow.minute: 'Dernière minute',
    HistoryWindow.hour: 'Dernière heure',
    HistoryWindow.day: 'Dernier jour',
    HistoryWindow.all: 'Depuis le lancement',
  };

  Widget _windowMenu() => DropdownButtonHideUnderline(
        child: DropdownButton<HistoryWindow>(
          value: app.historyWindow,
          isDense: true,
          dropdownColor: C.card2,
          borderRadius: BorderRadius.circular(10),
          focusColor: Colors.transparent,
          icon: const Icon(Icons.expand_more, size: 16, color: C.muted),
          style: const TextStyle(fontSize: 12, color: C.text2),
          items: [for (final e in _windows.entries) DropdownMenuItem(value: e.key, child: Text(e.value))],
          onChanged: (w) => app.historyWindow = w!,
        ),
      );

  Widget _metrics() {
    final m = [
      ('Aller-retour', app.srttMs > 0 ? '${app.srttMs} ms' : '—'),
      ('Pertes', app.session == SessionState.open ? '${app.lossPercent.toStringAsFixed(1).replaceAll('.', ',')} %' : '—'),
      ('Requêtes/s', app.session == SessionState.open ? app.queriesPerSecond.toStringAsFixed(0) : '—'),
      ('En vol', app.session == SessionState.open ? '${app.inFlight} / ${app.settings.parallel}' : '—'),
      ('Encodage', app.encoding.isEmpty ? '—' : app.encoding),
      ('Résolveur', app.resolverInUse.isEmpty ? (app.settings.resolver.isEmpty ? 'système' : app.settings.resolver) : app.resolverInUse),
    ];
    return GridView.count(
      crossAxisCount: 3,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 8,
      crossAxisSpacing: 8,
      childAspectRatio: 1.6,
      children: [
        for (final (label, value) in m)
          _help(label, Panel(
            radius: 12,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  Text(label.toUpperCase(), maxLines: 1, style: const TextStyle(fontSize: 10.5, color: C.muted, letterSpacing: 0.8)),
                  if (label == 'Encodage') ...[const SizedBox(width: 4), const Icon(Icons.info_outline, size: 12, color: C.dim)],
                ]),
              ),
              const SizedBox(height: 3),
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(value, maxLines: 1, style: mono(size: 14.5, weight: FontWeight.w500)),
              ),
            ]),
          )),
      ],
    );
  }

  /// The encoding tile explains the encodings when the mouse rests on it.
  Widget _help(String label, Widget tile) => label == 'Encodage' ? EncodingHelp(current: app.encoding, child: tile) : tile;

  Widget _tunnels() {
    final listening = app.store.tunnels.where((t) => app.tunnelStatus[t.id]?.listening ?? false).toList();
    final active = listening.fold<int>(0, (n, t) => n + (app.forwardStats[t.label]?.active ?? 0));
    return Panel(
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(children: [
          const Text('Tunnels', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
          const Spacer(),
          Text('${listening.length} en écoute · $active connexion${active > 1 ? 's' : ''}', style: const TextStyle(fontSize: 12, color: C.muted)),
        ]),
        if (listening.isEmpty)
          const Padding(
            padding: EdgeInsets.only(top: 10),
            child: Text('Aucun tunnel en écoute', style: TextStyle(fontSize: 12.5, color: C.dim)),
          ),
        for (final t in listening)
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Row(children: [
              Dot((app.forwardStats[t.label]?.active ?? 0) > 0 ? C.green : C.blue),
              const SizedBox(width: 10),
              Text(':${app.tunnelStatus[t.id]!.localPort}', style: mono(size: 13)),
              const SizedBox(width: 8),
              const Text('→', style: TextStyle(color: C.dim)),
              const SizedBox(width: 8),
              Expanded(child: Text('${t.host}:${t.port}', overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 13, color: C.text2))),
              Text(_activeLabel(app.forwardStats[t.label]?.active ?? 0), style: const TextStyle(fontSize: 12, color: C.muted)),
            ]),
          ),
      ]),
    );
  }

  static String _activeLabel(int n) => n == 0 ? 'en écoute' : '$n connexion${n > 1 ? 's' : ''}';

  Widget _quota() {
    final used = app.quotaUsed ?? 0, limit = app.quotaLimit ?? 1;
    final frac = limit <= 0 ? 1.0 : (used / limit).clamp(0.0, 1.0);
    final color = frac >= 0.9 ? C.red : C.blue;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Row(children: [
        const Text('Trafic du mois', style: TextStyle(fontSize: 12, color: C.muted)),
        const Spacer(),
        Text('${fmtBytes(used)} / ${fmtBytes(limit)}', style: mono(size: 12)),
      ]),
      const SizedBox(height: 6),
      ClipRRect(
        borderRadius: BorderRadius.circular(3),
        child: LinearProgressIndicator(value: frac, minHeight: 6, backgroundColor: const Color(0xFF1A2130), color: color),
      ),
      const SizedBox(height: 6),
      const Text('réception + émission dans le tunnel · remis à zéro le 1er du mois', style: TextStyle(fontSize: 11, color: C.muted)),
    ]);
  }
}
