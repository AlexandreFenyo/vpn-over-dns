import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../app_state.dart';
import '../portal.dart';
import '../l10n.dart';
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
        setState(() => error = tr.tokenInvalid);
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
          Row(children: [
            const Icon(Icons.speed, size: 34, color: C.accent),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(tr.welcome, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w700)),
                const SizedBox(height: 4),
                Text(tr.welcomeSub, style: const TextStyle(color: C.muted, fontSize: 14)),
              ]),
            ),
          ]),
          const SizedBox(height: 22),
          Row(children: [
            _card(false, tr.cardAccount, tr.cardAccountText),
            const SizedBox(width: 14),
            _card(true, tr.cardAnon, tr.cardAnonText),
          ]),
          const SizedBox(height: 22),
          if (!anonymous) ...[
            LabeledField(
              label: tr.apiToken,
              controller: token,
              monospace: true,
              hint: 'vod3_xxxxxxxx_…',
              suffix: SecondaryButton(tr.paste, onPressed: () async {
                final d = await Clipboard.getData('text/plain');
                if (d?.text != null) token.text = d!.text!.trim();
              }),
            ),
            if (error != null) Padding(padding: const EdgeInsets.only(top: 6), child: Text(error!, style: const TextStyle(color: C.redText, fontSize: 13))),
            const SizedBox(height: 6),
            Text(tr.noTokenYet, style: const TextStyle(fontSize: 13, color: C.muted)),
            const SizedBox(height: 8),
            Align(alignment: AlignmentDirectional.centerStart, child: SecondaryButton(tr.openPortal, onPressed: openPortal)),
          ] else
            Panel(
              child: Text(tr.anonInfo, style: TextStyle(fontSize: 13, color: C.text2, height: 1.6)),
            ),
          const SizedBox(height: 22),
          Panel(
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Row(children: [
                Expanded(child: Text(tr.pathTest, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600))),
                Text(
                  testing ? tr.inProgress : ok ? tr.testResult(t.resolver, t.averageMs) : tr.noAnswer,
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
                    ? tr.testingText
                    : ok
                        ? tr.testOkText
                        : tr.testFailText,
                style: const TextStyle(fontSize: 12, color: C.muted),
              ),
            ]),
          ),
          const SizedBox(height: 24),
          Row(mainAxisAlignment: MainAxisAlignment.end, children: [PrimaryButton(tr.continueButton, onPressed: _continue)]),
        ]),
      ),
    );
  }
}
