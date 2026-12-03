import 'package:flutter/material.dart';

import '../l10n.dart';
import 'theme.dart';

/// Shows, when the mouse rests on [child], what the DNS encodings are and what they change, with the encoding in
/// use ([current], e.g. "txt-raw 1232") highlighted.
class EncodingHelp extends StatelessWidget {
  const EncodingHelp({super.key, required this.child, this.current = ''});
  final Widget child;
  final String current;

  @override
  Widget build(BuildContext context) => Tooltip(
        richMessage: WidgetSpan(child: _EncodingCard(current: current)),
        waitDuration: const Duration(milliseconds: 350),
        showDuration: const Duration(seconds: 30),
        preferBelow: true,
        verticalOffset: 22,
        padding: EdgeInsets.zero,
        decoration: BoxDecoration(
          color: C.card2,
          border: Border.all(color: C.border2),
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [BoxShadow(color: Color(0x99000000), blurRadius: 24, offset: Offset(0, 8))],
        ),
        child: MouseRegion(cursor: SystemMouseCursors.help, child: child),
      );
}

class _EncodingCard extends StatelessWidget {
  const _EncodingCard({required this.current});
  final String current;

  static List<(String, String, String, String, String)> get _rows => [
        ('txt-raw', 'TXT', '≈ 1 120', '≈ 380', tr.encRowRaw),
        ('txt-b64', 'TXT', '≈ 840', '≈ 280', tr.encRowB64),
        ('aaaa', 'AAAA', '≈ 640', '≈ 200', tr.encRowAaaa),
        ('a', 'A', '≈ 250', '≈ 80', tr.encRowA),
      ];

  @override
  Widget build(BuildContext context) {
    final parts = current.split(' ');
    final name = parts.first;
    final size = parts.length > 1 ? parts[1] : '';
    const small = TextStyle(fontSize: 12, color: C.text2, height: 1.4);
    TextStyle head() => TextStyle(fontSize: 10.5, color: C.muted, letterSpacing: latinScript ? 0.6 : 0);
    return Container(
      width: 430,
      padding: const EdgeInsets.all(16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
        Text(tr.encTitle, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: C.text)),
        const SizedBox(height: 6),
        Text(tr.encIntro, style: small),
        const SizedBox(height: 12),
        Table(
          columnWidths: const {0: IntrinsicColumnWidth(), 1: IntrinsicColumnWidth(), 2: IntrinsicColumnWidth(), 3: IntrinsicColumnWidth()},
          defaultVerticalAlignment: TableCellVerticalAlignment.middle,
          children: [
            TableRow(children: [
              _cell(Text(tr.metricEncoding.toUpperCase(), style: head())),
              _cell(Text(tr.encType.toUpperCase(), style: head())),
              _cell(Text('1232', style: head()), right: true),
              _cell(Text('512', style: head()), right: true),
            ]),
            for (final (n, type, big, little, _) in _rows)
              TableRow(
                decoration: n == name ? BoxDecoration(color: C.accent.withValues(alpha: 0.14), borderRadius: BorderRadius.circular(6)) : null,
                children: [
                  _cell(Text(n, style: mono(size: 12.5, color: n == name ? C.accent : C.text, weight: FontWeight.w600))),
                  _cell(Text(type, style: mono(size: 12, color: C.muted))),
                  _cell(Text(tr.bytesB(big), style: mono(size: 12, color: n == name && size == '1232' ? C.accent : C.text2)), right: true),
                  _cell(Text(tr.bytesB(little), style: mono(size: 12, color: n == name && size == '512' ? C.accent : C.text2)), right: true),
                ],
              ),
          ],
        ),
        const SizedBox(height: 4),
        for (final (n, _, _, _, what) in _rows)
          Padding(
            padding: const EdgeInsets.only(top: 3),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              SizedBox(width: 64, child: Text(n, style: mono(size: 11.5, color: n == name ? C.accent : C.muted))),
              Expanded(child: Text(what, style: small)),
            ]),
          ),
        const SizedBox(height: 10),
        Text.rich(TextSpan(style: small, children: [
          TextSpan(text: tr.encThroughputHead, style: const TextStyle(fontWeight: FontWeight.w600, color: C.text)),
          TextSpan(text: tr.encThroughputBody),
        ])),
        const SizedBox(height: 6),
        Text.rich(TextSpan(style: small, children: [
          TextSpan(text: tr.enc1232Head, style: const TextStyle(fontWeight: FontWeight.w600, color: C.text)),
          TextSpan(text: tr.enc1232Body),
        ])),
        const SizedBox(height: 6),
        Text.rich(TextSpan(style: small, children: [
          TextSpan(text: tr.encForceHead, style: const TextStyle(fontWeight: FontWeight.w600, color: C.text)),
          TextSpan(text: tr.encForceBody),
        ])),
        if (current.isEmpty) ...[
          const SizedBox(height: 10),
          Text(tr.encNoSession,
              style: const TextStyle(fontSize: 12, color: C.muted, fontStyle: FontStyle.italic)),
        ],
      ]),
    );
  }

  static Widget _cell(Widget child, {bool right = false}) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Align(alignment: right ? Alignment.centerRight : Alignment.centerLeft, child: child),
      );
}
