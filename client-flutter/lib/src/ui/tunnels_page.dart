import 'package:flutter/material.dart';

import '../rust/api/vod.dart' as vod;
import '../app_state.dart';
import '../model.dart';
import 'theme.dart';
import 'widgets.dart';

class TunnelsPage extends StatelessWidget {
  const TunnelsPage({super.key, required this.app});
  final AppState app;

  @override
  Widget build(BuildContext context) {
    final refused = app.allowedPorts.isEmpty ? <TunnelDef>[] : app.store.tunnels.where((t) => !app.allowedPorts.contains(t.port)).toList();
    return ListView(padding: const EdgeInsets.all(24), children: [
      Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Tunnels permanents', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
            SizedBox(height: 4),
            Text(
              'Les tunnels « au démarrage » écoutent dès le lancement de l’application. La session DNS n’est ouverte qu’à '
              'la première connexion locale, puis refermée après quelques minutes sans connexion.',
              style: TextStyle(fontSize: 13, color: C.muted, height: 1.5),
            ),
          ]),
        ),
        const SizedBox(width: 16),
        PrimaryButton('+ Nouveau tunnel', onPressed: () => _edit(context, null)),
      ]),
      const SizedBox(height: 16),
      Container(
        decoration: BoxDecoration(border: Border.all(color: C.border), borderRadius: BorderRadius.circular(14)),
        clipBehavior: Clip.antiAlias,
        child: Column(children: [
          _header(),
          if (app.store.tunnels.isEmpty)
            const Padding(
              padding: EdgeInsets.all(24),
              child: Text('Aucun tunnel. Exemple : port local 2222 vers mon-serveur.example.com:22.', style: TextStyle(color: C.muted)),
            ),
          for (final t in app.store.tunnels) _row(context, t),
        ]),
      ),
      for (final t in refused) ...[
        const SizedBox(height: 12),
        Banner2(text: '« ${t.name} » : votre compte n’autorise que les ports ${app.allowedPorts.join(', ')} (le port ${t.port} sera refusé). '
            'Les ports se règlent sur le portail.'),
      ],
    ]);
  }

  static const _cols = [3, 3, 4, 2, 3, 4];

  Widget _cell(int i, Widget w) => Expanded(flex: _cols[i], child: Padding(padding: const EdgeInsets.symmetric(horizontal: 8), child: w));

  Widget _header() => Container(
        color: C.card,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
        child: Row(children: [
          for (final (i, h) in ['Nom', 'Écoute locale', 'Destination', 'Au démarrage', 'État', 'Trafic'].indexed)
            _cell(i, Text(h, style: const TextStyle(fontSize: 13, color: C.muted, fontWeight: FontWeight.w500))),
          const SizedBox(width: 88),
        ]),
      );

  /// Anonymous mode: time left on the oldest connection of the tunnel (each one is cut after its own delay).
  String _anonLeft(vod.UiForwardStats fs) {
    final left = app.anonymousLeft(app.oldestStream(fs.target));
    return left == null ? '' : ' · coupure ${left ~/ 60}:${(left % 60).toString().padLeft(2, '0')}';
  }

  Widget _row(BuildContext context, TunnelDef t) {
    final st = app.tunnelStatus[t.id];
    final fs = app.forwardStats[t.label];
    final (Color dot, String state) = switch ((t.autoStart, st)) {
      (false, _) => (C.dim, 'arrêté'),
      (true, TunnelStatus(error: final e?)) => (C.red, e.contains('in use') || e.contains('utilis') ? 'port local occupé' : 'erreur'),
      (true, TunnelStatus(listening: true)) when (fs?.active ?? 0) > 0 => (C.green, '${fs!.active} connexion${fs.active > 1 ? 's' : ''}${_anonLeft(fs)}'),
      (true, TunnelStatus(listening: true)) => (C.blue, 'en écoute'),
      _ => (C.dim, '…'),
    };
    return Container(
      decoration: const BoxDecoration(border: Border(top: BorderSide(color: C.border))),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      child: Row(children: [
        _cell(0, Text(t.name, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 13))),
        _cell(1, Text('${t.bindAddress}:${t.localPort}', style: mono(size: 13))),
        _cell(2, Text('${t.host}:${t.port}', overflow: TextOverflow.ellipsis, style: mono(size: 13, color: C.text2))),
        _cell(3, Align(alignment: Alignment.centerLeft, child: Switch(value: t.autoStart, onChanged: (v) => app.toggleTunnel(t, v)))),
        _cell(4, Tooltip(
          message: st?.error ?? (app.anonymousSession ? app.anonymousLimitText : ''),
          child: Row(children: [Dot(dot), const SizedBox(width: 8), Flexible(child: Text(state, style: TextStyle(fontSize: 13, color: dot == C.red ? C.redText : C.text2)))]),
        )),
        _cell(5, Text(fs == null ? '—' : '↓ ${fmtBytes(fs.bytesDown.toInt())}  ↑ ${fmtBytes(fs.bytesUp.toInt())}',
            maxLines: 1, softWrap: false, overflow: TextOverflow.fade, style: mono(size: 12.5, color: C.muted))),
        SizedBox(
          width: 88,
          child: Row(children: [
            IconButton(tooltip: 'Modifier', onPressed: () => _edit(context, t), icon: const Icon(Icons.edit_outlined, size: 17, color: C.muted)),
            IconButton(
              tooltip: 'Supprimer',
              onPressed: () async {
                if (await confirm(context, 'Supprimer le tunnel ?', '« ${t.name} » ne sera plus en écoute.', ok: 'Supprimer')) {
                  app.deleteTunnel(t);
                }
              },
              icon: const Icon(Icons.delete_outline, size: 17, color: C.muted),
            ),
          ]),
        ),
      ]),
    );
  }

  Future<void> _edit(BuildContext context, TunnelDef? t) async {
    final r = await showDialog<TunnelDef>(context: context, builder: (_) => _TunnelDialog(t));
    if (r != null) await app.saveTunnel(r, previous: t);
  }
}

class _TunnelDialog extends StatefulWidget {
  const _TunnelDialog(this.t);
  final TunnelDef? t;

  @override
  State<_TunnelDialog> createState() => _TunnelDialogState();
}

class _TunnelDialogState extends State<_TunnelDialog> {
  late final name = TextEditingController(text: widget.t?.name ?? '');
  late final bind = TextEditingController(text: widget.t?.bindAddress ?? '127.0.0.1');
  late final local = TextEditingController(text: widget.t == null ? '' : '${widget.t!.localPort}');
  late final host = TextEditingController(text: widget.t?.host ?? '');
  late final port = TextEditingController(text: '${widget.t?.port ?? 22}');
  late bool auto = widget.t?.autoStart ?? true;
  String? error;

  void _save() {
    final lp = int.tryParse(local.text.trim());
    final rp = int.tryParse(port.text.trim());
    if (name.text.trim().isEmpty || host.text.trim().isEmpty) return setState(() => error = 'Nom et destination obligatoires');
    if (lp == null || lp < 1 || lp > 65535 || rp == null || rp < 1 || rp > 65535) return setState(() => error = 'Ports entre 1 et 65535');
    Navigator.pop(
      context,
      TunnelDef(
        id: widget.t?.id,
        name: name.text.trim(),
        bindAddress: bind.text.trim().isEmpty ? '127.0.0.1' : bind.text.trim(),
        localPort: lp,
        host: host.text.trim(),
        port: rp,
        autoStart: auto,
      ),
    );
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
        title: Text(widget.t == null ? 'Nouveau tunnel' : 'Modifier le tunnel', style: const TextStyle(fontSize: 18)),
        content: SizedBox(
          width: 520,
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            LabeledField(label: 'Nom', controller: name, hint: 'SSH maison'),
            const SizedBox(height: 12),
            Row(children: [
              Expanded(flex: 3, child: LabeledField(label: 'Adresse d’écoute', controller: bind, monospace: true)),
              const SizedBox(width: 12),
              Expanded(flex: 2, child: LabeledField(label: 'Port local', controller: local, monospace: true, hint: '2222')),
            ]),
            const SizedBox(height: 4),
            const Text('127.0.0.1 : cette machine seulement ; 0.0.0.0 : tout le réseau local.', style: TextStyle(fontSize: 12, color: C.muted)),
            const SizedBox(height: 12),
            Row(children: [
              Expanded(flex: 3, child: LabeledField(label: 'Destination (nom ou adresse)', controller: host, monospace: true, hint: 'serveur.example.com')),
              const SizedBox(width: 12),
              Expanded(flex: 2, child: LabeledField(label: 'Port', controller: port, monospace: true)),
            ]),
            const SizedBox(height: 12),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              value: auto,
              onChanged: (v) => setState(() => auto = v),
              title: const Text('Écouter au démarrage de l’application', style: TextStyle(fontSize: 14)),
            ),
            if (error != null) Text(error!, style: const TextStyle(color: C.redText, fontSize: 13)),
          ]),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Annuler')),
          FilledButton(onPressed: _save, child: const Text('Enregistrer')),
        ],
      );
}
