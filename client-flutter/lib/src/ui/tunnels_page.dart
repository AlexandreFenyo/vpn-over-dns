import 'package:flutter/material.dart';

import '../rust/api/vod.dart' as vod;
import '../app_state.dart';
import '../l10n.dart';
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
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(tr.permanentTunnels, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
            const SizedBox(height: 4),
            Text(
              tr.tunnelsIntro,
              style: const TextStyle(fontSize: 13, color: C.muted, height: 1.5),
            ),
          ]),
        ),
        const SizedBox(width: 16),
        PrimaryButton(tr.newTunnelButton, onPressed: () => _edit(context, null)),
      ]),
      const SizedBox(height: 16),
      Container(
        decoration: BoxDecoration(border: Border.all(color: C.border), borderRadius: BorderRadius.circular(14)),
        clipBehavior: Clip.antiAlias,
        child: Column(children: [
          _header(),
          if (app.store.tunnels.isEmpty)
            Padding(
              padding: const EdgeInsets.all(24),
              child: Text(tr.noTunnelExample, style: const TextStyle(color: C.muted)),
            ),
          for (final t in app.store.tunnels) _row(context, t),
        ]),
      ),
      for (final t in refused) ...[
        const SizedBox(height: 12),
        Banner2(text: tr.portsRefused(t.name, app.allowedPorts.join(', '), t.port)),
      ],
    ]);
  }

  static const _cols = [3, 3, 4, 2, 3, 4];

  Widget _cell(int i, Widget w) => Expanded(flex: _cols[i], child: Padding(padding: const EdgeInsets.symmetric(horizontal: 8), child: w));

  Widget _header() => Container(
        color: C.card,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
        child: Row(children: [
          for (final (i, h) in [tr.colName, tr.colLocal, tr.colDest, tr.colAuto, tr.colState, tr.colTraffic].indexed)
            _cell(i, Text(h, style: const TextStyle(fontSize: 13, color: C.muted, fontWeight: FontWeight.w500))),
          const SizedBox(width: 88),
        ]),
      );

  /// Anonymous mode: time left on the oldest connection of the tunnel (each one is cut after its own delay).
  String _anonLeft(vod.UiForwardStats fs) {
    final left = app.anonymousLeft(app.oldestStream(fs.target));
    return left == null ? '' : tr.cutSuffix('${left ~/ 60}:${(left % 60).toString().padLeft(2, '0')}');
  }

  Widget _row(BuildContext context, TunnelDef t) {
    final st = app.tunnelStatus[t.id];
    final fs = app.forwardStats[t.label];
    final (Color dot, String state) = switch ((t.autoStart, st)) {
      (false, _) => (C.dim, tr.stoppedLower),
      (true, TunnelStatus(error: final e?)) => (C.red, e.contains('in use') || e.contains('utilis') ? tr.portBusy : tr.errorLower),
      (true, TunnelStatus(listening: true)) when (fs?.active ?? 0) > 0 => (C.green, '${tr.connectionsCount(fs!.active)}${_anonLeft(fs)}'),
      (true, TunnelStatus(listening: true)) => (C.blue, tr.listeningLower),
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
            IconButton(tooltip: tr.edit, onPressed: () => _edit(context, t), icon: const Icon(Icons.edit_outlined, size: 17, color: C.muted)),
            IconButton(
              tooltip: tr.delete,
              onPressed: () async {
                if (await confirm(context, tr.deleteTunnelTitle, tr.deleteTunnelBody(t.name), ok: tr.delete)) {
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
    if (name.text.trim().isEmpty || host.text.trim().isEmpty) return setState(() => error = tr.nameDestRequired);
    if (lp == null || lp < 1 || lp > 65535 || rp == null || rp < 1 || rp > 65535) return setState(() => error = tr.portsBetween);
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
        title: Text(widget.t == null ? tr.newTunnelTitle : tr.editTunnelTitle, style: const TextStyle(fontSize: 18)),
        content: SizedBox(
          width: 520,
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            LabeledField(label: tr.colName, controller: name, hint: tr.tunnelNameHint),
            const SizedBox(height: 12),
            Row(children: [
              Expanded(flex: 3, child: LabeledField(label: tr.bindAddress, controller: bind, monospace: true)),
              const SizedBox(width: 12),
              Expanded(flex: 2, child: LabeledField(label: tr.localPort, controller: local, monospace: true, hint: '2222')),
            ]),
            const SizedBox(height: 4),
            Text(tr.bindHelp, style: const TextStyle(fontSize: 12, color: C.muted)),
            const SizedBox(height: 12),
            Row(children: [
              Expanded(flex: 3, child: LabeledField(label: tr.destination, controller: host, monospace: true, hint: 'serveur.example.com')),
              const SizedBox(width: 12),
              Expanded(flex: 2, child: LabeledField(label: tr.port, controller: port, monospace: true)),
            ]),
            const SizedBox(height: 12),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              value: auto,
              onChanged: (v) => setState(() => auto = v),
              title: Text(tr.listenAtStart, style: const TextStyle(fontSize: 14)),
            ),
            if (error != null) Text(error!, style: const TextStyle(color: C.redText, fontSize: 13)),
          ]),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(tr.cancel)),
          FilledButton(onPressed: _save, child: Text(tr.save)),
        ],
      );
}
