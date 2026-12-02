import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../app_state.dart';
import '../model.dart';
import '../persist.dart';
import '../secrets.dart';
import 'theme.dart';
import 'widgets.dart';

class HostsPage extends StatefulWidget {
  const HostsPage({super.key, required this.app});
  final AppState app;

  @override
  State<HostsPage> createState() => _HostsPageState();
}

class _HostsPageState extends State<HostsPage> {
  String? selected;
  String filter = '';
  int _revision = 0;

  AppState get app => widget.app;

  @override
  Widget build(BuildContext context) {
    final hosts = app.store.hosts
        .where((h) => filter.isEmpty || '${h.name} ${h.host} ${h.user}'.toLowerCase().contains(filter.toLowerCase()))
        .toList();
    final cur = app.hostById(selected) ?? (app.store.hosts.isNotEmpty ? app.store.hosts.first : null);
    return Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Container(
        width: 270,
        decoration: const BoxDecoration(border: Border(right: BorderSide(color: C.border))),
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          const FieldLabel('Rechercher'),
          TextField(
            decoration: const InputDecoration(hintText: 'nom, adresse…', prefixIcon: Icon(Icons.search, size: 18, color: C.dim)),
            onChanged: (v) => setState(() => filter = v),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: ListView(children: [
              for (final h in hosts)
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Material(
                    color: cur?.id == h.id ? C.selected : Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                      side: BorderSide(color: cur?.id == h.id ? C.border2 : Colors.transparent),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: () => setState(() => selected = h.id),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(12, 8, 4, 8),
                        child: Row(children: [
                          Expanded(
                            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                              Row(children: [
                                Flexible(
                                  child: Text(h.title.isEmpty ? '(sans nom)' : h.title,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                          fontWeight: FontWeight.w600, fontSize: 13, color: h.title.isEmpty ? C.muted : C.text)),
                                ),
                                if (app.hostDrafts.containsKey(h.id))
                                  const Tooltip(
                                    message: 'Modifications non enregistrées',
                                    child: Padding(padding: EdgeInsets.only(left: 6), child: Text('●', style: TextStyle(fontSize: 10, color: C.accent))),
                                  ),
                              ]),
                              Text(h.userAtHost.isEmpty ? 'à compléter' : h.userAtHost,
                                  overflow: TextOverflow.ellipsis, style: mono(size: 12, color: C.muted)),
                            ]),
                          ),
                          IconButton(
                            tooltip: 'Dupliquer l’hôte (nom suivi de #1, #2…)',
                            visualDensity: VisualDensity.compact,
                            iconSize: 17,
                            onPressed: () => _duplicate(h),
                            icon: const Icon(Icons.content_copy_outlined, color: C.dim),
                          ),
                          IconButton(
                            tooltip: 'Supprimer l’hôte',
                            visualDensity: VisualDensity.compact,
                            iconSize: 18,
                            onPressed: () => _delete(h),
                            icon: const Icon(Icons.delete_outline, color: C.dim),
                          ),
                        ]),
                      ),
                    ),
                  ),
                ),
            ]),
          ),
          OutlinedButton(
            onPressed: () async {
              final h = HostDef(name: ''); // empty: the red cross asks for a name
              await app.saveHost(h);
              setState(() => selected = h.id);
            },
            style: OutlinedButton.styleFrom(
                foregroundColor: C.text2, side: const BorderSide(color: C.border2), minimumSize: const Size(0, 38)),
            child: const Text('+ Nouvel hôte'),
          ),
          const SizedBox(height: 6),
          Tooltip(
            message: 'Importe les hôtes de ${shownPath('~/.ssh/config')}',
            child: SecondaryButton(Platform.isWindows ? r'Importer .ssh\config' : 'Importer ~/.ssh/config',
                small: true, onPressed: _import),
          ),
        ]),
      ),
      Expanded(
        child: cur == null
            ? Center(child: Text('Ajoutez un hôte, ou importez votre ${shownPath('~/.ssh/config')}.', style: TextStyle(color: C.muted)))
            // a new key (revision) rebuilds the form from the saved host: cancels the changes
            : _HostForm(
                key: ValueKey('${cur.id}/$_revision'),
                app: app,
                host: cur,
                onCancel: () => setState(() {
                  app.hostDrafts.remove(cur.id);
                  _revision++;
                }),
                onDraft: () => setState(() {}), // the list marks hosts with changes pending
              ),
      ),
    ]);
  }

  /// A copy of the host (settings, forwardings, known host key, password and key passphrase), just below it, selected.
  /// Its name is the original's followed by the first free number: "web" → "web #1", then "web #2" (a copy of
  /// "web #1" is also "web #2").
  Future<void> _duplicate(HostDef h) async {
    var base = h.title.replaceFirst(RegExp(r'\s*(#\d+|\(copie\))$'), '').trim();
    if (base.isEmpty) base = 'Hôte';
    final names = app.store.hosts.map((x) => x.title).toSet();
    var n = 1;
    while (names.contains('$base #$n')) {
      n++;
    }
    final copy = HostDef.fromJson({...h.toJson(), 'id': null, 'name': '$base #$n'});
    for (final (from, to) in [
      (Secrets.hostPassword(h.id), Secrets.hostPassword(copy.id)),
      (Secrets.keyPassphrase(h.id), Secrets.keyPassphrase(copy.id)),
    ]) {
      final v = await Secrets.read(from);
      if (v != null && v.isNotEmpty) await Secrets.write(to, v);
    }
    final i = app.store.hosts.indexWhere((x) => x.id == h.id);
    app.store.hosts.insert(i < 0 ? app.store.hosts.length : i + 1, copy);
    await app.store.save();
    app.changed();
    setState(() => selected = copy.id);
  }

  Future<void> _delete(HostDef h) async {
    if (await confirm(context, 'Supprimer l’hôte ?', '« ${h.title} » et ses secrets enregistrés seront supprimés.', ok: 'Supprimer')) {
      await app.deleteHost(h);
      if (selected == h.id) setState(() => selected = null);
    }
  }

  Future<void> _import() async {
    final f = File(expandHome('~/.ssh/config'));
    if (!await f.exists()) {
      if (mounted) toast(context, '${shownPath('~/.ssh/config')} introuvable');
      return;
    }
    final found = parseSshConfig(await f.readAsString());
    var added = 0;
    for (final h in found) {
      if (app.store.hosts.any((x) => x.name == h.name)) continue;
      app.store.hosts.add(h);
      added++;
    }
    await app.store.save();
    app.changed();
    if (mounted) toast(context, '$added hôte(s) importé(s) de ${shownPath('~/.ssh/config')}');
  }
}

class _HostForm extends StatefulWidget {
  const _HostForm({super.key, required this.app, required this.host, required this.onCancel, required this.onDraft});
  final AppState app;
  final HostDef host;

  /// Drops the changes not saved (the form is rebuilt from the saved host).
  final VoidCallback onCancel;

  /// A draft appeared or went away (saved).
  final VoidCallback onDraft;

  @override
  State<_HostForm> createState() => _HostFormState();
}

class _HostFormState extends State<_HostForm> {
  // the changes left pending (other tab, other host) come back
  late final _draft = widget.app.hostDrafts[widget.host.id];
  late final HostDef h = _draft?.host ?? HostDef.fromJson(widget.host.toJson()); // edited copy
  late final name = TextEditingController(text: h.name);
  late final host = TextEditingController(text: h.host);
  late final port = TextEditingController(text: '${h.port}');
  late final user = TextEditingController(text: h.user);
  late final key = TextEditingController(text: shownPath(h.keyPath));
  final secret = TextEditingController();
  late final cmd = TextEditingController(text: h.startupCommand);
  late final sessionName = TextEditingController(text: h.sessionName);
  late final keepAlive = TextEditingController(text: '${h.keepAlive}');
  String? publicKey;
  bool dirty = false;
  final _fc = <SshForward, List<TextEditingController>>{};

  /// The saved password and key passphrase (keychain), to tell whether the form still differs from what is saved.
  final _savedSecret = <bool, String>{};

  bool get _isPassword => h.auth == 'password';

  bool get _badPort {
    final p = int.tryParse(port.text.trim());
    return p == null || p < 1 || p > 65535;
  }

  @override
  void initState() {
    super.initState();
    if (_draft != null) {
      dirty = true;
      secret.text = _draft.secret;
    }
    _loadSecrets(fill: _draft == null);
    _loadPublicKey();
  }

  Future<void> _loadSecrets({required bool fill}) async {
    _savedSecret[true] = await Secrets.read(Secrets.hostPassword(h.id)) ?? '';
    _savedSecret[false] = await Secrets.read(Secrets.keyPassphrase(h.id)) ?? '';
    if (mounted && fill) setState(() => secret.text = _savedSecret[_isPassword]!);
  }

  /// Another kind of authentication: its saved secret in the field.
  void _authChanged() => secret.text = _savedSecret[_isPassword] ?? '';

  Future<void> _loadPublicKey() async {
    final p = await AppState.publicKey(key.text);
    if (mounted) setState(() => publicKey = p);
  }

  /// After each change: the form is "modified" only while it differs from the saved host (put back as it was, it
  /// is not modified any more).
  void _touch() {
    final had = widget.app.hostDrafts.containsKey(h.id);
    _fields();
    final changed = _differs();
    setState(() => dirty = changed);
    if (changed) {
      widget.app.hostDrafts[h.id] = (host: h, secret: secret.text);
    } else {
      widget.app.hostDrafts.remove(h.id);
    }
    if (had != changed) widget.onDraft();
  }

  bool _differs() {
    // a port or keepalive that is not a number yet is a change (the edited copy keeps the old number)
    if (int.tryParse(port.text.trim()) == null || int.tryParse(keepAlive.text.trim()) == null) return true;
    final saved = widget.app.hostById(h.id) ?? widget.host;
    Map<String, dynamic> comparable(HostDef x) => {
          ...x.toJson(),
          'sessionName': sanitizeSessionName(x.sessionName),
          'fingerprint': null, // recorded by terminals, not by the form
          'fingerprintDate': null,
        };
    if (jsonEncode(comparable(h)) != jsonEncode(comparable(saved))) return true;
    final s = _savedSecret[_isPassword];
    return s != null && secret.text != s;
  }

  /// The text fields into the edited copy.
  void _fields() {
    h
      ..name = name.text.trim()
      ..host = host.text.trim()
      ..port = int.tryParse(port.text.trim()) ?? h.port
      ..user = user.text.trim()
      ..keyPath = storedPath(key.text.trim())
      ..startupCommand = cmd.text
      ..sessionName = sessionName.text
      ..keepAlive = int.tryParse(keepAlive.text.trim()) ?? h.keepAlive;
  }

  static const _persistLabels = {
    'off': 'Non',
    'auto': 'Auto (tmux, sinon screen, sinon zellij)',
    'tmux': 'tmux',
    'screen': 'screen',
    'zellij': 'zellij',
  };

  Widget _persistence() => Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              const FieldLabel('Session persistante sur le serveur'),
              DropdownButtonFormField<String>(
                isExpanded: true, // the field width, long choices cut instead of overflowing
                initialValue: _persistLabels.containsKey(h.persist) ? h.persist : 'off',
                dropdownColor: C.card2,
                style: const TextStyle(fontSize: 14, color: C.text),
                items: [for (final e in _persistLabels.entries) DropdownMenuItem(value: e.key, child: Text(e.value, maxLines: 1, overflow: TextOverflow.ellipsis))],
                onChanged: (v) {
                  setState(() => h.persist = v!);
                  _touch();
                },
              ),
            ]),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Opacity(
              opacity: h.persist == 'off' ? 0.4 : 1,
              child: IgnorePointer(
                ignoring: h.persist == 'off',
                child: LabeledField(label: 'Nom de la session', controller: sessionName, monospace: true, onChanged: (_) => _touch()),
              ),
            ),
          ),
        ]),
        const SizedBox(height: 8),
        Text(
          h.persist == 'off'
              ? 'Avec une session persistante, vos programmes continuent sur le serveur quand la connexion est perdue, et la session peut être reprise : '
                  'l’application se reconnecte toute seule et vous retrouvez votre écran.'
              : 'Chaque terminal vers cet hôte a sa propre session sur le serveur : « ${sanitizeSessionName(sessionName.text)}-1 », '
                  '« ${sanitizeSessionName(sessionName.text)}-2 »… (le premier numéro libre), créée si elle n’existe pas '
                  '(la commande au démarrage n’est lancée qu’à sa création). Connexion perdue : reconnexion automatique, '
                  'jusqu’à 8 tentatives sur 4 minutes. Un terminal fermé laisse sa session sur le serveur : le prochain terminal la retrouve. '
                  '${h.persist == 'auto' ? 'Auto prend le premier outil installé sur le serveur ; s’il n’y en a aucun, un shell normal. ' : ''}'
                  'Pour quitter sans fermer la session : détacher (tmux : Ctrl-b d, screen : Ctrl-a d, zellij : Ctrl-o d).',
          style: const TextStyle(fontSize: 12.5, color: C.muted, height: 1.5),
        ),
      ]);

  Future<void> _save() async {
    h
      ..name = name.text.trim()
      ..host = host.text.trim()
      ..port = int.tryParse(port.text.trim()) ?? 22
      ..user = user.text.trim()
      ..keyPath = storedPath(key.text.trim())
      ..startupCommand = cmd.text
      ..sessionName = sanitizeSessionName(sessionName.text)
      ..keepAlive = int.tryParse(keepAlive.text.trim()) ?? 30;
    await Secrets.write(h.auth == 'password' ? Secrets.hostPassword(h.id) : Secrets.keyPassphrase(h.id), secret.text);
    // the fingerprint may have been recorded by a terminal meanwhile
    h.fingerprint ??= (widget.app.hostById(h.id) ?? widget.host).fingerprint;
    // a copy: the form goes on editing its own object, never the saved one (Cancel goes back to it)
    await widget.app.saveHost(HostDef.fromJson(h.toJson()));
    _savedSecret[_isPassword] = secret.text;
    widget.app.hostDrafts.remove(h.id);
    widget.onDraft();
    setState(() => dirty = false);
  }

  @override
  Widget build(BuildContext context) {
    final app = widget.app;
    final others = app.store.hosts.where((x) => x.id != h.id).toList();
    // what the form holds now, saved or not
    final missing = HostDef.missingFields(
        name: name.text, host: host.text, port: int.tryParse(port.text.trim()), user: user.text, auth: h.auth, keyPath: key.text,
        forwards: h.forwards);
    // with changes pending, the terminal opens with the saved settings; the changes stay in the form
    final saved = app.hostById(h.id) ?? widget.host;
    // a required field empty in the form blocks opening, even with saved settings that are complete
    final openMissing = missing.isNotEmpty ? missing : (dirty ? saved.missing : const <String>[]);
    final openButton = Tooltip(
      message: openMissing.isNotEmpty
          ? 'À remplir${missing.isEmpty ? ' (réglages enregistrés)' : ''} : ${openMissing.join(', ')}'
          : (dirty ? 'Ouvre le terminal avec les réglages enregistrés ; vos modifications restent dans le formulaire' : ''),
      child: dirty
          ? SecondaryButton('Ouvrir un terminal sans enregistrer', onPressed: openMissing.isNotEmpty ? null : () => app.openTerminal(saved))
          : PrimaryButton('Ouvrir un terminal', onPressed: openMissing.isNotEmpty ? null : () => app.openTerminal(saved)),
    );
    final title = Text(h.title.isEmpty ? 'Nouvel hôte' : h.title,
        maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600));
    // the header stays at the top while the form scrolls: saving is always at hand
    final header = Container(
      padding: const EdgeInsets.fromLTRB(24, 18, 24, 14),
      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: C.border))),
      child: !dirty
          ? Row(children: [Expanded(child: title), openButton])
          : Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Row(crossAxisAlignment: CrossAxisAlignment.baseline, textBaseline: TextBaseline.alphabetic, children: [
                Flexible(child: title),
                const SizedBox(width: 12),
                const Text('● Modifications non enregistrées', style: TextStyle(fontSize: 12.5, color: C.accent)),
              ]),
              const SizedBox(height: 10),
              Wrap(alignment: WrapAlignment.end, spacing: 8, runSpacing: 8, children: [
                openButton,
                // kept together, Cancel on the left of Save
                Row(mainAxisSize: MainAxisSize.min, children: [
                  Tooltip(
                    message: 'Annuler les modifications : le formulaire revient aux réglages enregistrés',
                    child: SecondaryButton('Annuler', onPressed: widget.onCancel),
                  ),
                  const SizedBox(width: 8),
                  Tooltip(
                    message: missing.isEmpty ? '' : 'À remplir avant d’enregistrer : ${missing.join(', ')}',
                    child: PrimaryButton('Enregistrer', onPressed: missing.isEmpty ? _save : null),
                  ),
                ]),
              ]),
            ]),
    );
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      header,
      Expanded(child: _form(app, others)),
    ]);
  }

  Widget _form(AppState app, List<HostDef> others) {
    return ListView(padding: const EdgeInsets.fromLTRB(24, 18, 24, 24), children: [
      LabeledField(label: 'Nom affiché', controller: name, missing: name.text.trim().isEmpty, onChanged: (_) => _touch()),
      const SizedBox(height: 14),
      Row(children: [
        Expanded(flex: 2, child: LabeledField(label: 'Hôte (nom ou adresse IPv4 / IPv6)', controller: host, monospace: true, missing: host.text.trim().isEmpty, onChanged: (_) => _touch())),
        const SizedBox(width: 14),
        Expanded(child: LabeledField(label: 'Port', controller: port, monospace: true, missing: _badPort, onChanged: (_) => _touch())),
        const SizedBox(width: 14),
        Expanded(child: LabeledField(label: 'Utilisateur', controller: user, monospace: true, missing: user.text.trim().isEmpty, onChanged: (_) => _touch())),
      ]),
      const SizedBox(height: 20),
      Panel(
        color: C.panel,
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          const Text('Authentification', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.centerLeft,
            child: SegmentedButton<String>(
              segments: [
                const ButtonSegment(value: 'inherit', label: Text('Par défaut')),
                const ButtonSegment(value: 'key', label: Text('Clé SSH')),
                const ButtonSegment(value: 'password', label: Text('Mot de passe')),
                ButtonSegment(value: 'default', label: Text(Platform.isWindows ? 'Clés de .ssh' : 'Clés de ~/.ssh')),
              ],
              selected: {h.auth},
              showSelectedIcon: false,
              onSelectionChanged: (s) {
                setState(() => h.auth = s.first);
                _authChanged();
                _touch();
              },
            ),
          ),
          const SizedBox(height: 14),
          if (h.auth == 'key') ...[
            Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
              Expanded(
                child: LabeledField(
                  label: 'Clé privée',
                  controller: key,
                  missing: key.text.trim().isEmpty,
                  monospace: true,
                  onChanged: (_) {
                    _touch();
                    _loadPublicKey();
                  },
                ),
              ),
              const SizedBox(width: 14),
              Expanded(child: LabeledField(label: 'Passphrase (gardée dans le ${Secrets.storeName} ; vide : demandée si la clé en a une)', controller: secret, obscure: true, onChanged: (_) => _touch())),
            ]),
            const SizedBox(height: 10),
            Wrap(spacing: 8, runSpacing: 8, crossAxisAlignment: WrapCrossAlignment.center, children: [
              Text(publicKey == null ? 'pas de clé publique (.pub) à côté' : _short(publicKey!), style: mono(size: 12, color: C.text2)),
              if (publicKey != null)
                SecondaryButton('Copier la clé publique', small: true, onPressed: () {
                  Clipboard.setData(ClipboardData(text: publicKey!));
                  toast(context, 'Clé publique copiée');
                }),
              SecondaryButton('Générer une nouvelle clé', small: true, onPressed: _generate),
            ]),
          ],
          if (h.auth == 'password')
            SizedBox(
              width: 380,
              child: LabeledField(label: 'Mot de passe (gardé dans le ${Secrets.storeName} ; vide : demandé à chaque connexion)', controller: secret, obscure: true, onChanged: (_) => _touch()),
            ),
          if (h.auth == 'inherit')
            Text('Authentification par défaut, réglée dans Réglages : ${_defaultAuthText(widget.app)}.',
                style: const TextStyle(fontSize: 13, color: C.text2)),
          if (h.auth == 'default')
            Text('Essaie ${shownPath('~/.ssh/id_ed25519')}, id_ecdsa puis id_rsa.', style: TextStyle(fontSize: 13, color: C.text2)),
        ]),
      ),
      const SizedBox(height: 12),
      // the host key identifies the server, not the user: outside the authentication box
      Wrap(spacing: 10, crossAxisAlignment: WrapCrossAlignment.center, children: [
            const Text('Empreinte du serveur :', style: TextStyle(fontSize: 12, color: C.muted)),
            Text(h.fingerprint ?? 'enregistrée à la première connexion', style: mono(size: 12, color: h.fingerprint == null ? C.muted : C.greenText)),
            if (h.fingerprintDate != null) Text('· vue le ${h.fingerprintDate}', style: const TextStyle(fontSize: 12, color: C.muted)),
            if (h.fingerprint != null)
              SecondaryButton('Oublier', small: true, onPressed: () {
                setState(() {
                  h.fingerprint = null;
                  h.fingerprintDate = null;
                });
                // saved at once, in the saved host only (other changes of the form stay pending)
                final saved = widget.app.hostById(h.id);
                if (saved != null) widget.app.saveHost(HostDef.fromJson({...saved.toJson(), 'fingerprint': null, 'fingerprintDate': null}));
              }),
      ]),
      const SizedBox(height: 20),
      Row(children: [
        const Expanded(child: Text('Redirections de cet hôte (dans la session SSH)', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600))),
        SecondaryButton('+ Ajouter', small: true, onPressed: () {
          setState(() => h.forwards.add(SshForward()));
          _touch();
        }),
      ]),
      const SizedBox(height: 10),
      if (h.forwards.isEmpty)
        const Text('Aucune. Locale (-L) : un port de cette machine vers une adresse vue du serveur ; distante (-R) : un port du serveur vers cette machine.',
            style: TextStyle(fontSize: 12.5, color: C.muted, height: 1.5)),
      for (final f in h.forwards) _forwardRow(f),
      const SizedBox(height: 20),
      Row(children: [
        Expanded(child: LabeledField(label: 'Commande au démarrage', controller: cmd, monospace: true, hint: 'htop', onChanged: (_) => _touch())),
        const SizedBox(width: 14),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            const FieldLabel('Rebond (ProxyJump)'),
            DropdownButtonFormField<String?>(
              isExpanded: true, // the field width, long choices cut instead of overflowing
              initialValue: others.any((o) => o.id == h.jumpHostId) ? h.jumpHostId : null,
              dropdownColor: C.card2,
              style: const TextStyle(fontSize: 14, color: C.text),
              items: [
                const DropdownMenuItem(value: null, child: Text('Aucun')),
                for (final o in others) DropdownMenuItem(value: o.id, child: Text(o.title)),
              ],
              onChanged: (v) {
                setState(() => h.jumpHostId = v);
                _touch();
              },
            ),
          ]),
        ),
      ]),
      const SizedBox(height: 14),
      _persistence(),
      const SizedBox(height: 14),
      Row(children: [
        Expanded(child: LabeledField(label: 'Keepalive (secondes, 0 : aucun)', controller: keepAlive, monospace: true, onChanged: (_) => _touch())),
        const SizedBox(width: 14),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            const FieldLabel('Thème et police du terminal'),
            DropdownButtonFormField<String>(
              isExpanded: true, // the field width, long choices cut instead of overflowing
              initialValue: '${h.theme}/${h.fontSize.round()}',
              dropdownColor: C.card2,
              style: const TextStyle(fontSize: 14, color: C.text),
              items: [
                for (final t in ['night', 'light'])
                  for (final s in [12, 13, 14, 16])
                    DropdownMenuItem(value: '$t/$s', child: Text('${t == 'night' ? 'Nuit' : 'Clair'} · $s pt')),
              ],
              onChanged: (v) {
                final p = v!.split('/');
                setState(() {
                  h.theme = p[0];
                  h.fontSize = double.parse(p[1]);
                });
                _touch();
              },
            ),
          ]),
        ),
      ]),
    ]);
  }

  String _short(String k) {
    final p = k.split(' ');
    if (p.length < 2 || p[1].length < 20) return k;
    return '${p[0]} ${p[1].substring(0, 12)}…${p[1].substring(p[1].length - 6)}';
  }

  /// A forwarding: type, listening port -> destination host and port, each checked (red cross when empty or
  /// invalid; an invalid forwarding blocks saving and opening).
  Widget _forwardRow(SshForward f) {
    final c = _fc.putIfAbsent(f, () => [
          TextEditingController(text: f.listenPort == 0 ? '' : '${f.listenPort}'),
          TextEditingController(text: f.targetHost),
          TextEditingController(text: f.targetPort == 0 ? '' : '${f.targetPort}'),
        ]);
    final (listen, target, targetPort) = (c[0], c[1], c[2]);
    int port(String v) => int.tryParse(v.trim()) ?? 0;
    const portProblem = 'Port de 1 à 65535';
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(children: [
        SizedBox(
          width: 140,
          child: DropdownButtonFormField<String>(
            isExpanded: true, // the field width, long choices cut instead of overflowing
            initialValue: f.type,
            dropdownColor: C.card2,
            style: const TextStyle(fontSize: 14, color: C.text),
            items: const [
              DropdownMenuItem(value: 'L', child: Text('Locale -L', maxLines: 1, overflow: TextOverflow.ellipsis)),
              DropdownMenuItem(value: 'R', child: Text('Distante -R', maxLines: 1, overflow: TextOverflow.ellipsis)),
            ],
            onChanged: (v) {
              f.type = v!;
              _touch();
            },
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          flex: 2,
          child: TextField(
            controller: listen,
            style: mono(size: 13),
            decoration: fieldDecoration(
                hint: 'port',
                missing: !SshForward.validPort(f.listenPort),
                problem: portProblem),
            onChanged: (v) {
              f.listenPort = port(v);
              _touch();
            },
          ),
        ),
        const Padding(padding: EdgeInsets.symmetric(horizontal: 8), child: Text('→', style: TextStyle(color: C.dim))),
        Expanded(
          flex: 4,
          child: TextField(
            controller: target,
            style: mono(size: 13),
            decoration: fieldDecoration(
                hint: 'hôte de destination',
                missing: !SshForward.validHost(f.targetHost),
                problem: f.targetHost.trim().isEmpty ? 'Obligatoire' : 'L’hôte seul : le port va dans le champ de droite'),
            onChanged: (v) {
              f.targetHost = v.trim();
              _touch();
            },
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          flex: 2,
          child: TextField(
            controller: targetPort,
            style: mono(size: 13),
            decoration: fieldDecoration(hint: 'port', missing: !SshForward.validPort(f.targetPort), problem: portProblem),
            onChanged: (v) {
              f.targetPort = port(v);
              _touch();
            },
          ),
        ),
        IconButton(
          tooltip: 'Supprimer la redirection',
          onPressed: () {
            setState(() => h.forwards.remove(f));
            _touch();
          },
          icon: const Icon(Icons.close, size: 16, color: C.muted),
        ),
      ]),
    );
  }

  /// A new key at the path of the field (the default name when it is empty); an existing file is kept.
  Future<void> _generate() async {
    final typed = key.text.trim();
    final stored = typed.isEmpty ? '~/.ssh/id_ed25519_vpnoverdns' : storedPath(typed);
    final msg = await AppState.generateKey(stored, secret.text);
    if (mounted) toast(context, msg);
    if (msg.startsWith('ssh-keygen')) return;
    setState(() => key.text = shownPath(stored));
    _touch();
    await _loadPublicKey();
  }
}

/// The default authentication of the settings, in a few words.
String _defaultAuthText(AppState app) {
  final s = app.store.settings;
  return s.defaultAuth == 'key'
      ? 'clé ${shownPath(s.defaultKeyPath)}'
      : 'clés standard de ${shownPath('~/.ssh')} (id_ed25519, id_ecdsa, id_rsa)';
}
