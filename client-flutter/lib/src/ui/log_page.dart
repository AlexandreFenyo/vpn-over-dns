import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../app_state.dart';
import '../l10n.dart';
import 'theme.dart';
import 'widgets.dart';

class LogPage extends StatelessWidget {
  const LogPage({super.key, required this.app});
  final AppState app;

  static String _t(DateTime d) =>
      '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}:${d.second.toString().padLeft(2, '0')}';

  static Color _c(LogKind k) => switch (k) {
        LogKind.info => C.text2,
        LogKind.ok => C.greenText,
        LogKind.warn => C.warnText,
        LogKind.error => C.redText,
      };

  @override
  Widget build(BuildContext context) {
    final logs = app.logs.reversed.toList();
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(children: [
          Expanded(child: Text(tr.tabLog, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600))),
          SecondaryButton(tr.copyForSupport, small: true, onPressed: () {
            Clipboard.setData(ClipboardData(text: app.logs.map((l) => '${l.time.toIso8601String()} ${l.message}').join('\n')));
            toast(context, tr.logCopied);
          }),
        ]),
        const SizedBox(height: 10),
        Expanded(
          child: Container(
            decoration: BoxDecoration(color: C.terminal, border: Border.all(color: C.border), borderRadius: BorderRadius.circular(12)),
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              itemCount: logs.length,
              itemBuilder: (_, i) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(_t(logs[i].time), style: mono(size: 12.5, color: C.dim)),
                  const SizedBox(width: 14),
                  Expanded(child: SelectableText(logs[i].message, style: mono(size: 12.5, color: _c(logs[i].kind)))),
                ]),
              ),
            ),
          ),
        ),
      ]),
    );
  }
}
