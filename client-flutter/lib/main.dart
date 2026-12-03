import 'dart:async';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';

// ignore_for_file: deprecated_member_use
import 'package:tray_manager/legacy.dart';
import 'package:window_manager/legacy.dart';

import 'src/app_state.dart';
import 'src/desktop.dart';
import 'src/l10n.dart';
import 'src/model.dart';
import 'src/ssh_session.dart';
import 'src/rust/frb_generated.dart';
import 'src/ui/home.dart';
import 'src/ui/theme.dart';

final _shotKey = GlobalKey();

Future<void> main(List<String> args) async {
  WidgetsFlutterBinding.ensureInitialized();
  await RustLib.init();
  resolveUserLocale(null);
  final store = Store();
  await store.load();
  final app = AppState(store);
  await app.init();
  final desktop = Desktop(app);
  // started at login: menu bar only, the permanent tunnels listen
  final hidden = Platform.environment['VOD_HIDDEN'] == '1' || args.contains('--hidden');
  await desktop.init(startHidden: hidden && store.settings.onboarded);
  runApp(VpnOverDnsApp(app: app));
  // development only: VOD_SHOTS=<directory> saves a picture of every tab (no screen recording permission needed)
  final shots = Platform.environment['VOD_SHOTS'];
  if (kDebugMode && shots != null) _screenshots(app, shots);
}

Future<void> _screenshots(AppState app, String dir) async {
  await Future<void>.delayed(const Duration(seconds: 3));
  final open = Platform.environment['VOD_OPEN_HOST'];
  // VOD_TEST_HOST=user@host[,persist[,session name]]: a host that is not saved in the configuration
  final test = Platform.environment['VOD_TEST_HOST']?.split(',');
  final host = test != null
      ? HostDef(
          name: 'test',
          host: test[0].split('@').last,
          user: test[0].split('@').first,
          auth: 'default',
          persist: test.length > 1 ? test[1] : 'off',
          sessionName: test.length > 2 ? test[2] : 'vpnoverdns')
      : app.store.hosts.where((h) => h.name == open).firstOrNull;
  // VOD_OPEN_COUNT=n: n terminals to that host (the tab bar with many terminals)
  final count = int.tryParse(Platform.environment['VOD_OPEN_COUNT'] ?? '') ?? 1;
  if (host != null) {
    for (var i = 1; i < count; i++) {
      app.openTerminal(host);
      await Future<void>.delayed(const Duration(milliseconds: 300));
    }
    app.openTerminal(host);
    await Future<void>.delayed(const Duration(seconds: 12));
    if (Platform.environment['VOD_TEST_CTRLC'] == '1' && app.terminals.isNotEmpty) await _testCtrlC(app, dir);
  }
  if (Platform.environment['VOD_TYPE'] != null && app.terminals.isNotEmpty) await _type(app, dir);
  await Future<void>.delayed(Duration(seconds: int.tryParse(Platform.environment['VOD_SHOT_WAIT'] ?? '') ?? 3));
  final tabs = (Platform.environment['VOD_SHOT_TABS'] ?? 'terminal,tunnels,hosts,settings,log').split(',');
  // VOD_FAKE_RATE=down,up (kbit/s): to look at the gauge with traffic
  final fake = Platform.environment['VOD_FAKE_RATE']?.split(',').map(double.parse).toList();
  if (fake != null) {
    Timer.periodic(const Duration(milliseconds: 200), (_) {
      app.downRate = fake[0];
      app.upRate = fake[1];
      app.changed();
    });
    await Future<void>.delayed(const Duration(seconds: 2));
  }
  if (Platform.environment['VOD_FAKE_HISTORY'] == '1') app.debugFillHistory();
  final window = Platform.environment['VOD_HISTORY'];
  if (window != null) app.historyWindow = HistoryWindow.values.byName(window);
  // VOD_HOVER=x,y: the mouse rests there (logical pixels of the window) when the pictures are taken
  final hover = Platform.environment['VOD_HOVER']?.split(',').map(double.parse).toList();
  for (final t in tabs) {
    app.selectTab(t);
    await _gestures(t);
    if (hover != null) {
      await Future<void>.delayed(const Duration(milliseconds: 500));
      GestureBinding.instance.handlePointerEvent(PointerHoverEvent(position: Offset(hover[0], hover[1]), kind: PointerDeviceKind.mouse));
      await Future<void>.delayed(const Duration(milliseconds: 900));
    }
    await Future<void>.delayed(const Duration(milliseconds: 1500));
    final b = _shotKey.currentContext?.findRenderObject() as RenderRepaintBoundary?;
    if (b == null) continue;
    final img = await b.toImage(pixelRatio: 1);
    final png = await img.toByteData(format: ui.ImageByteFormat.png);
    await File('$dir/$t.png').writeAsBytes(png!.buffer.asUint8List());
  }
  // self-test of what the pictures do not show: window visibility, menu bar item
  final visible = await windowManager.isVisible();
  final tray = await trayManager.getBounds();
  await File('$dir/selftest.txt').writeAsString('window visible: $visible; tray item bounds: $tray\n'
      'tabs: ${app.terminals.map((x) => '${x.title}=${x.state.name}').join(', ')}; '
      'selected: ${app.terminals.isEmpty ? '-' : app.terminals[app.currentTerminal].title}\n'
      '${app.terminals.map(_describeTerminal).join('\n')}\n');
  await File('$dir/done').writeAsString('ok');
}

/// Development only: runs `sleep 30` in the open terminal, then feeds Ctrl-C key events to the focused widget
/// as the engine would, and saves what the terminal shows.
Future<void> _testCtrlC(AppState app, String dir) async {
  final t = app.terminals.last;
  app.selectTab('terminal');
  await Future<void>.delayed(const Duration(seconds: 1));
  t.terminal.onOutput?.call('sleep 30; echo "RC=\$?"\r');
  await Future<void>.delayed(const Duration(seconds: 3));
  final ts = Duration(milliseconds: DateTime.now().millisecondsSinceEpoch);
  final kb = HardwareKeyboard.instance;
  final focus = FocusManager.instance.primaryFocus;
  // as macOS gives it with fn and Control swapped: no Control key event, only the control character
  final events = <KeyEvent>[
    KeyDownEvent(physicalKey: PhysicalKeyboardKey.keyC, logicalKey: LogicalKeyboardKey.keyC, character: '\x03', timeStamp: ts),
    KeyUpEvent(physicalKey: PhysicalKeyboardKey.keyC, logicalKey: LogicalKeyboardKey.keyC, timeStamp: ts),
  ];
  final dispatch = ServicesBinding.instance.keyEventManager.keyMessageHandler;
  final handled = <bool>[
    for (final e in events) (kb.handleKeyEvent(e) | (dispatch?.call(KeyMessage([e], null)) ?? false)),
  ];
  await Future<void>.delayed(const Duration(seconds: 6));
  final b = t.terminal.buffer;
  final lines = [for (var i = 0; i < b.lines.length; i++) b.lines[i].getText(0, b.lines[i].length).trimRight()]
      .where((l) => l.isNotEmpty)
      .toList();
  await File('$dir/ctrlc.txt').writeAsString('focus: $focus\nhandled: $handled\n${lines.skip(lines.length > 12 ? lines.length - 12 : 0).join('\n')}\n');
}

/// Development only: VOD_TYPE="cmd1||cmd2||^D" types each command (Enter after it; ^D = Ctrl-D) in the open terminal,
/// VOD_TYPE_WAIT seconds apart (default 4); VOD_END_SESSION=1 then ends the persistent session. The screen and the
/// terminal state are saved in typed.txt.
Future<void> _type(AppState app, String dir) async {
  // the terminal opened by the test (not a detached tab found on the server)
  final t = app.terminals.firstWhere((x) => x.state != TermState.detached, orElse: () => app.terminals.last);
  final wait = Duration(seconds: int.tryParse(Platform.environment['VOD_TYPE_WAIT'] ?? '') ?? 4);
  final log = StringBuffer();
  for (final c in Platform.environment['VOD_TYPE']!.split('||')) {
    if (c.startsWith('^SELECT')) {
      app.selectTerminal(int.parse(c.substring(7)));
    } else if (c.startsWith('^RESOLVER=')) {
      unawaited(app.setTransport(resolver: c.substring(10)));
    } else if (c == '^DISCONNECT') {
      app.disconnect(); // the Disconnect button
    } else if (c == '^DETACH') {
      t.detach(); // menu of the close button
    } else if (c == '^RESUME') {
      unawaited(t.reconnect()); // Reprendre
    } else if (c == '^BD') {
      t.terminal.onOutput?.call('${String.fromCharCode(2)}d'); // tmux: Ctrl-b d
    } else {
      t.terminal.onOutput?.call(c == '^D' ? String.fromCharCode(4) : '$c${String.fromCharCode(13)}');
    }
    await Future<void>.delayed(wait);
    log.writeln('[after "$c": terminal ${t.state.name}, DNS session ${app.session.name}, resolver ${app.resolverInUse}; tabs: '
        '${app.terminals.map((x) => '${x.title}=${x.state.name}').join(', ')}]');
  }
  String screen() {
    final b = t.terminal.buffer;
    final lines = [for (var i = 0; i < b.lines.length; i++) b.lines[i].getText(0, b.lines[i].length).trimRight()]
        .where((l) => l.isNotEmpty)
        .toList();
    return lines.skip(lines.length > 30 ? lines.length - 30 : 0).join(String.fromCharCode(10));
  }

  log.writeln('--- screen');
  log.writeln(screen());
  if (Platform.environment['VOD_END_SESSION'] == '1') {
    await t.endPersistentSession();
    log.writeln('--- after end: terminals open ${app.terminals.length}');
  }
  await File('$dir/typed.txt').writeAsString(log.toString());
}

/// Development only, on the tab [tab] of the window before its picture: VOD_DRAG=x1,y1,x2,y2 drags the mouse (a tab onto
/// another one), VOD_CLICK=x,y[;x,y…] clicks (each) then waits VOD_CLICK_WAIT seconds (default 2); VOD_GESTURE_TAB names the tab
/// (default terminal).
Future<void> _gestures(String tab) async {
  if (tab != (Platform.environment['VOD_GESTURE_TAB'] ?? 'terminal')) return;
  await Future<void>.delayed(const Duration(milliseconds: 800));
  final g = GestureBinding.instance;
  final drag = Platform.environment['VOD_DRAG']?.split(',').map(double.parse).toList();
  if (drag != null) {
    final a = Offset(drag[0], drag[1]), b = Offset(drag[2], drag[3]);
    g.handlePointerEvent(PointerDownEvent(pointer: 7, position: a, kind: PointerDeviceKind.mouse, buttons: kPrimaryMouseButton));
    for (var i = 1; i <= 20; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 30));
      g.handlePointerEvent(PointerMoveEvent(
          pointer: 7,
          position: Offset.lerp(a, b, i / 20)!,
          delta: (b - a) / 20,
          kind: PointerDeviceKind.mouse,
          buttons: kPrimaryMouseButton));
    }
    await Future<void>.delayed(const Duration(milliseconds: 200));
    g.handlePointerEvent(PointerUpEvent(pointer: 7, position: b, kind: PointerDeviceKind.mouse));
    await Future<void>.delayed(const Duration(milliseconds: 500));
  }
  // several clicks: x1,y1;x2,y2…
  for (final p in (Platform.environment['VOD_CLICK'] ?? '').split(';').where((s) => s.isNotEmpty)) {
    final click = p.split(',').map(double.parse).toList();
    final a = Offset(click[0], click[1]);
    g.handlePointerEvent(PointerDownEvent(pointer: 8, position: a, kind: PointerDeviceKind.mouse, buttons: kPrimaryMouseButton));
    await Future<void>.delayed(const Duration(milliseconds: 80));
    g.handlePointerEvent(PointerUpEvent(pointer: 8, position: a, kind: PointerDeviceKind.mouse));
    await Future<void>.delayed(Duration(seconds: int.tryParse(Platform.environment['VOD_CLICK_WAIT'] ?? '') ?? 2));
  }
}

/// Development only: size and first lines of a terminal, for selftest.txt.
String _describeTerminal(SshTerminal x) {
  final b = x.terminal.buffer;
  final lines = [for (var i = 0; i < b.lines.length; i++) b.lines[i].getText().trimRight()].where((l) => l.isNotEmpty).take(8);
  return '--- ${x.title}: ${b.lines.length} lines, view ${x.terminal.viewWidth}x${x.terminal.viewHeight}, '
      'alt ${x.terminal.isUsingAltBuffer}\n${lines.join('\n')}';
}

class VpnOverDnsApp extends StatelessWidget {
  const VpnOverDnsApp({super.key, required this.app});
  final AppState app;

  @override
  Widget build(BuildContext context) => RepaintBoundary(
        key: _shotKey,
        child: MaterialApp(
          title: 'VPN-over-DNS',
          debugShowCheckedModeBanner: false,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          localeListResolutionCallback: (locales, supported) => resolveUserLocale(locales),
          theme: appTheme(),
          navigatorKey: app.navigatorKey,
          home: Home(app: app),
        ),
      );
}
