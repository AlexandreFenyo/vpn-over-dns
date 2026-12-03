// tray_manager: the 0.5.x compatible API (stable across its native backends)
// ignore_for_file: deprecated_member_use

import 'dart:async';
import 'dart:io';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:tray_manager/legacy.dart';
import 'package:window_manager/legacy.dart';

import 'app_state.dart';
import 'l10n.dart';
import 'model.dart';
import 'rust/api/vod.dart' as vod;
import 'ui/theme.dart';

/// Menu bar (tray) icon and menu, window closing into the menu bar, launch at login and notifications.
class Desktop with TrayListener, WindowListener {
  Desktop(this.app);

  final AppState app;
  String _menuSignature = '';
  String _title = '';
  Timer? _timer;
  final _lastNotified = <String, DateTime>{};
  final _notifications = FlutterLocalNotificationsPlugin();
  bool _notificationsReady = false;
  int _notificationId = 0;

  Future<void> init({required bool startHidden}) async {
    await windowManager.ensureInitialized();
    windowManager.addListener(this);
    await windowManager.setPreventClose(true);
    await _initNotifications();
    app.notifier = notify;
    try {
      await trayManager.setIcon(
        Platform.isWindows ? 'assets/tray_icon.ico' : (Platform.isMacOS ? 'assets/tray_icon.png' : 'assets/tray_icon_color.png'),
        isTemplate: true,
      );
      await trayManager.setToolTip('VPN-over-DNS');
      trayManager.addListener(this);
      await _refreshMenu(force: true);
    } catch (e) {
      app.log(tr.logTray('$e'), LogKind.warn);
    }
    app.addListener(_onApp);
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _refreshTitle());
    await LaunchAtLogin.sync(app.settings.launchAtLogin);
    if (startHidden) await windowManager.hide();
  }

  void dispose() {
    _timer?.cancel();
    app.removeListener(_onApp);
  }

  void _onApp() => _refreshMenu();

  /// The rate next to the icon, like a speedometer (only when something flows).
  Future<void> _refreshTitle() async {
    final r = app.downRate + app.upRate;
    final t = r >= 4 ? ' ${fmtRate(app.downRate)} kbit/s' : '';
    if (t != _title) {
      _title = t;
      try {
        await trayManager.setTitle(t);
      } catch (_) {}
    }
  }

  String _status() => switch (app.session) {
        SessionState.open => app.anonymousSession ? tr.trayConnectedAnon : tr.trayConnectedSession('${app.sessionId}'),
        SessionState.connecting => tr.trayConnecting,
        SessionState.idle => tr.trayIdle,
      };

  /// The menu is rebuilt only when what it shows changes (not every second: that would close it while open).
  Future<void> _refreshMenu({bool force = false}) async {
    final tunnels = app.store.tunnels;
    String tunnelState(TunnelDef t) {
      final st = app.tunnelStatus[t.id];
      final n = app.forwardStats[t.label]?.active ?? 0;
      if (!t.autoStart) return tr.stoppedLower;
      if (st?.error != null) return tr.errorLower;
      if (st?.listening != true) return '…';
      return n == 0 ? tr.listeningLower : tr.connectionsCount(n);
    }

    final sig = [
      tr.localeName,
      _status(),
      for (final t in tunnels) '${t.id}${t.name}${t.autoStart}${tunnelState(t)}',
      for (final h in app.store.hosts) '${h.id}${h.title}${h.missing.isEmpty}',
      app.quotaUsed != null && app.quotaLimit != null ? '${(100 * app.quotaUsed! / app.quotaLimit!).floor()}' : '',
    ].join('|');
    if (!force && sig == _menuSignature) return;
    _menuSignature = sig;
    final menu = Menu(items: [
      MenuItem(key: 'status', label: _status(), disabled: true),
      if (app.quotaUsed != null && app.quotaLimit != null)
        MenuItem(key: 'quota', label: tr.trayQuota(fmtBytes(app.quotaUsed!), fmtBytes(app.quotaLimit!)), disabled: true),
      MenuItem.separator(),
      MenuItem(key: 'tunnels', label: tunnels.isEmpty ? tr.trayNoTunnel : tr.tabTunnels, disabled: true),
      for (final t in tunnels)
        MenuItem.checkbox(key: 'tunnel:${t.id}', label: tr.trayTunnelItem(t.name, t.localPort, tunnelState(t)), checked: t.autoStart),
      MenuItem.separator(),
      MenuItem.submenu(
        key: 'terminal',
        label: tr.openTerminal,
        disabled: app.store.hosts.isEmpty,
        submenu: Menu(items: [
          for (final h in app.store.hosts)
            MenuItem(key: 'host:${h.id}', label: h.missing.isEmpty ? h.title : tr.hostIncomplete(h.title), disabled: h.missing.isNotEmpty),
        ]),
      ),
      MenuItem.separator(),
      app.session == SessionState.idle
          ? MenuItem(key: 'connect', label: tr.connect, disabled: !app.hasCredentials || app.settings.direct)
          : MenuItem(key: 'disconnect', label: tr.disconnect),
      MenuItem(key: 'show', label: tr.trayOpenWindow),
      MenuItem.separator(),
      MenuItem(key: 'quit', label: tr.trayQuit),
    ]);
    try {
      await trayManager.setContextMenu(menu);
    } catch (_) {}
  }

  Future<void> show() async {
    await windowManager.show();
    await windowManager.focus();
  }

  Future<void> quit() async {
    app.removeListener(_onApp);
    app.saveScreens(); // the detached tabs show them at the next launch
    for (final t in List.of(app.terminals)) {
      t.close();
    }
    try {
      await vod.stop(); // BYE to the server, local ports closed
    } catch (_) {}
    try {
      await trayManager.destroy();
    } catch (_) {}
    exit(0);
  }

  // ------------------------------------------------------------------ tray events

  @override
  void onTrayIconMouseDown() => trayManager.popUpContextMenu();

  @override
  void onTrayIconRightMouseDown() => trayManager.popUpContextMenu();

  @override
  void onTrayMenuItemClick(MenuItem menuItem) {
    final key = menuItem.key ?? '';
    if (key.startsWith('tunnel:')) {
      final t = app.store.tunnels.where((x) => 'tunnel:${x.id}' == key).firstOrNull;
      if (t != null) app.toggleTunnel(t, !t.autoStart);
    } else if (key.startsWith('host:')) {
      final h = app.hostById(key.substring(5));
      if (h != null) {
        show();
        app.openTerminal(h);
      }
    } else {
      switch (key) {
        case 'connect':
          app.connectNow();
        case 'disconnect':
          app.disconnect();
        case 'show':
          show();
        case 'quit':
          quit();
      }
    }
  }

  // ------------------------------------------------------------------ window events

  @override
  void onWindowClose() async {
    if (app.settings.stayInMenuBar) {
      await windowManager.hide();
    } else {
      await quit();
    }
  }

  // ------------------------------------------------------------------ notifications

  Future<void> _initNotifications() async {
    try {
      const darwin = DarwinInitializationSettings(requestAlertPermission: false, requestSoundPermission: false, requestBadgePermission: false);
      final ok = await _notifications.initialize(
        settings: InitializationSettings(
          macOS: darwin,
          linux: LinuxInitializationSettings(defaultActionName: tr.trayOpenWindow),
          windows: const WindowsInitializationSettings(
              appName: 'VPN-over-DNS', appUserModelId: 'com.vpnoverdns.app', guid: '6c1f2a8e-3b9d-4f7a-9e2c-5d8b0a4f1e37'),
        ),
        onDidReceiveNotificationResponse: (_) => show(),
      );
      _notificationsReady = ok ?? false;
    } catch (_) {}
  }

  /// Asks the system for the permission once, when the first notification is needed (macOS).
  Future<void> _askPermission() async {
    if (!Platform.isMacOS) return;
    try {
      await _notifications.resolvePlatformSpecificImplementation<MacOSFlutterLocalNotificationsPlugin>()?.requestPermissions(alert: true, sound: true);
    } catch (_) {}
  }

  bool _asked = false;

  /// Notifies, at most once a minute for the same subject.
  void notify(String subject, String title, String body) {
    if (!app.settings.notifications) return;
    final last = _lastNotified[subject];
    if (last != null && DateTime.now().difference(last) < const Duration(minutes: 1)) return;
    _lastNotified[subject] = DateTime.now();
    if (!_notificationsReady) return;
    () async {
      if (!_asked) {
        _asked = true;
        await _askPermission();
      }
      try {
        await _notifications.show(
          id: ++_notificationId,
          title: title,
          body: body,
          notificationDetails: const NotificationDetails(macOS: DarwinNotificationDetails(presentSound: false)),
        );
      } catch (_) {}
    }();
  }
}

/// Launch at login: a LaunchAgent on macOS, an autostart entry on Linux, the Run key on Windows. The application
/// then starts hidden (menu bar only) with its permanent tunnels listening.
class LaunchAtLogin {
  static const _id = 'com.vpnoverdns.app';

  static String get _home => Platform.environment['HOME'] ?? Platform.environment['USERPROFILE'] ?? '';

  static Future<void> sync(bool enabled) async {
    try {
      if (Platform.isMacOS) {
        final f = File('$_home/Library/LaunchAgents/$_id.plist');
        if (!enabled) {
          if (await f.exists()) await f.delete();
          return;
        }
        // .../VPN-over-DNS.app/Contents/MacOS/<binary> -> the bundle
        final bundle = File(Platform.resolvedExecutable).parent.parent.parent.path;
        await f.parent.create(recursive: true);
        await f.writeAsString('''<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>Label</key><string>$_id</string>
  <key>ProgramArguments</key>
  <array><string>/usr/bin/open</string><string>-a</string><string>${_xml(bundle)}</string><string>--env</string><string>VOD_HIDDEN=1</string></array>
  <key>RunAtLoad</key><true/>
</dict>
</plist>
''');
      } else if (Platform.isLinux) {
        final f = File('$_home/.config/autostart/vpnoverdns.desktop');
        if (!enabled) {
          if (await f.exists()) await f.delete();
          return;
        }
        await f.parent.create(recursive: true);
        await f.writeAsString('[Desktop Entry]\nType=Application\nName=VPN-over-DNS\n'
            'Exec=env VOD_HIDDEN=1 "${Platform.resolvedExecutable}"\nX-GNOME-Autostart-enabled=true\n');
      } else if (Platform.isWindows) {
        const key = r'HKCU\Software\Microsoft\Windows\CurrentVersion\Run';
        await Process.run('reg', enabled
            ? ['add', key, '/v', 'VPN-over-DNS', '/t', 'REG_SZ', '/d', '"${Platform.resolvedExecutable}" --hidden', '/f']
            : ['delete', key, '/v', 'VPN-over-DNS', '/f']);
      }
    } catch (_) {}
  }

  static String _xml(String s) => s.replaceAll('&', '&amp;').replaceAll('<', '&lt;').replaceAll('>', '&gt;');
}
