import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:xterm/xterm.dart';

import '../app_state.dart';
import '../ssh_session.dart';
import 'theme.dart';
import 'widgets.dart';

const _night = TerminalTheme(
  cursor: C.accent,
  selection: Color(0x664DA3FF),
  foreground: Color(0xFFC9D1DF),
  background: C.terminal,
  black: Color(0xFF1B2230),
  red: Color(0xFFFF6B6B),
  green: Color(0xFF7BE8B2),
  yellow: Color(0xFFF5B31B),
  blue: Color(0xFF8CC4FF),
  magenta: Color(0xFFD69CFF),
  cyan: Color(0xFF6FD6E0),
  white: Color(0xFFC9D1DF),
  brightBlack: Color(0xFF6E7A90),
  brightRed: Color(0xFFFF8F8F),
  brightGreen: Color(0xFFA2F2CB),
  brightYellow: Color(0xFFFFCC5C),
  brightBlue: Color(0xFFB0D7FF),
  brightMagenta: Color(0xFFE4BDFF),
  brightCyan: Color(0xFF9BE7EE),
  brightWhite: Color(0xFFF2F5FA),
  searchHitBackground: Color(0xFFFFE3CF),
  searchHitBackgroundCurrent: C.accent,
  searchHitForeground: C.terminal,
);

const _light = TerminalTheme(
  cursor: Color(0xFFD9620B),
  selection: Color(0x553B82F6),
  foreground: Color(0xFF1F2430),
  background: Color(0xFFFAFAF7),
  black: Color(0xFF1F2430),
  red: Color(0xFFC0392B),
  green: Color(0xFF1E8449),
  yellow: Color(0xFFB7791F),
  blue: Color(0xFF2563EB),
  magenta: Color(0xFF8E44AD),
  cyan: Color(0xFF0E7490),
  white: Color(0xFFD5D8DE),
  brightBlack: Color(0xFF6B7280),
  brightRed: Color(0xFFE74C3C),
  brightGreen: Color(0xFF27AE60),
  brightYellow: Color(0xFFD69E2E),
  brightBlue: Color(0xFF3B82F6),
  brightMagenta: Color(0xFF9B59B6),
  brightCyan: Color(0xFF0891B2),
  brightWhite: Color(0xFFFFFFFF),
  searchHitBackground: Color(0xFFFFE08A),
  searchHitBackgroundCurrent: Color(0xFFFF9F43),
  searchHitForeground: Color(0xFF1F2430),
);

class TerminalPage extends StatelessWidget {
  const TerminalPage({super.key, required this.app});
  final AppState app;

  @override
  Widget build(BuildContext context) {
    if (app.terminals.isEmpty) return _empty(context);
    final cur = app.terminals[app.currentTerminal.clamp(0, app.terminals.length - 1)];
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          // the tabs, with the buttons that act on them right after the last one
          Expanded(
            child: _TabStrip(
              count: app.terminals.length,
              current: app.currentTerminal,
              tab: (i) => _tab(context, app.terminals[i], i == app.currentTerminal, () => app.selectTerminal(i)),
              onMove: app.moveTerminal,
              trailing: [
                const SizedBox(width: 4),
                if (app.terminals.length > 1) _allButton(),
                _newButton(context),
              ],
            ),
          ),
          // the buttons of the terminal shown, apart, with its state under them
          Container(
            margin: const EdgeInsets.only(left: 12),
            padding: const EdgeInsets.only(left: 12),
            decoration: const BoxDecoration(border: Border(left: BorderSide(color: C.border2))),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 340),
              child: Column(crossAxisAlignment: CrossAxisAlignment.end, mainAxisSize: MainAxisSize.min, children: [
                Row(mainAxisSize: MainAxisSize.min, children: _terminalButtons(context, cur)),
                const SizedBox(height: 4),
                // one short line per piece of state, never cut
                for (final (text, color) in _status(cur))
                  Padding(
                    padding: const EdgeInsets.only(top: 1),
                    child: Text(text, textAlign: TextAlign.right, style: TextStyle(fontSize: 11.5, color: color, height: 1.3)),
                  ),
              ]),
            ),
          ),
        ]),
        const SizedBox(height: 10),
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              color: cur.host.theme == 'light' ? _light.background : C.terminal,
              border: Border.all(color: C.border),
              borderRadius: BorderRadius.circular(12),
            ),
            clipBehavior: Clip.antiAlias,
            padding: const EdgeInsets.fromLTRB(12, 10, 6, 6),
            child: Stack(children: [
              Positioned.fill(
                child: TerminalView(
                  cur.terminal,
                  key: ObjectKey(cur),
                  theme: cur.host.theme == 'light' ? _light : _night,
                  textStyle: TerminalStyle(fontFamily: monoFamily, fontFamilyFallback: monoFallback, fontSize: cur.host.fontSize),
                  controller: cur.controller,
                  autofocus: true,
                  onKeyEvent: (node, e) => _controlKey(context, cur, e),
                  onSecondaryTapDown: (d, _) => _contextMenu(context, cur, d.globalPosition),
                ),
              ),
              if (cur.state == TermState.detached) Center(child: _resumeCard(cur)),
            ]),
          ),
        ),
      ]),
    );
  }

  /// Keys handled here before the terminal widget, which relies on the modifier state of the framework: with a
  /// remapped key (fn <-> Control on a MacBook), macOS reports Control without Flutter seeing it pressed, so the
  /// widget let Ctrl-C go (the system beeped, nothing reached the shell).
  /// - a control character given by the system ("\x03" for Ctrl-C, whatever the layout) is sent as is;
  /// - on macOS, Option + key types the character of the layout ({ [ | ~ \ … on a French keyboard), as in the
  ///   macOS Terminal, instead of ESC + key; dead keys (Option-n then space…) go to the system input method;
  /// - Ctrl + key without character: from the letter of the key.
  KeyEventResult _controlKey(BuildContext context, SshTerminal t, KeyEvent e) {
    final kb = HardwareKeyboard.instance;
    if (e is KeyUpEvent || t.terminal.onOutput == null) return KeyEventResult.ignored;
    final ch = e.character;
    final k = e.logicalKey;
    // paste: Shift+Insert (everywhere) and Ctrl+Shift+V (Windows, Linux); without this, Shift+Insert sent ESC [2~
    final paste = (k == LogicalKeyboardKey.insert && kb.isShiftPressed && !kb.isControlPressed && !kb.isAltPressed) ||
        (!Platform.isMacOS && k == LogicalKeyboardKey.keyV && kb.isControlPressed && kb.isShiftPressed && !kb.isAltPressed);
    if (paste) {
      if (e is KeyDownEvent) _paste(t); // bracketed paste when the program asked for it
      return KeyEventResult.handled;
    }
    // copy the selection: Enter (as in the Windows console; the key is not sent), Ctrl+Insert, Ctrl+Shift+C
    // (Windows, Linux); Cmd+C on macOS is the terminal widget's own shortcut
    final enter = k == LogicalKeyboardKey.enter || k == LogicalKeyboardKey.numpadEnter;
    final copyKey = (k == LogicalKeyboardKey.insert && kb.isControlPressed && !kb.isShiftPressed && !kb.isAltPressed) ||
        (!Platform.isMacOS && k == LogicalKeyboardKey.keyC && kb.isControlPressed && kb.isShiftPressed && !kb.isAltPressed);
    if ((copyKey || (enter && !kb.isControlPressed && !kb.isAltPressed && !kb.isMetaPressed && !kb.isShiftPressed)) &&
        t.controller.selection != null) {
      if (e is KeyDownEvent) _copy(context, t);
      return KeyEventResult.handled;
    }
    if (copyKey) return KeyEventResult.handled; // nothing selected: nothing to copy, nothing sent
    final special = k == LogicalKeyboardKey.tab ||
        k == LogicalKeyboardKey.enter ||
        k == LogicalKeyboardKey.numpadEnter ||
        k == LogicalKeyboardKey.escape ||
        k == LogicalKeyboardKey.backspace;
    if (!special && !kb.isMetaPressed && ch != null && ch.length == 1 && ch.codeUnitAt(0) < 0x20) {
      _verbose(e, ch);
      t.terminal.onOutput!(ch);
      return KeyEventResult.handled;
    }
    if (Platform.isMacOS && kb.isAltPressed && !kb.isMetaPressed && !kb.isControlPressed && !special) {
      if (ch != null && ch.isNotEmpty && ch.codeUnitAt(0) >= 0x20 && !(ch.codeUnitAt(0) >= 0xF700 && ch.codeUnitAt(0) <= 0xF8FF)) {
        _verbose(e, ch);
        t.terminal.onOutput!(ch);
        return KeyEventResult.handled;
      }
      // dead key or arrow: arrows keep the terminal's handling, a dead key goes to the input method
      if (ch == null || ch.isEmpty) return KeyEventResult.skipRemainingHandlers;
      return KeyEventResult.ignored;
    }
    // Windows: the text input of the terminal widget gets nothing, so the character of the key (AltGr, reported
    // as Ctrl + Alt, included: @ # { [ | on AZERTY) is sent from here
    final altGr = kb.isControlPressed && kb.isAltPressed;
    if (Platform.isWindows && !special && !kb.isMetaPressed && (altGr || (!kb.isControlPressed && !kb.isAltPressed)) &&
        ch != null && ch.isNotEmpty && ch.codeUnitAt(0) >= 0x20 && ch.codeUnitAt(0) != 0x7f) {
      _verbose(e, ch);
      t.terminal.onOutput!(ch);
      return KeyEventResult.handled;
    }
    final ctrl = kb.isControlPressed;
    if (!ctrl || kb.isMetaPressed || kb.isAltPressed) return KeyEventResult.ignored;
    String? out;
    {
      final letter = _letter(e.logicalKey) ?? _physicalLetter(e.physicalKey);
      if (letter != null) {
        out = String.fromCharCode(letter);
      } else if (e.logicalKey == LogicalKeyboardKey.space) {
        out = '\x00';
      } else if (e.logicalKey == LogicalKeyboardKey.bracketLeft) {
        out = '\x1b';
      } else if (e.logicalKey == LogicalKeyboardKey.backslash) {
        out = '\x1c';
      } else if (e.logicalKey == LogicalKeyboardKey.bracketRight) {
        out = '\x1d';
      }
    }
    if (out == null) return KeyEventResult.ignored;
    _verbose(e, out);
    t.terminal.onOutput!(out);
    return KeyEventResult.handled;
  }

  /// The selected text to the clipboard (trailing blanks of each line dropped), then the selection goes away.
  void _copy(BuildContext context, SshTerminal t) {
    final sel = t.controller.selection;
    if (sel == null) return;
    final text = t.terminal.buffer.getText(sel).split('\n').map((l) => l.trimRight()).join('\n');
    t.controller.clearSelection();
    if (text.isEmpty) return;
    Clipboard.setData(ClipboardData(text: text));
    toast(context, 'Copié dans le presse-papiers');
  }

  Future<void> _paste(SshTerminal t) async {
    final s = (await Clipboard.getData(Clipboard.kTextPlain))?.text;
    if (s != null && s.isNotEmpty && t.terminal.onOutput != null) t.terminal.paste(s);
  }

  /// Right click: Copy (with a selection) and Paste, with their shortcuts.
  Future<void> _contextMenu(BuildContext context, SshTerminal t, Offset at) async {
    final hasSel = t.controller.selection != null;
    final mac = Platform.isMacOS;
    PopupMenuItem<String> item(String v, String label, String keys, bool on) => PopupMenuItem(
          value: v,
          enabled: on,
          height: 34,
          child: Row(children: [
            Expanded(child: Text(label, style: const TextStyle(fontSize: 13.5))),
            const SizedBox(width: 24),
            Text(keys, style: const TextStyle(fontSize: 12, color: C.muted)),
          ]),
        );
    final r = await showMenu<String>(
      context: context,
      color: C.card2,
      position: RelativeRect.fromLTRB(at.dx, at.dy, at.dx, at.dy),
      items: [
        item('copy', 'Copier', mac ? '⌘C · ↩' : 'Ctrl+Maj+C · Entrée', hasSel),
        item('paste', 'Coller', mac ? '⌘V' : 'Ctrl+Maj+V · Maj+Inser', true),
      ],
    );
    if (r == 'copy' && context.mounted) _copy(context, t);
    if (r == 'paste') await _paste(t);
  }

  void _verbose(KeyEvent e, String sent) {
    if (!app.store.settings.verbose) return;
    app.log('Touche : 0x${e.logicalKey.keyId.toRadixString(16)}, caractère ${e.character?.codeUnits}, envoyé ${sent.codeUnits}');
  }

  /// 1 to 26 for the keys A to Z.
  static int? _letter(LogicalKeyboardKey? k) {
    if (k == null) return null;
    final id = k.keyId;
    if (id >= LogicalKeyboardKey.keyA.keyId && id <= LogicalKeyboardKey.keyZ.keyId) return id - LogicalKeyboardKey.keyA.keyId + 1;
    return null;
  }

  /// Last resort, by key position (QWERTY): right for C, D, L, R, U, X... on an AZERTY keyboard too.
  static int? _physicalLetter(PhysicalKeyboardKey k) {
    final id = k.usbHidUsage;
    if (id >= PhysicalKeyboardKey.keyA.usbHidUsage && id <= PhysicalKeyboardKey.keyZ.usbHidUsage) {
      return id - PhysicalKeyboardKey.keyA.usbHidUsage + 1;
    }
    return null;
  }

  /// Reconnect (when closed) and close, for the terminal shown.
  List<Widget> _terminalButtons(BuildContext context, SshTerminal cur) => [
          if (cur.state == TermState.detached) ...[
            FilledButton.icon(
              onPressed: cur.reconnect,
              icon: const Icon(Icons.play_arrow, size: 18),
              label: const Text('Reprendre'),
              style: FilledButton.styleFrom(backgroundColor: C.accent, foregroundColor: C.onAccent, minimumSize: const Size(0, 38)),
            ),
            const SizedBox(width: 6),
          ],
          if (cur.state == TermState.closed || cur.state == TermState.failed) ...[
            IconButton(
              tooltip: cur.persistent ? 'Se reconnecter et retrouver la session' : 'Se reconnecter',
              onPressed: cur.reconnect,
              icon: const Icon(Icons.refresh, size: 18, color: C.text2),
              style: IconButton.styleFrom(backgroundColor: C.card2, side: const BorderSide(color: C.border2)),
            ),
            const SizedBox(width: 6),
          ],
      ];

  /// Over the terminal of a detached session: what it is and the button to resume it.
  Widget _resumeCard(SshTerminal t) => Container(
        constraints: const BoxConstraints(maxWidth: 420),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: C.card2.withValues(alpha: 0.96),
          border: Border.all(color: C.border2),
          borderRadius: BorderRadius.circular(14),
          boxShadow: const [BoxShadow(color: Color(0x99000000), blurRadius: 24, offset: Offset(0, 8))],
        ),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text('Session « ${t.sessionLabel} » détachée', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          Text('Elle continue sur ${t.host.title} et peut être reprise là où vous l’avez laissée.',
              textAlign: TextAlign.center, style: const TextStyle(fontSize: 13, color: C.text2, height: 1.4)),
          const SizedBox(height: 14),
          PrimaryButton('Reprendre la session', onPressed: t.reconnect),
        ]),
      );

  /// State of a terminal, as short lines (text, colour).
  List<(String, Color)> _status(SshTerminal t) {
    final left = t.anonymousSecondsLeft;
    return switch (t.state) {
      TermState.connecting => [(app.settings.direct ? 'connexion directe…' : 'connexion par le tunnel DNS…', C.muted)],
      TermState.open => [
          ('${t.direct ? 'SSH direct, sans DNS' : 'via le tunnel DNS'}${t.host.fingerprint != null ? ' · empreinte vérifiée' : ''}', C.muted),
          if (t.persistent) ('session persistante « ${t.sessionLabel} »', C.muted),
          if (left != null) ('connexion anonyme coupée dans ${left ~/ 60}:${(left % 60).toString().padLeft(2, '0')}', left <= 20 ? C.accent : C.warnText),
        ],
      TermState.closed => [('session terminée', C.muted)],
      TermState.detached => [('session « ${t.sessionLabel} » détachée', C.warnText), ('elle continue sur le serveur', C.muted)],
      TermState.failed => [('échec de la connexion', C.redText)],
    };
  }

  Widget _tab(BuildContext context, SshTerminal t, bool selected, VoidCallback onTap) => Padding(
        padding: const EdgeInsets.only(right: 4),
        child: TextButton(
          onPressed: onTap,
          style: TextButton.styleFrom(
            backgroundColor: selected ? C.selected : Colors.transparent,
            foregroundColor: selected ? C.text : C.muted,
            side: BorderSide(color: selected ? C.border2 : Colors.transparent),
            minimumSize: const Size(0, 34),
            padding: const EdgeInsets.only(left: 12, right: 4),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
          child: Row(children: [
            t.state == TermState.detached
                ? Container(
                    width: 7,
                    height: 7,
                    decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: C.warnText, width: 1.3)),
                  )
                : Dot(switch (t.state) {
                    TermState.open => C.green,
                    TermState.connecting => C.accent,
                    _ => C.dim,
                  }, size: 7),
            const SizedBox(width: 8),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 180),
              child: Text(t.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 13, fontStyle: t.state == TermState.detached ? FontStyle.italic : FontStyle.normal)),
            ),
            const SizedBox(width: 6),
            _closeControl(context, t),
          ]),
        ),
      );

  /// The cross of a tab: closes a plain terminal; for a persistent one, a menu (Détacher / Terminer).
  Widget _closeControl(BuildContext context, SshTerminal t) {
    const cross = SizedBox(width: 20, height: 20, child: Icon(Icons.close, size: 14, color: C.muted));
    if (!t.persistent) {
      return Tooltip(
        message: 'Fermer la session SSH',
        child: InkWell(borderRadius: BorderRadius.circular(5), onTap: () => app.closeTerminal(t), child: cross),
      );
    }
    return PopupMenuButton<String>(
      tooltip: 'Fermer',
      color: C.card2,
      padding: EdgeInsets.zero,
      onSelected: (v) async {
        if (v == 'detach') {
          t.detach();
        } else if (await confirm(
            context,
            'Terminer la session « ${t.sessionLabel} » ?',
            'Les programmes qui tournent dans cette session sur ${t.host.title} seront arrêtés.'
                '${t.connected ? '' : '\n\nL’onglet n’est pas connecté : une connexion sera rouverte pour cela '
                    '(mot de passe ou passphrase demandés s’ils ne sont pas enregistrés). Si elle échoue, '
                    'l’onglet est fermé quand même et la session peut rester sur le serveur.'}',
            ok: 'Terminer')) {
          await t.endPersistentSession();
        }
      },
      // two short choices; the details are in their tooltips (and Terminate asks for confirmation)
      itemBuilder: (_) => [
        if (t.state != TermState.detached)
          const PopupMenuItem(
            value: 'detach',
            height: 34,
            child: Tooltip(
              message: 'L’onglet reste ; la session continue sur le serveur et pourra être reprise',
              child: Text('Détacher', style: TextStyle(fontSize: 13.5)),
            ),
          ),
        PopupMenuItem(
          value: 'end',
          height: 34,
          child: Tooltip(
            message: 'Arrête la session « ${t.sessionLabel} » sur le serveur et ferme l’onglet',
            child: const Text('Terminer', style: TextStyle(fontSize: 13.5)),
          ),
        ),
      ],
      child: cross,
    );
  }

  /// All the terminals in a menu (with their state), when they do not all fit in the bar.
  Widget _allButton() => PopupMenuButton<int>(
        tooltip: 'Tous les terminaux',
        color: C.card2,
        onSelected: app.selectTerminal,
        itemBuilder: (_) => [
          for (var i = 0; i < app.terminals.length; i++)
            PopupMenuItem(
              value: i,
              child: Row(children: [
                Dot(switch (app.terminals[i].state) {
                  TermState.open => C.green,
                  TermState.connecting => C.accent,
                  _ => C.dim,
                }, size: 7),
                const SizedBox(width: 10),
                Text(app.terminals[i].title,
                    style: TextStyle(fontSize: 13, fontWeight: i == app.currentTerminal ? FontWeight.w600 : FontWeight.w400)),
              ]),
            ),
        ],
        child: Container(
          height: 34,
          padding: const EdgeInsets.symmetric(horizontal: 10),
          margin: const EdgeInsets.only(left: 4, right: 4),
          decoration: BoxDecoration(border: Border.all(color: C.border2), borderRadius: BorderRadius.circular(8)),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            const Icon(Icons.view_list_outlined, size: 16, color: C.text2),
            const SizedBox(width: 6),
            Text('${app.terminals.length}', style: mono(size: 12.5, color: C.text2)),
          ]),
        ),
      );

  Widget _newButton(BuildContext context) {
    final box = Container(
      width: 34,
      height: 34,
      decoration: BoxDecoration(border: Border.all(color: C.border2), borderRadius: BorderRadius.circular(8)),
      child: const Icon(Icons.add, size: 18, color: C.muted),
    );
    // a single host: no choice to offer, the button opens its terminal
    final hosts = app.store.hosts;
    if (hosts.length == 1) {
      final h = hosts.single;
      return Tooltip(
        message: h.missing.isEmpty ? 'Nouveau terminal vers ${h.title}' : 'À remplir dans Hôtes SSH : ${h.missing.join(', ')}',
        child: InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: h.missing.isEmpty ? () => app.openTerminal(h) : null,
          child: Opacity(opacity: h.missing.isEmpty ? 1 : 0.4, child: box),
        ),
      );
    }
    return PopupMenuButton<String>(
        tooltip: 'Nouveau terminal',
        color: C.card2,
        onSelected: (id) {
          final h = app.hostById(id);
          if (h != null) app.openTerminal(h);
        },
        itemBuilder: (_) => [
          for (final h in app.store.hosts)
            PopupMenuItem(
              value: h.id,
              enabled: h.missing.isEmpty,
              child: Text(h.missing.isEmpty ? h.title : '${h.title} (à compléter)'),
            ),
          if (app.store.hosts.isEmpty) const PopupMenuItem(enabled: false, child: Text('Aucun hôte : ajoutez-en dans « Hôtes SSH »')),
        ],
        child: box,
      );
  }

  Widget _empty(BuildContext context) => Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          const Icon(Icons.terminal, size: 40, color: C.dim),
          const SizedBox(height: 14),
          const Text('Aucune session SSH ouverte', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          Text(app.settings.direct ? 'Choisissez un hôte : connexion SSH directe, sans le tunnel DNS.' : 'Choisissez un hôte : la connexion passe par le tunnel DNS.', style: const TextStyle(color: C.muted)),
          const SizedBox(height: 18),
          Wrap(spacing: 8, runSpacing: 8, alignment: WrapAlignment.center, children: [
            for (final h in app.store.hosts)
              Tooltip(
                message: h.missing.isEmpty ? '' : 'À remplir dans Hôtes SSH : ${h.missing.join(', ')}',
                child: SecondaryButton(h.title, onPressed: h.missing.isEmpty ? () => app.openTerminal(h) : null),
              ),
            PrimaryButton('Gérer les hôtes', onPressed: () => app.selectTab('hosts')),
          ]),
        ]),
      );
}

/// The terminal tabs in a horizontal strip that scrolls: scroll bar, mouse wheel (vertical too), arrow buttons when
/// the tabs overflow, and the current tab brought into view when it changes.
class _TabStrip extends StatefulWidget {
  const _TabStrip({required this.count, required this.current, required this.tab, required this.onMove, this.trailing = const []});
  final int count;
  final int current;
  final Widget Function(int) tab;

  /// A tab dragged with the mouse onto another one: (from, to).
  final void Function(int from, int to) onMove;

  /// Widgets right after the last tab (stay visible when the tabs scroll).
  final List<Widget> trailing;

  @override
  State<_TabStrip> createState() => _TabStripState();
}

class _TabStripState extends State<_TabStrip> {
  final _scroll = ScrollController();
  final _keys = <int, GlobalKey>{};
  bool _left = false, _right = false;

  GlobalKey _key(int i) => _keys.putIfAbsent(i, GlobalKey.new);

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_update);
    WidgetsBinding.instance.addPostFrameCallback((_) => _reveal());
  }

  @override
  void didUpdateWidget(_TabStrip old) {
    super.didUpdateWidget(old);
    if (old.current != widget.current || old.count != widget.count) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _reveal());
    }
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _update() {
    if (!mounted || !_scroll.hasClients) return;
    final p = _scroll.position;
    final left = p.pixels > 1, right = p.pixels < p.maxScrollExtent - 1;
    if (left != _left || right != _right) {
      setState(() {
        _left = left;
        _right = right;
      });
      // the arrows take room from the strip: the current tab may be hidden again
      WidgetsBinding.instance.addPostFrameCallback((_) => _reveal());
    }
  }

  /// Brings the current tab into view (no move when it is already fully visible).
  void _reveal() {
    if (!mounted) return;
    final c = _keys[widget.current]?.currentContext;
    if (c != null && _scroll.hasClients) {
      Scrollable.ensureVisible(c, alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtEnd);
      Scrollable.ensureVisible(c, alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtStart);
    }
    _update();
  }

  /// A tab that can be dragged sideways onto another one (a mark shows where it goes).
  Widget _draggable(int i) {
    final tab = widget.tab(i);
    return Draggable<int>(
      data: i,
      axis: Axis.horizontal,
      affinity: Axis.horizontal,
      feedback: Material(color: Colors.transparent, child: Opacity(opacity: 0.85, child: tab)),
      childWhenDragging: Opacity(opacity: 0.3, child: tab),
      child: DragTarget<int>(
        onWillAcceptWithDetails: (d) => d.data != i,
        onAcceptWithDetails: (d) => widget.onMove(d.data, i),
        builder: (context, candidates, _) {
          if (candidates.isEmpty) return tab;
          final from = candidates.first ?? i;
          // the tab will go on the side it comes from: before when dragged leftwards, after when rightwards
          final side = BorderSide(color: C.accent, width: 2);
          return Container(
            decoration: BoxDecoration(border: from > i ? Border(left: side) : Border(right: side)),
            child: tab,
          );
        },
      ),
    );
  }

  void _by(double dx) {
    if (!_scroll.hasClients) return;
    final p = _scroll.position;
    _scroll.animateTo((p.pixels + dx).clamp(0.0, p.maxScrollExtent), duration: const Duration(milliseconds: 200), curve: Curves.easeOut);
  }

  Widget _arrow(IconData icon, String tip, VoidCallback onTap) => SizedBox(
        width: 26,
        height: 34,
        child: IconButton(tooltip: tip, padding: EdgeInsets.zero, iconSize: 18, onPressed: onTap, icon: Icon(icon, color: C.text2)),
      );

  @override
  Widget build(BuildContext context) => Row(children: [
        if (_left) _arrow(Icons.chevron_left, 'Terminaux précédents', () => _by(-240)),
        Flexible(
          child: Listener(
            // a vertical wheel scrolls the strip sideways
            onPointerSignal: (e) {
              if (e is PointerScrollEvent && _scroll.hasClients) {
                final d = e.scrollDelta.dy.abs() > e.scrollDelta.dx.abs() ? e.scrollDelta.dy : e.scrollDelta.dx;
                _scroll.jumpTo((_scroll.position.pixels + d).clamp(0.0, _scroll.position.maxScrollExtent));
              }
            },
            child: NotificationListener<ScrollMetricsNotification>(
              onNotification: (_) {
                WidgetsBinding.instance.addPostFrameCallback((_) => _update());
                return false;
              },
              child: Scrollbar(
                controller: _scroll,
                thumbVisibility: false, // the ‹ › arrows already tell (the theme shows scrollbars always)
                trackVisibility: false,
                thickness: 3,
                radius: const Radius.circular(2),
                child: SingleChildScrollView(
                  controller: _scroll,
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(children: [
                    for (var i = 0; i < widget.count; i++) KeyedSubtree(key: _key(i), child: _draggable(i)),
                  ]),
                ),
              ),
            ),
          ),
        ),
        if (_right) _arrow(Icons.chevron_right, 'Terminaux suivants', () => _by(240)),
        ...widget.trailing,
      ]);
}
