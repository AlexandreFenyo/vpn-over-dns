import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../app_state.dart';
import '../l10n.dart';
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
          FieldLabel(tr.searchLabel),
          TextField(
            decoration: InputDecoration(hintText: tr.searchHint, prefixIcon: const Icon(Icons.search, size: 18, color: C.dim)),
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
                                  child: Text(h.title.isEmpty ? tr.unnamed : h.title,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                          fontWeight: FontWeight.w600, fontSize: 13, color: h.title.isEmpty ? C.muted : C.text)),
                                ),
                                if (app.hostDrafts.containsKey(h.id))
                                  Tooltip(
                                    message: tr.unsavedChanges,
                                    child: const Padding(padding: EdgeInsets.only(left: 6), child: Text('●', style: TextStyle(fontSize: 10, color: C.accent))),
                                  ),
                              ]),
                              Text(h.userAtHost.isEmpty ? tr.toAdd : h.userAtHost,
                                  overflow: TextOverflow.ellipsis, style: mono(size: 12, color: C.muted)),
                            ]),
                          ),
                          IconButton(
                            tooltip: tr.duplicateTip,
                            visualDensity: VisualDensity.compact,
                            iconSize: 17,
                            onPressed: () => _duplicate(h),
                            icon: const Icon(Icons.content_copy_outlined, color: C.dim),
                          ),
                          IconButton(
                            tooltip: tr.deleteHostTip,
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
            child: Text(tr.newHostButton),
          ),
          const SizedBox(height: 6),
          Tooltip(
            message: tr.importTip(shownPath('~/.ssh/config')),
            child: SecondaryButton(tr.importButton(Platform.isWindows ? r'.ssh\config' : '~/.ssh/config'),
                small: true, onPressed: _import),
          ),
        ]),
      ),
      Expanded(
        child: cur == null
            ? Center(child: Text(tr.emptyHosts(shownPath('~/.ssh/config')), style: const TextStyle(color: C.muted)))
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
    if (base.isEmpty) base = tr.hostBase;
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
    if (await confirm(context, tr.deleteHostTitle, tr.deleteHostBody(h.title), ok: tr.delete)) {
      await app.deleteHost(h);
      if (selected == h.id) setState(() => selected = null);
    }
  }

  Future<void> _import() async {
    final f = File(expandHome('~/.ssh/config'));
    if (!await f.exists()) {
      if (mounted) toast(context, tr.importNotFound(shownPath('~/.ssh/config')));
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
    if (mounted) toast(context, tr.importedHosts(added, shownPath('~/.ssh/config')));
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

  static Map<String, String> get _persistLabels => {
        'off': tr.persistNo,
        'auto': tr.persistAuto,
        'tmux': 'tmux',
        'screen': 'screen',
        'zellij': 'zellij',
      };

  Widget _persistence() => Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              FieldLabel(tr.persistTitle),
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
                child: LabeledField(label: tr.sessionName, controller: sessionName, monospace: true, onChanged: (_) => _touch()),
              ),
            ),
          ),
        ]),
        const SizedBox(height: 8),
        Text(
          h.persist == 'off'
              ? tr.persistHelpOff
              : tr.persistHelpOn(sanitizeSessionName(sessionName.text), h.persist == 'auto' ? '${tr.persistAutoNote} ' : ''),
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
          ? (missing.isEmpty ? tr.fillInSaved(openMissing.join(', ')) : tr.fillIn(openMissing.join(', ')))
          : (dirty ? tr.openSavedTip : ''),
      child: dirty
          ? SecondaryButton(tr.openWithoutSave, onPressed: openMissing.isNotEmpty ? null : () => app.openTerminal(saved))
          : PrimaryButton(tr.openTerminal, onPressed: openMissing.isNotEmpty ? null : () => app.openTerminal(saved)),
    );
    final title = Text(h.title.isEmpty ? tr.newHostTitle : h.title,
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
                Text(tr.unsavedBanner, style: const TextStyle(fontSize: 12.5, color: C.accent)),
              ]),
              const SizedBox(height: 10),
              Wrap(alignment: WrapAlignment.end, spacing: 8, runSpacing: 8, children: [
                openButton,
                // kept together, Cancel on the left of Save
                Row(mainAxisSize: MainAxisSize.min, children: [
                  Tooltip(
                    message: tr.cancelChangesTip,
                    child: SecondaryButton(tr.cancel, onPressed: widget.onCancel),
                  ),
                  const SizedBox(width: 8),
                  Tooltip(
                    message: missing.isEmpty ? '' : tr.fillBeforeSave(missing.join(', ')),
                    child: PrimaryButton(tr.save, onPressed: missing.isEmpty ? _save : null),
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
      LabeledField(label: tr.displayName, controller: name, missing: name.text.trim().isEmpty, onChanged: (_) => _touch()),
      const SizedBox(height: 14),
      Row(children: [
        Expanded(flex: 2, child: LabeledField(label: tr.hostField, controller: host, monospace: true, missing: host.text.trim().isEmpty, onChanged: (_) => _touch())),
        const SizedBox(width: 14),
        Expanded(child: LabeledField(label: tr.port, controller: port, monospace: true, missing: _badPort, onChanged: (_) => _touch())),
        const SizedBox(width: 14),
        Expanded(child: LabeledField(label: tr.userField, controller: user, monospace: true, missing: user.text.trim().isEmpty, onChanged: (_) => _touch())),
      ]),
      const SizedBox(height: 20),
      Panel(
        color: C.panel,
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text(tr.authTitle, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.centerLeft,
            child: SegmentedButton<String>(
              segments: [
                ButtonSegment(value: 'inherit', label: Text(tr.authInherit)),
                ButtonSegment(value: 'key', label: Text(tr.authKey)),
                ButtonSegment(value: 'password', label: Text(tr.authPassword)),
                ButtonSegment(value: 'default', label: Text(tr.authDefaultKeysDir(Platform.isWindows ? '.ssh' : '~/.ssh'))),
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
                  label: tr.privateKey,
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
              Expanded(child: LabeledField(label: tr.passphraseLabel(Secrets.storeName), controller: secret, obscure: true, onChanged: (_) => _touch())),
            ]),
            const SizedBox(height: 10),
            Wrap(spacing: 8, runSpacing: 8, crossAxisAlignment: WrapCrossAlignment.center, children: [
              Text(publicKey == null ? tr.noPublicKey : _short(publicKey!), style: mono(size: 12, color: C.text2)),
              if (publicKey != null)
                SecondaryButton(tr.copyPublicKey, small: true, onPressed: () {
                  Clipboard.setData(ClipboardData(text: publicKey!));
                  toast(context, tr.publicKeyCopied);
                }),
              SecondaryButton(tr.generateKey, small: true, onPressed: _generate),
            ]),
          ],
          if (h.auth == 'password')
            SizedBox(
              width: 380,
              child: LabeledField(label: tr.passwordLabel(Secrets.storeName), controller: secret, obscure: true, onChanged: (_) => _touch()),
            ),
          if (h.auth == 'inherit')
            Text(tr.inheritText(_defaultAuthText(widget.app)),
                style: const TextStyle(fontSize: 13, color: C.text2)),
          if (h.auth == 'default')
            Text(tr.triesKeys(shownPath('~/.ssh/id_ed25519')), style: const TextStyle(fontSize: 13, color: C.text2)),
        ]),
      ),
      const SizedBox(height: 12),
      // the host key identifies the server, not the user: outside the authentication box
      Wrap(spacing: 10, crossAxisAlignment: WrapCrossAlignment.center, children: [
            Text(tr.fingerprintLabel, style: const TextStyle(fontSize: 12, color: C.muted)),
            Text(h.fingerprint ?? tr.fingerprintNone, style: mono(size: 12, color: h.fingerprint == null ? C.muted : C.greenText)),
            if (h.fingerprintDate != null) Text(tr.fingerprintSeen(h.fingerprintDate!), style: const TextStyle(fontSize: 12, color: C.muted)),
            if (h.fingerprint != null)
              SecondaryButton(tr.forget, small: true, onPressed: () {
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
        Expanded(child: Text(tr.forwardsTitle, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600))),
        SecondaryButton(tr.add, small: true, onPressed: () {
          setState(() => h.forwards.add(SshForward()));
          _touch();
        }),
      ]),
      const SizedBox(height: 10),
      if (h.forwards.isEmpty)
        Text(tr.forwardsNone, style: const TextStyle(fontSize: 12.5, color: C.muted, height: 1.5)),
      for (final f in h.forwards) _forwardRow(f),
      const SizedBox(height: 20),
      Row(children: [
        Expanded(child: LabeledField(label: tr.startupCommand, controller: cmd, monospace: true, hint: 'htop', onChanged: (_) => _touch())),
        const SizedBox(width: 14),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            FieldLabel(tr.jumpHost),
            DropdownButtonFormField<String?>(
              isExpanded: true, // the field width, long choices cut instead of overflowing
              initialValue: others.any((o) => o.id == h.jumpHostId) ? h.jumpHostId : null,
              dropdownColor: C.card2,
              style: const TextStyle(fontSize: 14, color: C.text),
              items: [
                DropdownMenuItem(value: null, child: Text(tr.none)),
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
        Expanded(child: LabeledField(label: tr.keepalive, controller: keepAlive, monospace: true, onChanged: (_) => _touch())),
        const SizedBox(width: 14),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            FieldLabel(tr.themeAndFont),
            DropdownButtonFormField<String>(
              isExpanded: true, // the field width, long choices cut instead of overflowing
              initialValue: '${h.theme}/${h.fontSize.round()}',
              dropdownColor: C.card2,
              style: const TextStyle(fontSize: 14, color: C.text),
              items: [
                for (final t in ['night', 'light'])
                  for (final s in [12, 13, 14, 16])
                    DropdownMenuItem(value: '$t/$s', child: Text(tr.themeOption(t == 'night' ? tr.themeNight : tr.themeLight, s))),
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
    final portProblem = tr.portRange;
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
            items: [
              DropdownMenuItem(value: 'L', child: Text(tr.fwdLocal, maxLines: 1, overflow: TextOverflow.ellipsis)),
              DropdownMenuItem(value: 'R', child: Text(tr.fwdRemote, maxLines: 1, overflow: TextOverflow.ellipsis)),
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
                hint: tr.portHint,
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
                hint: tr.destHostHint,
                missing: !SshForward.validHost(f.targetHost),
                problem: f.targetHost.trim().isEmpty ? tr.requiredField : tr.hostOnlyProblem),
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
            decoration: fieldDecoration(hint: tr.portHint, missing: !SshForward.validPort(f.targetPort), problem: portProblem),
            onChanged: (v) {
              f.targetPort = port(v);
              _touch();
            },
          ),
        ),
        IconButton(
          tooltip: tr.removeForward,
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
    final (ok, msg) = await AppState.generateKey(stored, secret.text);
    if (mounted) toast(context, msg);
    if (!ok) return;
    setState(() => key.text = shownPath(stored));
    _touch();
    await _loadPublicKey();
  }
}

/// The default authentication of the settings, in a few words.
String _defaultAuthText(AppState app) {
  final s = app.store.settings;
  return s.defaultAuth == 'key'
      ? tr.defaultAuthKey(shownPath(s.defaultKeyPath))
      : tr.defaultAuthStdDir(shownPath('~/.ssh'));
}
