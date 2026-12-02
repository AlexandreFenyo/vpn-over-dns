import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../app_state.dart';
import '../rust/api/vod.dart' as vod;
import 'theme.dart';
import 'widgets.dart';

/// First launch: account token or anonymous trial, and a test of the DNS path.
class Onboarding extends StatefulWidget {
  const Onboarding({super.key, required this.app});
  final AppState app;

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  bool anonymous = false;
  final token = TextEditingController();
  String? error;
  vod.RttReport? test;
  bool testing = true;

  @override
  void initState() {
    super.initState();
    vod.measureResolver(count: 10).then((r) {
      if (mounted) {
        setState(() {
          test = r;
          testing = false;
        });
      }
    });
  }

  Future<void> _continue() async {
    final app = widget.app;
    if (!anonymous) {
      try {
        vod.checkToken(token: token.text.trim());
      } catch (_) {
        setState(() => error = 'Jeton invalide : il commence par vod3_ et vient du portail');
        return;
      }
      await app.setToken(token.text.trim());
    }
    app.settings
      ..anonymous = anonymous
      ..onboarded = true;
    await app.applySettings();
  }

  Widget _card(bool anon, String title, String text) {
    final on = anonymous == anon;
    return Expanded(
      child: OutlinedButton(
        onPressed: () => setState(() => anonymous = anon),
        style: OutlinedButton.styleFrom(
          alignment: Alignment.topLeft,
          padding: const EdgeInsets.all(18),
          backgroundColor: on ? const Color(0xFF1A1712) : C.card,
          side: BorderSide(color: on ? C.accent : C.border, width: 2),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          minimumSize: const Size(0, 120),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: C.bright)),
          const SizedBox(height: 8),
          Text(text, style: const TextStyle(fontSize: 13, color: Color(0xFFA4AEC2), height: 1.5)),
        ]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = test;
    final ok = t != null && t.error == null && t.answered > 0;
    return Center(
      child: Container(
        width: 760,
        padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 40),
        decoration: BoxDecoration(color: C.panel, border: Border.all(color: C.border), borderRadius: BorderRadius.circular(18)),
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          const Row(children: [
            Icon(Icons.speed, size: 34, color: C.accent),
            SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Bienvenue dans VPN-over-DNS', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700)),
                SizedBox(height: 4),
                Text('Vos connexions TCP passent par le DNS, là où le reste est bloqué.', style: TextStyle(color: C.muted, fontSize: 14)),
              ]),
            ),
          ]),
          const SizedBox(height: 22),
          Row(children: [
            _card(false, 'Avec mon compte', 'Tous vos ports autorisés, sans limite de durée. Créez un jeton sur le portail, puis collez-le ici.'),
            const SizedBox(width: 14),
            _card(true, 'Essai anonyme', 'Sans compte : ssh (port 22) uniquement, session coupée au bout de 2 minutes.'),
          ]),
          const SizedBox(height: 22),
          if (!anonymous) ...[
            LabeledField(
              label: 'Jeton d’API',
              controller: token,
              monospace: true,
              hint: 'vod3_xxxxxxxx_…',
              suffix: SecondaryButton('Coller', onPressed: () async {
                final d = await Clipboard.getData('text/plain');
                if (d?.text != null) token.text = d!.text!.trim();
              }),
            ),
            if (error != null) Padding(padding: const EdgeInsets.only(top: 6), child: Text(error!, style: const TextStyle(color: C.redText, fontSize: 13))),
            const SizedBox(height: 6),
            const Text('Pas encore de jeton ? Connectez-vous au portail https://www.vpnoverdns.com avec Google.',
                style: TextStyle(fontSize: 13, color: C.muted)),
          ] else
            Panel(
              child: const Text('L’essai anonyme ouvre une session de 2 minutes vers le port 22 de la machine de votre choix. '
                  'Un compte gratuit lève ces limites.', style: TextStyle(fontSize: 13, color: C.text2, height: 1.6)),
            ),
          const SizedBox(height: 22),
          Panel(
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Row(children: [
                const Expanded(child: Text('Test du chemin DNS', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600))),
                Text(
                  testing ? 'en cours…' : ok ? 'résolveur ${t.resolver} · ${t.averageMs} ms' : 'pas de réponse',
                  style: TextStyle(fontSize: 12, color: testing ? C.muted : ok ? C.greenText : C.redText),
                ),
              ]),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(3),
                child: LinearProgressIndicator(
                  value: testing ? null : 1,
                  minHeight: 6,
                  backgroundColor: const Color(0xFF1A2130),
                  color: testing ? C.accent : ok ? C.green : C.red,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                testing
                    ? 'Quelques requêtes vers le serveur VPN-over-DNS à travers votre résolveur…'
                    : ok
                        ? 'Le serveur répond à travers votre résolveur.'
                        : 'Votre résolveur ne relaie pas les requêtes du tunnel : choisissez-en un autre dans les réglages.',
                style: const TextStyle(fontSize: 12, color: C.muted),
              ),
            ]),
          ),
          const SizedBox(height: 24),
          Row(mainAxisAlignment: MainAxisAlignment.end, children: [PrimaryButton('Continuer', onPressed: _continue)]),
        ]),
      ),
    );
  }
}
