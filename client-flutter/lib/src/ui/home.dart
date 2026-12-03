import 'package:flutter/material.dart';

import '../app_state.dart';
import '../l10n.dart';
import 'hosts_page.dart';
import 'left_panel.dart';
import 'log_page.dart';
import 'onboarding.dart';
import 'settings_page.dart';
import 'terminal_page.dart';
import 'theme.dart';
import 'tunnels_page.dart';

class Home extends StatelessWidget {
  const Home({super.key, required this.app});
  final AppState app;

  static List<(String, String)> get tabs =>
      [('terminal', tr.tabTerminal), ('hosts', tr.tabHosts), ('tunnels', tr.tabTunnels), ('settings', tr.tabSettings), ('log', tr.tabLog)];

  @override
  Widget build(BuildContext context) {
    Localizations.localeOf(context); // rebuilt when the language changes (the texts come from [tr])
    return Scaffold(
        body: ListenableBuilder(
          listenable: app,
          builder: (context, _) {
            if (!app.settings.onboarded) return Onboarding(app: app);
            return Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              LeftPanel(app: app),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  Container(
                    padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
                    decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: C.border))),
                    child: Row(children: [
                      for (final (id, label) in tabs) _tab(id, label),
                      const Spacer(),
                      if (app.quotaLimit != null && app.quotaUsed != null && app.quotaUsed! >= app.quotaLimit!)
                        Text(tr.quotaReached, style: const TextStyle(fontSize: 12, color: C.redText)),
                    ]),
                  ),
                  Expanded(child: _page()),
                ]),
              ),
            ]);
          },
        ),
      );
  }

  Widget _tab(String id, String label) {
    final on = app.tab == id;
    return InkWell(
      onTap: () => app.selectTab(id),
      child: Container(
        height: 40,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        alignment: Alignment.center,
        decoration: BoxDecoration(border: Border(bottom: BorderSide(color: on ? C.accent : Colors.transparent, width: 2))),
        child: Text(label, style: TextStyle(fontSize: 14, color: on ? C.bright : C.muted, fontWeight: on ? FontWeight.w600 : FontWeight.w500)),
      ),
    );
  }

  Widget _page() => switch (app.tab) {
        'tunnels' => TunnelsPage(app: app),
        'hosts' => HostsPage(app: app),
        'settings' => SettingsPage(app: app),
        'log' => LogPage(app: app),
        _ => TerminalPage(app: app),
      };
}
