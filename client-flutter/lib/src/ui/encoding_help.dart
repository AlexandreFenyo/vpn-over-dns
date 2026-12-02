import 'package:flutter/material.dart';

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

  static const _rows = [
    ('txt-raw', 'TXT', '≈ 1 120', '≈ 380', 'octets bruts : le plus rapide'),
    ('txt-b64', 'TXT', '≈ 840', '≈ 280', 'base64, si le résolveur abîme les octets non imprimables'),
    ('aaaa', 'AAAA', '≈ 640', '≈ 200', 'adresses IPv6, si les réponses TXT sont filtrées'),
    ('a', 'A', '≈ 250', '≈ 80', 'adresses IPv4 : passe partout, le plus lent'),
  ];

  @override
  Widget build(BuildContext context) {
    final parts = current.split(' ');
    final name = parts.first;
    final size = parts.length > 1 ? parts[1] : '';
    const small = TextStyle(fontSize: 12, color: C.text2, height: 1.4);
    TextStyle head() => const TextStyle(fontSize: 10.5, color: C.muted, letterSpacing: 0.6);
    return Container(
      width: 430,
      padding: const EdgeInsets.all(16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
        const Text('Encodage des réponses DNS', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: C.text)),
        const SizedBox(height: 6),
        const Text(
            'Les données qui descendent du serveur voyagent dans les réponses DNS. L’encodage dit sous quelle forme. '
            'À chaque connexion, l’application essaie du plus efficace au plus tolérant et garde le premier que '
            'votre résolveur laisse passer intact.',
            style: small),
        const SizedBox(height: 12),
        Table(
          columnWidths: const {0: IntrinsicColumnWidth(), 1: IntrinsicColumnWidth(), 2: IntrinsicColumnWidth(), 3: IntrinsicColumnWidth()},
          defaultVerticalAlignment: TableCellVerticalAlignment.middle,
          children: [
            TableRow(children: [
              _cell(Text('ENCODAGE', style: head())),
              _cell(Text('TYPE', style: head())),
              _cell(Text('1232', style: head()), right: true),
              _cell(Text('512', style: head()), right: true),
            ]),
            for (final (n, type, big, little, _) in _rows)
              TableRow(
                decoration: n == name ? BoxDecoration(color: C.accent.withValues(alpha: 0.14), borderRadius: BorderRadius.circular(6)) : null,
                children: [
                  _cell(Text(n, style: mono(size: 12.5, color: n == name ? C.accent : C.text, weight: FontWeight.w600))),
                  _cell(Text(type, style: mono(size: 12, color: C.muted))),
                  _cell(Text('$big o', style: mono(size: 12, color: n == name && size == '1232' ? C.accent : C.text2)), right: true),
                  _cell(Text('$little o', style: mono(size: 12, color: n == name && size == '512' ? C.accent : C.text2)), right: true),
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
        const Text.rich(TextSpan(style: small, children: [
          TextSpan(text: 'Débit. ', style: TextStyle(fontWeight: FontWeight.w600, color: C.text)),
          TextSpan(
              text: 'Les colonnes donnent les données utiles par réponse. Le débit descendant leur est à peu près '
                  'proportionnel : à nombre de requêtes égal, txt-raw va environ 4,5 fois plus vite que a. Le sens '
                  'montant (128 octets par requête) ne dépend pas de l’encodage.'),
        ])),
        const SizedBox(height: 6),
        const Text.rich(TextSpan(style: small, children: [
          TextSpan(text: '1232 ou 512. ', style: TextStyle(fontWeight: FontWeight.w600, color: C.text)),
          TextSpan(
              text: 'Taille de réponse que le chemin jusqu’à vous laisse passer : 1232 octets avec EDNS, 512 sinon '
                  '(environ trois fois moins de débit).'),
        ])),
        const SizedBox(height: 6),
        const Text.rich(TextSpan(style: small, children: [
          TextSpan(text: 'Forcer un encodage ', style: TextStyle(fontWeight: FontWeight.w600, color: C.text)),
          TextSpan(
              text: '(Réglages › Avancé) n’est utile que si « auto » choisit mal. Un encodage trop ambitieux pour '
                  'le résolveur donne des pertes, ou pas de connexion du tout.'),
        ])),
        if (current.isEmpty) ...[
          const SizedBox(height: 10),
          const Text('Pas de session ouverte : l’encodage sera choisi à la prochaine connexion.',
              style: TextStyle(fontSize: 12, color: C.muted, fontStyle: FontStyle.italic)),
        ],
      ]),
    );
  }

  static Widget _cell(Widget child, {bool right = false}) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Align(alignment: right ? Alignment.centerRight : Alignment.centerLeft, child: child),
      );
}
