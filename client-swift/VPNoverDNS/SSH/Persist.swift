import Foundation

// Persistent SSH sessions: the command run on the server instead of a plain shell. It attaches to the named
// tmux / screen / zellij session, or creates it (running the startup command once, at creation), so that a lost
// connection leaves the session running and the next connection finds it again.
//
// The command is given to the user's login shell (sh, bash, zsh, tcsh, fish...): it is a single-quoted `sh -c`
// script with no single quote and no '!' inside (tcsh expands '!' even between single quotes); the startup command
// travels as octal escapes decoded by printf. Same scripts as the Flutter application (persist.dart).

let persistTools = ["auto", "tmux", "screen", "zellij"]

func sanitizeSessionName(_ name: String) -> String {
    let s = String(name.trimmed.map { c -> Character in
        (c.isASCII && (c.isLetter || c.isNumber)) || c == "_" || c == "-" ? c : "-"
    })
    return s.isEmpty ? "vpnoverdns" : s
}

private func octal(_ s: String) -> String {
    s.utf8.map { b -> String in
        let o = String(b, radix: 8)
        return "\\" + String(repeating: "0", count: max(0, 3 - o.count)) + o
    }.joined()
}

/// Command for `tool` ("auto" picks tmux, screen or zellij, the first one installed), session `name`, `startup`
/// command run when the session is created ("" for none).
func persistCommand(_ tool: String, _ name: String, _ startup: String) -> String {
    let n = sanitizeSessionName(name)
    let c = startup.trimmed.isEmpty ? "" : octal(startup.trimmed)
    // tmux announces its panes with default-terminal (tmux-256color since tmux 3.x), which old servers do not know
    // (FreeBSD 10's termcap): then screen-256color, or screen. k NAME: is the terminal type known?
    let known = #"k() { if [ -f /usr/share/misc/termcap ] || [ -f /etc/termcap ]; "#
        + #"then grep -qs -e "^$1[|:]" -e "[|]$1[|:]" /usr/share/misc/termcap /etc/termcap; "#
        + #"else infocmp "$1" >/dev/null 2>&1; fi; }; "#
    var tmux = "if tmux has-session -t \(n) 2>/dev/null; then exec tmux attach -t \(n); fi; "
    tmux += known + #"O=; T=$(tmux start-server \; show-options -sv default-terminal 2>/dev/null); "#
    tmux += #"[ -n "$T" ] || T=$(tmux start-server \; show-options -gv default-terminal 2>/dev/null); "#
    tmux += #"[ -n "$T" ] && { k "$T" || { X=screen; k screen-256color && X=screen-256color; "#
    tmux += #"O="start-server ; set-option -sq default-terminal $X ; set-option -gq default-terminal $X ;"; }; }; "#
    // the pane runs the login shell, then closes itself: some tmux builds never see a pane's program end
    tmux += #"S="\"\${SHELL:-/bin/sh}\" -l; tmux kill-pane -t \"\$TMUX_PANE\" 2>/dev/null"; "#
    tmux += "tmux $O new-session -d -s \(n) \"$S\" \\; set-option -t \(n) default-command \"$S\" || exit 1; "
    if !c.isEmpty { tmux += "tmux send-keys -t \(n) \"$(printf \"\(c)\")\" Enter; " }
    tmux += "exec tmux attach -t \(n)"
    var screen = "if screen -ls \(n) 2>/dev/null | grep -q \"[.]\(n)[[:space:]]\"; then exec screen -xRR \(n); fi; "
    if !c.isEmpty { screen += "screen -dmS \(n) && sleep 1 && screen -S \(n) -X stuff \"$(printf \"\(c)\\015\")\"; " }
    screen += "exec screen -xRR \(n)"
    let zellij = "exec zellij attach -c "
    let script: String
    switch tool {
    case "tmux":
        script = #"command -v tmux >/dev/null 2>&1 || { echo "vpnoverdns: tmux absent du serveur" >&2; exit 127; }; "# + tmux
    case "screen":
        script = #"command -v screen >/dev/null 2>&1 || { echo "vpnoverdns: screen absent du serveur" >&2; exit 127; }; "# + screen
    case "zellij":
        script = #"command -v zellij >/dev/null 2>&1 || { echo "vpnoverdns: zellij absent du serveur" >&2; exit 127; }; "# + zellij + n
    default:
        script = "if command -v tmux >/dev/null 2>&1; then \(tmux); "
            + "elif command -v screen >/dev/null 2>&1; then \(screen); "
            + "elif command -v zellij >/dev/null 2>&1; then \(zellij)\(n); "
            + #"else echo "vpnoverdns: ni tmux, ni screen, ni zellij sur ce serveur : session non persistante" >&2; "#
            + (c.isEmpty ? "" : #"echo "vpnoverdns: commande au démarrage non lancée" >&2; "#)
            + #"exec "${SHELL:-/bin/sh}" -l; fi"#
    }
    return "sh -c '\(script)'"
}

/// Command that prints the names of the persistent sessions on the server (tmux, screen and zellij), one per line.
let listPersistentCommand = ##"sh -c 'tmux ls -F "#{session_name}" 2>/dev/null; "##
    + #"screen -ls 2>/dev/null | sed -n "s/^[[:space:]]*[0-9][0-9]*[.]\([^[:space:]]*\).*/\1/p"; "#
    + #"zellij ls -s 2>/dev/null; true'"#

/// Command that ends the persistent session `name` (whatever the tool).
func killPersistentCommand(_ name: String) -> String {
    let n = sanitizeSessionName(name)
    return "sh -c 'tmux kill-session -t \(n) 2>/dev/null; screen -S \(n) -X quit >/dev/null 2>&1; "
        + "zellij kill-session \(n) >/dev/null 2>&1; zellij delete-session \(n) >/dev/null 2>&1; true'"
}
