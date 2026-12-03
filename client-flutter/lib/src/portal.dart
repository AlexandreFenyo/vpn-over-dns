import 'dart:io';

/// The web portal: sign-in with Google, account creation, API tokens and their activity.
const portalUrl = 'https://www.vpnoverdns.com/account/';

/// Opens the portal in the default browser.
Future<void> openPortal() async {
  try {
    if (Platform.isMacOS) {
      await Process.start('open', [portalUrl]);
    } else if (Platform.isWindows) {
      // a GUI program: no console window, unlike "cmd /c start"
      await Process.start('rundll32', ['url.dll,FileProtocolHandler', portalUrl]);
    } else {
      await Process.start('xdg-open', [portalUrl]);
    }
  } catch (_) {
    // no browser: the URL is also written in the window
  }
}
