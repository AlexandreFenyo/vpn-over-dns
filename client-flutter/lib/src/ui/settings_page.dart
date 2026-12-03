import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../app_state.dart';
import '../desktop.dart';
import '../portal.dart';
import '../l10n.dart';
import '../model.dart';
import '../secrets.dart';
import '../rust/api/vod.dart' as vod;
import 'encoding_help.dart';
import 'theme.dart';
import 'widgets.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key, required this.app});
  final AppState app;

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  AppState get app => widget.app;
  late final token = TextEditingController(text: app.token ?? '');
  late final custom = TextEditingController(text: _known.contains(app.settings.resolver) ? '' : app.settings.resolver);
  late final parallel = TextEditingController(text: '${app.settings.parallel}');
  late final rate = TextEditingController(text: '${app.settings.rate}');
  late final idle = TextEditingController(text: '${app.settings.idleMinutes}');
  late final keyPath = TextEditingController(text: shownPath(app.settings.defaultKeyPath));
  final passphrase = TextEditingController();
  String? publicKey;

  @override
  void initState() {
    super.initState();
    Secrets.read(Secrets.defaultKeyPassphrase).then((v) {
      if (mounted && v != null) passphrase.text = v;
    });
    _loadPublicKey();
  }

  /// ssh-ed25519 AAAA…xyz comment: the start and the end of the key.
  static String _short(String k) {
    final p = k.split(' ');
    if (p.length < 2 || p[1].length < 24) return k;
    return '${p[0]} ${p[1].substring(0, 12)}…${p[1].substring(p[1].length - 8)}${p.length > 2 ? ' ${p.sublist(2).join(' ')}' : ''}';
  }

  /// A new key at the path of the field (default name when empty), with the passphrase of the field.
  Future<void> _generate() async {
    final typed = keyPath.text.trim();
    final stored = typed.isEmpty ? '~/.ssh/id_ed25519_vpnoverdns' : storedPath(typed);
    final (ok, msg) = await AppState.generateKey(stored, passphrase.text);
    if (mounted) toast(context, msg);
    if (!ok) return;
    keyPath.text = shownPath(stored);
    app.settings.defaultKeyPath = stored;
    await app.applySettings();
    await _loadPublicKey();
  }

  Future<void> _loadPublicKey() async {
    final p = await AppState.publicKey(storedPath(keyPath.text.trim()));
    if (mounted) setState(() => publicKey = p);
  }
  String? tokenError;
  final results = <String, vod.RttReport?>{};
  bool measuring = false;

  static List<(String, String)> get _resolvers => [('', tr.resolverSystemName), ('8.8.8.8', 'Google'), ('1.1.1.1', 'Cloudflare'), ('9.9.9.9', 'Quad9')];
  static final _known = {'', '8.8.8.8', '1.1.1.1', '9.9.9.9'};

  String get _choice => _known.contains(app.settings.resolver) ? app.settings.resolver : 'custom';

  Future<void> _saveToken() async {
    final t = token.text.trim();
    if (t.isNotEmpty) {
      try {
        vod.checkToken(token: t);
      } catch (e) {
        setState(() => tokenError = tr.tokenInvalid);
        return;
      }
    }
    setState(() => tokenError = null);
    await app.setToken(t);
    if (mounted) toast(context, t.isEmpty ? tr.tokenRemoved : tr.tokenSaved(Secrets.storeName));
  }

  String? customError;

  /// The custom resolver, when its address is valid: selected and applied at once.
  Future<void> _applyCustom() async {
    final ip = custom.text.trim();
    if (InternetAddress.tryParse(ip) == null) {
      setState(() => customError = ip.isEmpty ? null : tr.invalidIp);
      return;
    }
    setState(() => customError = null);
    await app.setTransport(resolver: ip);
    if (mounted) {
      setState(() {});
      toast(context, tr.resolverUsed(ip));
    }
  }

  Future<void> _measureAll() async {
    setState(() => measuring = true);
    final customIp = InternetAddress.tryParse(custom.text.trim()) == null ? null : custom.text.trim();
    final list = [..._resolvers.map((r) => r.$1), ?customIp];
    await Future.wait(list.map((r) async {
      final rep = await vod.measureResolver(resolver: r.isEmpty ? null : r, count: 20);
      if (mounted) setState(() => results[r] = rep);
    }));
    if (!mounted) return;
    setState(() => measuring = false);
    await _offerBest(list);
  }

  /// After a measure: if the fastest resolver that works is not the one in use, asks whether to switch to it.
  Future<void> _offerBest(List<String> measured) async {
    bool works(vod.RttReport? x) => x != null && x.error == null && x.answered > 0 && x.answered * 2 >= x.sent;
    final ok = measured.where((r) => works(results[r])).toList()
      ..sort((a, b) => results[a]!.averageMs.compareTo(results[b]!.averageMs));
    if (ok.isEmpty) return;
    final best = ok.first;
    final current = app.settings.resolver;
    if (best == current) return;
    String name(String r) => r.isEmpty ? tr.systemNamed(vod.systemResolver() ?? '?') : (_resolvers.where((x) => x.$1 == r).map((x) => '${x.$2} ($r)').firstOrNull ?? r);
    final cur = results[current];
    final curText = cur == null ? tr.notMeasured : (works(cur) ? tr.answersIn(cur.averageMs) : tr.answersBadly);
    final change = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: C.card2,
        title: Text(tr.fasterResolver, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600)),
        content: Text(tr.fasterBody(name(best), results[best]!.averageMs, name(current), curText)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(tr.staySame(name(current)))),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(tr.switchTo(name(best)))),
        ],
      ),
    );
    if (change == true && mounted) {
      if (!_known.contains(best)) custom.text = best;
      await app.setTransport(resolver: best);
      if (mounted) setState(() {});
    }
  }

  String _result(String r) {
    final x = results[r];
    if (x == null) return '';
    if (x.error != null) return x.error!;
    if (x.answered == 0) return tr.noReplyFilter;
    final loss = 100 * (x.sent - x.answered) ~/ x.sent;
    return '${x.averageMs} ms${loss > 0 ? tr.lossSuffix(loss) : ''}';
  }

  Color _resultColor(String r) {
    final x = results[r];
    if (x == null) return C.text2;
    return (x.error != null || x.answered == 0) ? C.redText : C.text2;
  }

  void _apply() {
    final s = app.settings;
    s.parallel = (int.tryParse(parallel.text) ?? 16).clamp(1, 256);
    s.rate = (int.tryParse(rate.text) ?? 400).clamp(1, 100000);
    s.idleMinutes = (int.tryParse(idle.text) ?? 5).clamp(1, 1440);
    app.applySettings();
  }

  @override
  Widget build(BuildContext context) {
    final s = app.settings;
    return ListView(padding: const EdgeInsets.all(24), children: [
      Wrap(spacing: 16, runSpacing: 16, children: [
        _card(tr.cardAccountTitle, [
          LabeledField(
            label: tr.apiTokenCreated,
            controller: token,
            obscure: true,
            monospace: true,
            hint: 'vod3_…',
            suffix: SecondaryButton(tr.paste, small: true, onPressed: () async {
              final d = await Clipboard.getData('text/plain');
              if (d?.text != null) token.text = d!.text!.trim();
            }),
          ),
          if (tokenError != null) Padding(padding: const EdgeInsets.only(top: 6), child: Text(tokenError!, style: const TextStyle(color: C.redText, fontSize: 12.5))),
          const SizedBox(height: 10),
          Wrap(spacing: 10, runSpacing: 8, crossAxisAlignment: WrapCrossAlignment.center, children: [
            PrimaryButton(tr.saveToken, onPressed: _saveToken),
            SecondaryButton(tr.openPortal, onPressed: openPortal),
            if (app.allowedPorts.isNotEmpty && !app.anonymousSession)
              Text(tr.allowedPorts(app.allowedPorts.join(', ')), style: const TextStyle(fontSize: 12, color: C.muted)),
          ]),
          const SizedBox(height: 12),
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            controlAffinity: ListTileControlAffinity.leading,
            value: s.anonymous,
            onChanged: (v) {
              setState(() => s.anonymous = v ?? false);
              app.applySettings();
            },
            title: Text(tr.anonymousMode, style: const TextStyle(fontSize: 13.5)),
          ),
        ]),
        _card(tr.cardResolver, [
          Row(children: [
            Expanded(child: Text(tr.resolverNote, style: const TextStyle(fontSize: 12.5, color: C.muted))),
            SecondaryButton(measuring ? tr.measuring : tr.measureAll, small: true, onPressed: measuring ? null : _measureAll),
          ]),
          const SizedBox(height: 10),
          RadioGroup<String>(
            groupValue: _choice,
            onChanged: (v) async {
              if (v == 'custom') {
                final ip = custom.text.trim();
                if (InternetAddress.tryParse(ip) == null) {
                  setState(() => customError = tr.enterResolverIp);
                  return;
                }
                await app.setTransport(resolver: ip);
              } else {
                await app.setTransport(resolver: v!);
              }
              if (mounted) setState(() => customError = null);
            },
            child: Column(children: [
              for (final (ip, name) in _resolvers)
                _resolverTile(ip, ip.isEmpty ? tr.resolverSystem(vod.systemResolver() ?? tr.notFoundLower) : '$name ($ip)'),
              _resolverTile('custom', tr.resolverCustom, field: true),
            ]),
          ),
        ]),
        _card(tr.cardSshAuth, [
          Text(tr.sshAuthNote,
              style: const TextStyle(fontSize: 12.5, color: C.muted)),
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerLeft,
            child: SegmentedButton<String>(
              segments: [
                ButtonSegment(value: 'default', label: Text(tr.authDefaultKeysDir(Platform.isWindows ? '.ssh' : '~/.ssh'))),
                ButtonSegment(value: 'key', label: Text(tr.authKey)),
              ],
              selected: {s.defaultAuth},
              showSelectedIcon: false,
              onSelectionChanged: (v) {
                setState(() => s.defaultAuth = v.first);
                app.applySettings();
              },
            ),
          ),
          const SizedBox(height: 12),
          if (s.defaultAuth == 'default')
            Text(tr.triesKeys(shownPath('~/.ssh/id_ed25519')), style: const TextStyle(fontSize: 13, color: C.text2)),
          if (s.defaultAuth == 'key') ...[
            LabeledField(
              label: tr.privateKey,
              controller: keyPath,
              monospace: true,
              missing: keyPath.text.trim().isEmpty,
              onChanged: (_) {
                s.defaultKeyPath = storedPath(keyPath.text.trim());
                app.applySettings();
                _loadPublicKey();
              },
            ),
            const SizedBox(height: 10),
            LabeledField(
              label: tr.passphraseLabel(Secrets.storeName),
              controller: passphrase,
              obscure: true,
              onChanged: (v) => Secrets.write(Secrets.defaultKeyPassphrase, v.isEmpty ? null : v),
            ),
            const SizedBox(height: 10),
            Wrap(spacing: 8, runSpacing: 8, crossAxisAlignment: WrapCrossAlignment.center, children: [
              Text(publicKey == null ? tr.noPublicKey : _short(publicKey!),
                  style: mono(size: 12, color: C.text2)),
              if (publicKey != null)
                SecondaryButton(tr.copyPublicKey, small: true, onPressed: () {
                  Clipboard.setData(ClipboardData(text: publicKey!));
                  toast(context, tr.publicKeyCopied);
                }),
              SecondaryButton(tr.generateKey, small: true, onPressed: _generate),
            ]),
          ],
        ]),
        _card(tr.cardApplication, [
          for (final (label, get, set) in <(String, bool Function(), void Function(bool))>[
            (tr.launchAtLogin, () => s.launchAtLogin, (v) {
              s.launchAtLogin = v;
              LaunchAtLogin.sync(v);
            }),
            (Platform.isWindows ? tr.stayTray : tr.stayMenuBar, () => s.stayInMenuBar, (v) => s.stayInMenuBar = v),
            (tr.autoReconnect, () => s.autoReconnect, (v) => s.autoReconnect = v),
            (tr.notifyOnDrop, () => s.notifications, (v) => s.notifications = v),
          ])
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              dense: true,
              controlAffinity: ListTileControlAffinity.leading,
              value: get(),
              onChanged: (v) {
                setState(() => set(v ?? false));
                app.applySettings();
              },
              title: Text(label, style: const TextStyle(fontSize: 13.5)),
            ),
        ]),
        _card(tr.cardAdvanced, [
          Row(children: [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                EncodingHelp(
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    FieldLabel(tr.metricEncoding),
                    const Padding(padding: EdgeInsetsDirectional.only(start: 4, bottom: 6), child: Icon(Icons.info_outline, size: 13, color: C.dim)),
                  ]),
                ),
                DropdownButtonFormField<String>(
                  isExpanded: true, // the field width, long choices cut instead of overflowing
                  initialValue: s.encoding,
                  dropdownColor: C.card2,
              style: const TextStyle(fontSize: 14, color: C.text),
                  items: [for (final e in ['auto', 'txt-raw', 'txt-b64', 'aaaa', 'a']) DropdownMenuItem(value: e, child: Text(e))],
                  onChanged: (v) => app.setTransport(encoding: v!),
                ),
              ]),
            ),
            const SizedBox(width: 10),
            Expanded(child: LabeledField(label: tr.parallel, controller: parallel, monospace: true, onChanged: (_) => _apply())),
            const SizedBox(width: 10),
            Expanded(child: LabeledField(label: tr.maxRate, controller: rate, monospace: true, onChanged: (_) => _apply())),
          ]),
          const SizedBox(height: 12),
          Row(children: [
            Expanded(child: LabeledField(label: tr.closeAfter, controller: idle, monospace: true, onChanged: (_) => _apply())),
            const SizedBox(width: 10),
            Expanded(
              child: CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                controlAffinity: ListTileControlAffinity.leading,
                value: s.verbose,
                onChanged: (v) {
                  setState(() => s.verbose = v ?? false);
                  app.applySettings();
                },
                title: Text(tr.verboseLog, style: const TextStyle(fontSize: 13.5)),
              ),
            ),
          ]),
          const SizedBox(height: 8),
          Text(tr.advancedNote, style: const TextStyle(fontSize: 12, color: C.muted, height: 1.5)),
        ]),
      ]),
    ]);
  }

  Widget _resolverTile(String value, String label, {bool field = false}) => Container(
        margin: const EdgeInsets.only(bottom: 6),
        padding: const EdgeInsets.symmetric(horizontal: 6),
        decoration: BoxDecoration(color: C.card, border: Border.all(color: C.border), borderRadius: BorderRadius.circular(8)),
        child: Row(children: [
          Radio<String>(value: value),
          Expanded(
            child: field
                ? Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: TextField(
                      controller: custom,
                      style: mono(size: 13),
                      decoration: InputDecoration(hintText: tr.customHint, errorText: customError),
                      // applied when validated (Enter, or leaving the field), not at each key
                      onSubmitted: (_) => _applyCustom(),
                      onTapOutside: (_) {
                        if (custom.text.trim() != app.settings.resolver && custom.text.trim().isNotEmpty) _applyCustom();
                      },
                      onChanged: (_) => setState(() => customError = null),
                    ),
                  )
                : Text(label, style: const TextStyle(fontSize: 13)),
          ),
          const SizedBox(width: 8),
          Text(_result(field ? custom.text.trim() : value), style: mono(size: 12, color: _resultColor(field ? custom.text.trim() : value))),
          const SizedBox(width: 6),
        ]),
      );

  Widget _card(String title, List<Widget> children) => SizedBox(
        width: 480,
        child: Panel(
          color: C.panel,
          padding: const EdgeInsets.all(18),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
            const SizedBox(height: 12),
            ...children,
          ]),
        ),
      );
}
