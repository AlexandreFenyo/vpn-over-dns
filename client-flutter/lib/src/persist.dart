/// Persistent SSH sessions: the command run on the server instead of a plain shell. It attaches to the named
/// tmux / screen / zellij session, or creates it (running the startup command once, at creation), so that a lost
/// connection leaves the session running and the next connection finds it again.
///
/// The command is given to the user's login shell (sh, bash, zsh, tcsh, fish...): it is a single-quoted `sh -c`
/// script with no single quote and no '!' inside (tcsh expands '!' even between single quotes); the startup command
/// travels as octal escapes decoded by printf.
library;

import 'dart:convert';

const persistTools = ['auto', 'tmux', 'screen', 'zellij'];

String sanitizeSessionName(String name) {
  final s = name.trim().replaceAll(RegExp(r'[^A-Za-z0-9_-]'), '-');
  return s.isEmpty ? 'vpnoverdns' : s;
}

String _octal(String s) => [for (final b in utf8.encode(s)) '\\${b.toRadixString(8).padLeft(3, '0')}'].join();

/// Command for [tool] ('auto' picks tmux, screen or zellij, the first one installed), session [name], [startup]
/// command run when the session is created ('' for none).
String persistCommand(String tool, String name, String startup) {
  final n = sanitizeSessionName(name);
  final c = startup.trim().isEmpty ? '' : _octal(startup.trim());
  // tmux announces its panes with default-terminal (tmux-256color since tmux 3.x), which old servers do not know
  // (FreeBSD 10's termcap: "cannot access your termcap/terminfo database"): then screen-256color, or screen.
  // k NAME: is the terminal type known? (the termcap file where there is one, as BSD programs read it, else terminfo)
  const known = 'k() { if [ -f /usr/share/misc/termcap ] || [ -f /etc/termcap ]; '
      'then grep -qs -e "^\$1[|:]" -e "[|]\$1[|:]" /usr/share/misc/termcap /etc/termcap; '
      'else infocmp "\$1" >/dev/null 2>&1; fi; }; ';
  final tmux = 'if tmux has-session -t $n 2>/dev/null; then exec tmux attach -t $n; fi; '
      '${known}O=; T=\$(tmux start-server \\; show-options -sv default-terminal 2>/dev/null); '
      '[ -n "\$T" ] || T=\$(tmux start-server \\; show-options -gv default-terminal 2>/dev/null); '
      '[ -n "\$T" ] && { k "\$T" || { X=screen; k screen-256color && X=screen-256color; '
      'O="start-server ; set-option -sq default-terminal \$X ; set-option -gq default-terminal \$X ;"; }; }; '
      // the pane runs the login shell, then closes itself: some tmux builds never see a pane's program end
      // (tmux 3.7 on FreeBSD 10: "exit" left the pane and the session open); windows created later do the same
      'S="\\"\\\${SHELL:-/bin/sh}\\" -l; tmux kill-pane -t \\"\\\$TMUX_PANE\\" 2>/dev/null"; '
      'tmux \$O new-session -d -s $n "\$S" \\; set-option -t $n default-command "\$S" || exit 1; '
      '${c.isEmpty ? '' : 'tmux send-keys -t $n "\$(printf "$c")" Enter; '}'
      'exec tmux attach -t $n';
  final screen = 'if screen -ls $n 2>/dev/null | grep -q "[.]$n[[:space:]]"; then exec screen -xRR $n; fi; '
      '${c.isEmpty ? '' : 'screen -dmS $n && sleep 1 && screen -S $n -X stuff "\$(printf "$c\\015")"; '}'
      'exec screen -xRR $n';
  const zellij = 'exec zellij attach -c ';
  final script = switch (tool) {
    'tmux' => 'command -v tmux >/dev/null 2>&1 || { echo "vpnoverdns: tmux absent du serveur" >&2; exit 127; }; $tmux',
    'screen' => 'command -v screen >/dev/null 2>&1 || { echo "vpnoverdns: screen absent du serveur" >&2; exit 127; }; $screen',
    'zellij' => 'command -v zellij >/dev/null 2>&1 || { echo "vpnoverdns: zellij absent du serveur" >&2; exit 127; }; $zellij$n',
    _ => 'if command -v tmux >/dev/null 2>&1; then $tmux; '
        'elif command -v screen >/dev/null 2>&1; then $screen; '
        'elif command -v zellij >/dev/null 2>&1; then $zellij$n; '
        'else echo "vpnoverdns: ni tmux, ni screen, ni zellij sur ce serveur : session non persistante" >&2; '
        '${c.isEmpty ? '' : 'echo "vpnoverdns: commande au démarrage non lancée" >&2; '}'
        'exec "\${SHELL:-/bin/sh}" -l; fi',
  };
  return "sh -c '$script'";
}

/// Command that prints the names of the persistent sessions on the server (tmux, screen and zellij), one per line.
const listPersistentCommand = 'sh -c \'tmux ls -F "#{session_name}" 2>/dev/null; '
    'screen -ls 2>/dev/null | sed -n "s/^[[:space:]]*[0-9][0-9]*[.]\\([^[:space:]]*\\).*/\\1/p"; '
    'zellij ls -s 2>/dev/null; true\'';

/// Command that ends the persistent session [name] (whatever the tool), so that the next terminal starts afresh.
String killPersistentCommand(String name) {
  final n = sanitizeSessionName(name);
  return "sh -c 'tmux kill-session -t $n 2>/dev/null; screen -S $n -X quit >/dev/null 2>&1; "
      "zellij kill-session $n >/dev/null 2>&1; zellij delete-session $n >/dev/null 2>&1; true'";
}
