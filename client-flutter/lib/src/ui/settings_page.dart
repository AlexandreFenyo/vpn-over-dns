import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../app_state.dart';
import '../desktop.dart';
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
    final msg = await AppState.generateKey(stored, passphrase.text);
    if (mounted) toast(context, msg);
    if (msg.startsWith('ssh-keygen')) return;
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

  static const _resolvers = [('', 'Système'), ('8.8.8.8', 'Google'), ('1.1.1.1', 'Cloudflare'), ('9.9.9.9', 'Quad9')];
  static final _known = _resolvers.map((r) => r.$1).toSet();

  String get _choice => _known.contains(app.settings.resolver) ? app.settings.resolver : 'custom';

  Future<void> _saveToken() async {
    final t = token.text.trim();
    if (t.isNotEmpty) {
      try {
        vod.checkToken(token: t);
      } catch (e) {
        setState(() => tokenError = 'Jeton invalide : il commence par vod3_ et vient du portail');
        return;
      }
    }
    setState(() => tokenError = null);
    await app.setToken(t);
    if (mounted) toast(context, t.isEmpty ? 'Jeton supprimé' : 'Jeton enregistré dans le ${Secrets.storeName}');
  }

  String? customError;

  /// The custom resolver, when its address is valid: selected and applied at once.
  Future<void> _applyCustom() async {
    final ip = custom.text.trim();
    if (InternetAddress.tryParse(ip) == null) {
      setState(() => customError = ip.isEmpty ? null : 'Adresse IP invalide');
      return;
    }
    setState(() => customError = null);
    await app.setTransport(resolver: ip);
    if (mounted) {
      setState(() {});
      toast(context, 'Résolveur $ip utilisé');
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
    String name(String r) => r.isEmpty ? 'système (${vod.systemResolver() ?? '?'})' : (_resolvers.where((x) => x.$1 == r).map((x) => '${x.$2} ($r)').firstOrNull ?? r);
    final cur = results[current];
    final curText = cur == null ? 'n’a pas été mesuré' : (works(cur) ? 'répond en ${cur.averageMs} ms' : 'ne répond pas correctement');
    final change = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: C.card2,
        title: const Text('Un résolveur plus rapide', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600)),
        content: Text('${name(best)} répond en moyenne en ${results[best]!.averageMs} ms.\n'
            'Celui que vous utilisez, ${name(current)}, $curText.\n\n'
            'Le changement rouvre la session en cours.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text('Rester sur ${name(current)}')),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text('Passer sur ${name(best)}')),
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
    if (x.answered == 0) return 'aucune réponse (filtre le tunnel ?)';
    final loss = 100 * (x.sent - x.answered) ~/ x.sent;
    return '${x.averageMs} ms${loss > 0 ? ' · $loss % perdues' : ''}';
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
        _card('Compte VPN-over-DNS', [
          LabeledField(
            label: 'Jeton d’API (créé sur le portail)',
            controller: token,
            obscure: true,
            monospace: true,
            hint: 'vod3_…',
            suffix: SecondaryButton('Coller', small: true, onPressed: () async {
              final d = await Clipboard.getData('text/plain');
              if (d?.text != null) token.text = d!.text!.trim();
            }),
          ),
          if (tokenError != null) Padding(padding: const EdgeInsets.only(top: 6), child: Text(tokenError!, style: const TextStyle(color: C.redText, fontSize: 12.5))),
          const SizedBox(height: 10),
          Row(children: [
            PrimaryButton('Enregistrer le jeton', onPressed: _saveToken),
            const SizedBox(width: 10),
            if (app.allowedPorts.isNotEmpty && !app.anonymousSession)
              Expanded(child: Text('Ports autorisés : ${app.allowedPorts.join(', ')}', style: const TextStyle(fontSize: 12, color: C.muted))),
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
            title: const Text('Mode anonyme (ssh seulement, sessions de 2 minutes)', style: TextStyle(fontSize: 13.5)),
          ),
        ]),
        _card('Résolveur DNS', [
          Row(children: [
            const Expanded(child: Text('Le résolveur pèse le plus sur le débit.', style: TextStyle(fontSize: 12.5, color: C.muted))),
            SecondaryButton(measuring ? 'Mesure…' : 'Tout mesurer', small: true, onPressed: measuring ? null : _measureAll),
          ]),
          const SizedBox(height: 10),
          RadioGroup<String>(
            groupValue: _choice,
            onChanged: (v) async {
              if (v == 'custom') {
                final ip = custom.text.trim();
                if (InternetAddress.tryParse(ip) == null) {
                  setState(() => customError = 'Saisissez l’adresse IP du résolveur, puis Entrée');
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
                _resolverTile(ip, ip.isEmpty ? 'Système (${vod.systemResolver() ?? 'introuvable'})' : '$name ($ip)'),
              _resolverTile('custom', 'Personnalisé', field: true),
            ]),
          ),
        ]),
        _card('Authentification SSH par défaut', [
          const Text('Utilisée par les hôtes réglés sur « Par défaut » (le choix des nouveaux hôtes).',
              style: TextStyle(fontSize: 12.5, color: C.muted)),
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerLeft,
            child: SegmentedButton<String>(
              segments: [
                ButtonSegment(value: 'default', label: Text(Platform.isWindows ? 'Clés de .ssh' : 'Clés de ~/.ssh')),
                const ButtonSegment(value: 'key', label: Text('Clé SSH')),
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
            Text('Essaie ${shownPath('~/.ssh/id_ed25519')}, id_ecdsa puis id_rsa.', style: const TextStyle(fontSize: 13, color: C.text2)),
          if (s.defaultAuth == 'key') ...[
            LabeledField(
              label: 'Clé privée',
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
              label: 'Passphrase (gardée dans le ${Secrets.storeName} ; vide : demandée si la clé en a une)',
              controller: passphrase,
              obscure: true,
              onChanged: (v) => Secrets.write(Secrets.defaultKeyPassphrase, v.isEmpty ? null : v),
            ),
            const SizedBox(height: 10),
            Wrap(spacing: 8, runSpacing: 8, crossAxisAlignment: WrapCrossAlignment.center, children: [
              Text(publicKey == null ? 'pas de clé publique (.pub) à côté' : _short(publicKey!),
                  style: mono(size: 12, color: C.text2)),
              if (publicKey != null)
                SecondaryButton('Copier la clé publique', small: true, onPressed: () {
                  Clipboard.setData(ClipboardData(text: publicKey!));
                  toast(context, 'Clé publique copiée');
                }),
              SecondaryButton('Générer une nouvelle clé', small: true, onPressed: _generate),
            ]),
          ],
        ]),
        _card('Application', [
          for (final (label, get, set) in <(String, bool Function(), void Function(bool))>[
            ('Lancer à l’ouverture de session (fenêtre cachée, tunnels en écoute)', () => s.launchAtLogin, (v) {
              s.launchAtLogin = v;
              LaunchAtLogin.sync(v);
            }),
            (Platform.isWindows ? 'Rester dans la zone de notification à la fermeture de la fenêtre' : 'Rester dans la barre des menus à la fermeture de la fenêtre', () => s.stayInMenuBar, (v) => s.stayInMenuBar = v),
            ('Reconnexion automatique si la session tombe pendant une connexion', () => s.autoReconnect, (v) => s.autoReconnect = v),
            ('Notification quand un tunnel ou la session tombe', () => s.notifications, (v) => s.notifications = v),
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
        _card('Avancé', [
          Row(children: [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                const EncodingHelp(
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    FieldLabel('Encodage'),
                    Padding(padding: EdgeInsets.only(left: 4, bottom: 6), child: Icon(Icons.info_outline, size: 13, color: C.dim)),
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
            Expanded(child: LabeledField(label: 'En parallèle', controller: parallel, monospace: true, onChanged: (_) => _apply())),
            const SizedBox(width: 10),
            Expanded(child: LabeledField(label: 'Requêtes/s max', controller: rate, monospace: true, onChanged: (_) => _apply())),
          ]),
          const SizedBox(height: 12),
          Row(children: [
            Expanded(child: LabeledField(label: 'Fermer la session après (min sans connexion)', controller: idle, monospace: true, onChanged: (_) => _apply())),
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
                title: const Text('Journal détaillé', style: TextStyle(fontSize: 13.5)),
              ),
            ),
          ]),
          const SizedBox(height: 8),
          const Text('Au-delà de 400 requêtes par seconde, les résolveurs publics brident l’adresse du serveur. '
              'L’encodage s’applique tout de suite (la session est rouverte) ; les autres réglages, à la prochaine session.', style: TextStyle(fontSize: 12, color: C.muted, height: 1.5)),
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
                      decoration: InputDecoration(hintText: 'adresse IP du résolveur, puis Entrée', errorText: customError),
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
