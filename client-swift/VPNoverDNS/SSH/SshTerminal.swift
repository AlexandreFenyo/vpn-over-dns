import Foundation
import Observation
import SwiftTerm
import SwiftUI

/// detached: a persistent session left running on the server (the tab stays, "Reprendre" attaches to it again).
enum TermState { case connecting, open, closed, failed, detached }

/// Output of the shell (background thread) to the terminal, on the main thread, in order.
private final class ShellBridge: ShellSink, @unchecked Sendable {
    weak var term: SshTerminal?
    let generation: Int
    init(_ t: SshTerminal, generation: Int) { term = t; self.generation = generation }
    func onData(data: Data) {
        DispatchQueue.main.async { [weak self] in
            MainActor.assumeIsolated {
                guard let self, let t = self.term, t.generation == self.generation else { return }
                t.output(data)
            }
        }
    }
    func onExit(exitStatus: UInt32?, exitSignal: String?) {
        DispatchQueue.main.async { [weak self] in
            MainActor.assumeIsolated {
                guard let self, let t = self.term, t.generation == self.generation else { return }
                t.shellEnded(status: exitStatus, signal: exitSignal)
            }
        }
    }
}

/// Questions of the SSH connection (host key, password), asked in the application's dialogs.
private final class TermQuestions: SshDelegate, @unchecked Sendable {
    weak var term: SshTerminal?
    let host: HostDef
    init(_ t: SshTerminal, host: HostDef) { term = t; self.host = host }

    func verifyHostKey(algorithm: String, fingerprint: String) async -> Bool {
        guard let t = term else { return false }
        return await t.verifyHostKey(host, "\(algorithm) \(fingerprint)")
    }

    func askSecret(prompt: String) async -> String? {
        guard let t = term else { return nil }
        return await t.askSecret(prompt)
    }
}

/// One SSH session in a terminal tab, through the DNS tunnel (a temporary local port of the core), straight to the
/// host (direct mode) or through a jump host, with the host's own port forwardings (-L / -R).
@Observable
@MainActor
final class SshTerminal: Identifiable {
    let id = UUID()
    let app: AppState
    var host: HostDef
    /// Persistent sessions: each terminal to a host has its own session on the server, `name-number`.
    let sessionNumber: Int
    var state: TermState = .connecting
    var detail = ""
    /// When the current SSH connection went through the tunnel (anonymous limit counted from there).
    var connectedAt: Date?
    /// The first hop of the last connection went straight to the host (direct mode).
    var direct = false

    @ObservationIgnored let view: TerminalView
    @ObservationIgnored private var clients: [SshClient] = []
    @ObservationIgnored private var ports: [Int] = []
    @ObservationIgnored private var shell: SshShell?
    @ObservationIgnored private(set) var generation = 0
    @ObservationIgnored private var closed = false
    @ObservationIgnored private var retries = 0
    @ObservationIgnored private var retryTask: Task<Void, Never>?
    @ObservationIgnored private var lastByteNewline = true
    @ObservationIgnored private var savedScreen: String?
    @ObservationIgnored private var dirty = false
    /// Screen of tmux / screen just before it left the alternate screen (on a detach): what to keep.
    @ObservationIgnored private var lastAlt: String?
    /// Why a password is asked, when it is not for opening the terminal.
    @ObservationIgnored private var why: String?
    @ObservationIgnored private var cols = 80
    @ObservationIgnored private var rows = 24
    /// iOS: font scale of this terminal, changed by pinching (1: the host's font size). The width in characters
    /// follows it; the keyboard only changes the height.
    var zoom: Double = 1
    @ObservationIgnored private var appliedFontSize = 0.0
    @ObservationIgnored private var resizeTask: Task<Void, Never>?
    #if os(iOS)
    @ObservationIgnored private var pinch: PinchZoom?
    #endif

    private static let retryDelays = [2, 5, 10, 20, 30, 30, 60, 60]

    init(app: AppState, host: HostDef, sessionNumber: Int = 1, detached: Bool = false) {
        self.app = app
        self.host = host
        self.sessionNumber = sessionNumber
        view = TerminalView(frame: CGRect(x: 0, y: 0, width: 640, height: 400))
        view.terminalDelegate = self
        applyAppearance()
        #if os(iOS)
        pinch = PinchZoom(self)
        #endif
        if detached {
            state = .detached
            // the screen it had when the application last saw it, written once the view has its real size
            if let s = try? String(contentsOf: screenFile, encoding: .utf8), !s.isEmpty {
                savedScreen = s
            } else {
                say(L("Session « \(sessionLabel) » détachée : elle continue sur \(host.title) et pourra être reprise (bouton Reprendre)."), warn: true)
            }
        }
    }

    var persistent: Bool { host.persist != "off" }
    var persistLabel: String { host.persist == "auto" ? L("tmux, screen ou zellij") : host.persist }
    var title: String { persistent ? "\(host.userAtHost) #\(sessionNumber)" : host.userAtHost }
    var sessionLabel: String { "\(sanitizeSessionName(host.sessionName))-\(sessionNumber)" }
    /// An SSH connection of this terminal is open.
    var connected: Bool { !clients.isEmpty }
    var anonymousSecondsLeft: Int? { state == .open ? app.anonymousLeft(connectedAt) : nil }

    func applyAppearance() {
        let light = host.theme == "light"
        #if os(macOS)
        if appliedFontSize != host.fontSize {
            appliedFontSize = host.fontSize
            view.font = NSFont.monospacedSystemFont(ofSize: host.fontSize, weight: .regular)
        }
        view.nativeBackgroundColor = light ? NSColor(white: 0.98, alpha: 1) : NSColor(red: 0.027, green: 0.035, blue: 0.051, alpha: 1)
        view.nativeForegroundColor = light ? NSColor(red: 0.12, green: 0.14, blue: 0.19, alpha: 1) : NSColor(red: 0.90, green: 0.92, blue: 0.95, alpha: 1)
        view.optionAsMetaKey = false // Option + key types the layout's character ({ [ | ~ on AZERTY), as in Terminal
        #else
        let size = Self.zoomedSize(host.fontSize, zoom)
        if appliedFontSize != size {
            appliedFontSize = size
            view.font = UIFont.monospacedSystemFont(ofSize: size, weight: .regular)
        }
        view.nativeBackgroundColor = light ? UIColor(white: 0.98, alpha: 1) : UIColor(red: 0.027, green: 0.035, blue: 0.051, alpha: 1)
        view.nativeForegroundColor = light ? UIColor(red: 0.12, green: 0.14, blue: 0.19, alpha: 1) : UIColor(red: 0.90, green: 0.92, blue: 0.95, alpha: 1)
        #endif
    }

    /// Font size for a zoom: 6 to 40 points, by half points (fewer relayouts while pinching).
    static func zoomedSize(_ base: Double, _ zoom: Double) -> Double {
        (min(40, max(6, base * zoom)) * 2).rounded() / 2
    }

    func setZoom(_ z: Double) {
        let size = Self.zoomedSize(host.fontSize, z)
        let nz = abs(size - host.fontSize) < 0.01 ? 1 : size / host.fontSize
        guard nz != zoom else { return }
        zoom = nz
        applyAppearance()
    }

    var zoomPercent: Int { Int((zoom * 100).rounded()) }

    // MARK: - writing to the terminal

    func say(_ text: String, error: Bool = false, warn: Bool = false) {
        var s = lastByteNewline ? "" : "\r\n"
        s += "\u{1b}[\(error ? "31" : warn ? "33" : "90")m· \(text)\u{1b}[0m\r\n"
        feed(Data(s.utf8))
    }

    private func feed(_ d: Data) {
        guard !d.isEmpty else { return }
        view.feed(byteArray: ArraySlice([UInt8](d)))
        lastByteNewline = d.last == 0x0A
    }

    private static let altLeave = Data("\u{1b}[?1049l".utf8)
    private static let altEnter = Data("\u{1b}[?1049h".utf8)

    fileprivate func output(_ d: Data) {
        if persistent {
            if d.range(of: Self.altLeave) != nil, view.terminalInputStateSnapshot()?.isAlternateBuffer == true { lastAlt = snapshot() }
            if d.range(of: Self.altEnter) != nil { lastAlt = nil }
        }
        feed(d)
        dirty = true
    }

    private func set(_ s: TermState, _ d: String = "") {
        withAnimation(.smooth) {
            state = s
            detail = d
        }
    }

    // MARK: - connection

    func open() async {
        let started = Date()
        do {
            if !app.settings.direct { say(L("Connexion à \(host.host):\(host.port) par le tunnel DNS…")) }
            let client = try await connect(host, depth: 0)
            say(L("Session SSH établie en \(dec(Date().timeIntervalSince(started), 1)) s"))
            generation += 1
            let sink = ShellBridge(self, generation: generation)
            let sh: SshShell
            if persistent {
                say(L("Session persistante « \(sessionLabel) » (\(persistLabel)) : si la connexion est perdue, elle continue sur le serveur et sera reprise à la reconnexion."))
                sh = try await client.openShell(cols: UInt32(cols), rows: UInt32(rows),
                                                command: persistCommand(host.persist, sessionLabel, host.startupCommand), sink: sink)
            } else {
                sh = try await client.openShell(cols: UInt32(cols), rows: UInt32(rows), command: nil, sink: sink)
            }
            shell = sh
            retries = 0
            set(.open)
            if persistent {
                app.saveSessions()
                Task { await discover(client) }
            }
            if !persistent && !host.startupCommand.trimmed.isEmpty { sh.write(data: Data((host.startupCommand.trimmed + "\n").utf8)) }
            for f in host.forwards { await startForward(client, f) }
        } catch {
            // the local connection drops before the core reports why the session failed: wait for its event
            if !app.tokenRefused { try? await Task.sleep(for: .milliseconds(500)) }
            if app.tokenRefused {
                say(L("Ce jeton n’est plus valable : il a été supprimé, ou votre compte a été supprimé. Créez un nouveau jeton sur le portail, puis enregistrez-le dans Réglages › Compte VPN-over-DNS, ou passez en mode anonyme."), error: true)
                set(.failed, L("Jeton refusé"))
                cleanup()
                return
            }
            if retries > 0 && !closed && !app.disconnectedByUser {
                cleanup()
                scheduleRetry(L("Échec : \(String(describing: error))"))
                return
            }
            say(L("Échec : \(String(describing: error))"), error: true)
            app.log("\(L("Terminal")) \(host.userAtHost) : \(error)", .error)
            set(.failed, "\(error)")
            cleanup()
        }
    }

    /// The shell ended: lost connection (no exit status), detach (session still on the server) or end.
    fileprivate func shellEnded(status: UInt32?, signal: String?) {
        guard !closed, state != .detached else { return }
        let client = clients.last
        if persistent && status == nil && signal == nil {
            if app.anonymousReached(connectedAt) {
                toDetached(L("\(app.anonymousLimitText). La session « \(sessionLabel) » continue sur le serveur : Reprendre la rouvre (pour \(app.anonymousConnectionSeconds) s), votre jeton supprime la limite."))
            } else if app.disconnectedByUser {
                toDetached(L("Déconnecté. La session « \(sessionLabel) » continue sur le serveur et pourra être reprise (bouton Reprendre)."))
            } else {
                cleanup()
                scheduleRetry(L("Connexion perdue"))
            }
            return
        }
        Task {
            if persistent, let client, await stillOnServer(client) {
                toDetached(L("Session « \(sessionLabel) » détachée : elle continue sur le serveur et pourra être reprise (bouton Reprendre)."))
                return
            }
            say(L("Session terminée."))
            if app.anonymousReached(connectedAt) {
                say(L("\(app.anonymousLimitText). Pour des connexions sans limite, renseignez votre jeton dans Réglages › Compte VPN-over-DNS et décochez « Mode anonyme »."), warn: true)
            }
            set(.closed)
            cleanup()
            if persistent {
                app.saveSessions()
                deleteScreen()
            }
        }
    }

    /// SSH client to h, through the DNS tunnel, straight (direct mode), or through its jump host (ProxyJump).
    private func connect(_ h: HostDef, depth: Int) async throws -> SshClient {
        if depth > 3 { throw VodError.Failed(message: L("trop de rebonds (ProxyJump)")) }
        let transport: SshTransport
        if let jump = app.hostById(h.jumpHostId) {
            say(L("Rebond par \(jump.userAtHost)…"))
            let jc = try await connect(jump, depth: depth + 1)
            transport = .jump(via: jc, host: h.host, port: UInt16(clamping: h.port))
        } else if app.settings.direct {
            say(L("Connexion directe à \(h.host):\(h.port) (sans le tunnel DNS)…"))
            connectedAt = nil
            direct = true
            transport = .direct(host: h.host, port: UInt16(clamping: h.port))
        } else {
            let p = try await app.ephemeralForward(host: h.host, port: h.port)
            ports.append(p)
            direct = false
            connectedAt = Date()
            transport = .local(port: UInt16(clamping: p))
        }
        let auth = SshAuth(user: h.user.isEmpty ? NSUserName() : h.user, keys: await identities(h),
                           password: h.auth == "password" ? Secrets.read(Secrets.hostPassword(h.id)) : nil)
        let c = try await sshConnect(transport: transport, auth: auth, label: h.userAtHost, keepaliveSeconds: UInt32(max(0, h.keepAlive)),
                                     delegate: TermQuestions(self, host: h))
        clients.append(c)
        return c
    }

    /// The keys to try: none for password authentication, the key of the host or of the settings, or the standard ones.
    private func identities(_ h: HostDef) async -> [SshKey] {
        if h.auth == "password" { return [] }
        let s = app.settings
        let inherit = h.auth == "inherit"
        let auth = inherit ? s.defaultAuth : h.auth
        let passKey = inherit ? Secrets.defaultKeyPassphrase : Secrets.keyPassphrase(h.id)
        let paths = auth == "key" ? [inherit ? s.defaultKeyPath : h.keyPath] : ["~/.ssh/id_ed25519", "~/.ssh/id_ecdsa", "~/.ssh/id_rsa"]
        var out: [SshKey] = []
        for p in paths {
            guard let pem = try? String(contentsOfFile: Paths.expand(p), encoding: .utf8) else {
                if auth == "key" { say(L("Clé introuvable : \(Paths.shown(p))"), error: true) }
                continue
            }
            var passphrase: String?
            if keyInfo(pem: pem).encrypted {
                passphrase = Secrets.read(passKey)
                if passphrase == nil { passphrase = await askSecret(L("Passphrase de la clé \(Paths.shown(p))")) }
                if passphrase == nil { continue }
            }
            out.append(SshKey(label: (p as NSString).lastPathComponent, pem: pem, passphrase: passphrase))
        }
        return out
    }

    fileprivate func verifyHostKey(_ h: HostDef, _ fp: String) async -> Bool {
        let saved = app.hostById(h.id) ?? h
        if saved.fingerprint == fp { return true }
        #if DEBUG
        if DebugHooks.acceptHostKeys { return true }
        #endif
        let answer = await app.ask(.hostKey(host: h.host, fingerprint: fp, previous: saved.fingerprint))
        guard answer != nil else { return false }
        var nh = saved
        nh.fingerprint = fp
        let f = DateFormatter()
        f.dateFormat = "dd/MM/yyyy"
        nh.fingerprintDate = f.string(from: Date())
        if app.hostById(h.id) != nil { app.saveHost(nh) }
        if h.id == host.id { host = nh }
        return true
    }

    fileprivate func askSecret(_ prompt: String) async -> String? {
        // the Rust core asks "Mot de passe de user@host" in French: shown in the language in use
        let title = prompt.hasPrefix("Mot de passe de ") ? L("Mot de passe de \(prompt.dropFirst(16))") : prompt
        return await app.ask(.secret(title: title, why: why))
    }

    private func startForward(_ client: SshClient, _ f: SshForward) async {
        do {
            if f.type == "L" {
                try await client.forwardLocal(listenPort: UInt16(clamping: f.listenPort), targetHost: f.targetHost, targetPort: UInt16(clamping: f.targetPort))
                say(L("Redirection locale 127.0.0.1:\(f.listenPort) → \(f.targetHost):\(f.targetPort)"))
            } else {
                let ok = try await client.forwardRemote(listenPort: UInt16(clamping: f.listenPort), targetHost: f.targetHost, targetPort: UInt16(clamping: f.targetPort))
                if ok {
                    say(L("Redirection distante port \(f.listenPort) du serveur → \(f.targetHost):\(f.targetPort)"))
                } else {
                    say(L("Redirection distante du port \(f.listenPort) refusée par le serveur"), error: true)
                }
            }
        } catch {
            say(L("Redirection \(f.type) \(f.listenPort) impossible : \(String(describing: error))"), error: true)
        }
    }

    private func cleanup() {
        generation += 1 // late output of the old shell is ignored
        shell?.close()
        shell = nil
        for c in clients.reversed() { c.close() }
        clients.removeAll()
        for p in ports { app.releaseForward(p) }
        ports.removeAll()
    }

    /// After a lost connection, reconnects (and so reattaches to the persistent session) with growing delays.
    private func scheduleRetry(_ why: String) {
        if retries >= Self.retryDelays.count {
            toDetached(L("\(why) : abandon après \(Self.retryDelays.count) tentatives. La session « \(sessionLabel) » continue sur le serveur et pourra être reprise (bouton Reprendre)."))
            return
        }
        let d = Self.retryDelays[retries]
        retries += 1
        say(L("\(why) : reconnexion dans \(Int(d)) s (tentative \(retries)/\(Self.retryDelays.count)), la session continue sur le serveur et sera reprise…"),
            warn: true)
        set(.connecting)
        retryTask = Task { [weak self] in
            try? await Task.sleep(for: .seconds(d))
            guard let self, !Task.isCancelled, !self.closed else { return }
            await self.open()
        }
    }

    /// Ends the persistent session on the server, then closes the terminal (the tab is closed even if it fails).
    func endPersistentSession() async {
        retryTask?.cancel()
        let reconnect = !connected
        say(reconnect ? L("Fin de la session « \(sessionLabel) » sur le serveur (nouvelle connexion)…") : L("Fin de la session « \(sessionLabel) » sur le serveur…"))
        why = reconnect ? L("Pour terminer la session « \(sessionLabel) » sur le serveur, une connexion est rouverte.") : nil
        do {
            let c: SshClient
            if let last = clients.last { c = last } else { c = try await connect(host, depth: 0) }
            _ = try await c.run(command: killPersistentCommand(sessionLabel), timeoutSeconds: 20)
        } catch {
            app.log(L("La session « \(sessionLabel) » sur \(host.title) n’a pas pu être terminée (\(String(describing: error))) : l’onglet est fermé, mais elle peut continuer sur le serveur (elle réapparaîtra détachée à la prochaine connexion à cet hôte)."), .warn)
        }
        why = nil
        app.closeTerminal(self)
    }

    /// Stops a pending reconnection (the user disconnected).
    func cancelRetry() {
        if let t = retryTask, !t.isCancelled, state == .connecting, retries > 0 {
            t.cancel()
            toDetached(L("Reconnexion annulée. La session « \(sessionLabel) » continue sur le serveur et pourra être reprise (bouton Reprendre)."))
        }
    }

    /// The user detaches the terminal: the tab stays, the session goes on running on the server.
    func detach() {
        toDetached(L("Session « \(sessionLabel) » détachée : elle continue sur le serveur et pourra être reprise (bouton Reprendre)."))
    }

    private func toDetached(_ message: String) {
        retryTask?.cancel()
        retries = 0
        saveScreen()
        state = .detached // before closing: the end of the SSH session must not start a reconnection
        cleanup()
        say(message, warn: true)
        set(.detached)
        app.saveSessions()
    }

    /// Opens the connection again (button of a closed or failed terminal, or "Reprendre" of a detached one).
    func reconnect() async {
        app.disconnectedByUser = false
        retryTask?.cancel()
        if state == .detached { say(L("Reprise de la session « \(sessionLabel) »…")) }
        retries = 0
        cleanup()
        set(.connecting)
        await open()
    }

    func close() {
        retryTask?.cancel()
        closed = true
        cleanup()
    }

    // MARK: - saved screens (persistent sessions)

    private var screenFile: URL { Paths.screens(app.store).appendingPathComponent("\(host.id)-\(sessionNumber).ans") }

    private func snapshot() -> String? {
        view.terminalContentSnapshot(region: .history(maximumScrollbackRows: 2000))?.ansiRepresentation()
    }

    func saveScreen() {
        guard persistent else { return }
        let alt = view.terminalInputStateSnapshot()?.isAlternateBuffer == true
        guard let s = alt ? snapshot() : (lastAlt ?? snapshot()) else { return }
        try? s.write(to: screenFile, atomically: true, encoding: .utf8)
        dirty = false
    }

    func saveScreenIfChanged() {
        if dirty && state == .open { saveScreen() }
    }

    func deleteScreen() {
        try? FileManager.default.removeItem(at: screenFile)
    }

    /// A saved screen made to fit `height` lines: blank lines go first (the lowest ones above the last line), then
    /// the top lines.
    static func fitSnapshot(_ ansi: String, height: Int) -> String {
        var lines = ansi.components(separatedBy: "\r\n")
        func blank(_ l: String) -> Bool {
            l.replacingOccurrences(of: #"\u{1b}\[[0-9;]*m"#, with: "", options: .regularExpression).trimmed.isEmpty
        }
        while lines.count > height && height > 0 {
            var i = lines.count - 2
            while i >= 0 && !blank(lines[i]) { i -= 1 }
            lines.remove(at: i >= 0 ? i : 0)
        }
        return lines.joined(separator: "\r\n")
    }

    /// Is this terminal's persistent session still on the server?
    private func stillOnServer(_ c: SshClient) async -> Bool {
        guard let out = try? await c.run(command: listPersistentCommand, timeoutSeconds: 15) else { return false }
        return out.components(separatedBy: "\n").map(\.trimmed).contains(sessionLabel)
    }

    /// Adds a detached tab for each session of this host found on the server without a tab.
    private func discover(_ c: SshClient) async {
        guard let out = try? await c.run(command: listPersistentCommand, timeoutSeconds: 20) else { return }
        let prefix = sanitizeSessionName(host.sessionName) + "-"
        for line in out.components(separatedBy: "\n").map(\.trimmed) where line.hasPrefix(prefix) {
            if let n = Int(line.dropFirst(prefix.count)) { app.addDetachedSession(host, n) }
        }
    }
}

extension SshTerminal: @preconcurrency TerminalViewDelegate {
    func sizeChanged(source: TerminalView, newCols: Int, newRows: Int) {
        cols = newCols
        rows = newRows
        // a pinch changes the size many times a second: the server gets the last one
        resizeTask?.cancel()
        resizeTask = Task { [weak self] in
            try? await Task.sleep(for: .milliseconds(120))
            guard let self, !Task.isCancelled else { return }
            self.shell?.resize(cols: UInt32(self.cols), rows: UInt32(self.rows))
        }
        if let s = savedScreen, state == .detached {
            savedScreen = nil
            feed(Data(Self.fitSnapshot(s, height: newRows).utf8))
        }
    }

    func setTerminalTitle(source: TerminalView, title: String) {}

    func hostCurrentDirectoryUpdate(source: TerminalView, directory: String?) {}

    func send(source: TerminalView, data: ArraySlice<UInt8>) {
        shell?.write(data: Data(data))
    }

    func scrolled(source: TerminalView, position: Double) {}

    func requestOpenLink(source: TerminalView, link: String, params: [String: String]) {
        guard let u = URL(string: link) else { return }
        #if os(macOS)
        NSWorkspace.shared.open(u)
        #else
        UIApplication.shared.open(u)
        #endif
    }

    func bell(source: TerminalView) {}

    func clipboardCopy(source: TerminalView, content: Data) {
        if let s = String(data: content, encoding: .utf8) { copyToClipboard(s) }
    }

    func rangeChanged(source: TerminalView, startY: Int, endY: Int) {}
}

#if os(iOS)
/// Pinching the terminal changes its font size, so its number of columns and rows.
@MainActor
private final class PinchZoom: NSObject, UIGestureRecognizerDelegate {
    weak var term: SshTerminal?
    private var start = 1.0

    init(_ t: SshTerminal) {
        term = t
        super.init()
        let g = UIPinchGestureRecognizer(target: self, action: #selector(pinched(_:)))
        g.delegate = self
        t.view.addGestureRecognizer(g)
    }

    @objc private func pinched(_ g: UIPinchGestureRecognizer) {
        guard let t = term else { return }
        switch g.state {
        case .began: start = t.zoom
        case .changed, .ended: t.setZoom(start * Double(g.scale))
        default: break
        }
    }

    func gestureRecognizer(_ g: UIGestureRecognizer, shouldRecognizeSimultaneouslyWith other: UIGestureRecognizer) -> Bool { true }
}
#endif
