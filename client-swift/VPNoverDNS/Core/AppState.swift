import Foundation
import Observation
import SwiftUI
import UserNotifications

enum SessionState { case idle, connecting, open }

enum LogKind { case info, ok, warn, error }

struct LogEntry: Identifiable {
    let id = UUID()
    let time = Date()
    let message: String
    let kind: LogKind
}

enum HistoryWindow: String, CaseIterable, Identifiable {
    case minute, hour, day, all
    var id: String { rawValue }
    var label: LocalizedStringKey {
        switch self {
        case .minute: "Dernière minute"
        case .hour: "Dernière heure"
        case .day: "Dernier jour"
        case .all: "Depuis le lancement"
        }
    }
}

/// Rates (kbit/s) of a history window, oldest first, in slots of equal duration covering [end - span, end].
struct RateHistory {
    var down: [Double?]
    var up: [Double?]
    var peakDown: Double
    var peakUp: Double
    var span: TimeInterval
    var end: Date
}

/// One minute of one-second rate samples.
private struct Minute {
    let start: Date
    var n = 0
    var downSum = 0.0, upSum = 0.0, downMax = 0.0, upMax = 0.0
    mutating func add(_ d: Double, _ u: Double) {
        n += 1; downSum += d; upSum += u; downMax = max(downMax, d); upMax = max(upMax, u)
    }
}

/// State of a permanent tunnel's local port.
struct TunnelStatus {
    var listening = false
    var error: String?
    var bind = ""
    var localPort = 0
}

/// A question shown to the user (SSH host key, password, passphrase), answered asynchronously.
struct PromptRequest: Identifiable {
    enum Kind {
        case hostKey(host: String, fingerprint: String, previous: String?)
        case secret(title: String, why: String?)
    }
    let id = UUID()
    let kind: Kind
    let answer: (String?) -> Void // host key: "yes" or nil
}

/// Receives the events of the Rust core on a background thread, hands them to the main thread in order.
final class CoreEventSink: EventSink, @unchecked Sendable {
    weak var app: AppState?
    init(_ app: AppState) { self.app = app }
    func onEvent(event: UiEvent) {
        DispatchQueue.main.async { [weak self] in
            MainActor.assumeIsolated { self?.app?.onEvent(event) }
        }
    }
}

/// Everything the user interface shows, fed by the events of the Rust core.
@Observable
@MainActor
final class AppState {
    let store = Store()
    var token: String?

    // session
    var session: SessionState = .idle
    var sessionId: UInt32?
    var sessionStart: Date?
    var anonymousSession = false
    var lifetimeSeconds: Int?
    var allowedPorts: [Int] = []
    var encoding = ""
    var resolverInUse = ""
    var quotaUsed: UInt64?
    var quotaLimit: UInt64?

    // traffic
    var downRate = 0.0 // kbit/s
    var upRate = 0.0
    private(set) var downHistory = [Double](repeating: 0, count: 60)
    private(set) var upHistory = [Double](repeating: 0, count: 60)
    private var minutes: [Minute] = []
    private var minute = Minute(start: Date())
    var srttMs = 0
    var inFlight = 0
    var queriesPerSecond = 0.0
    var lossPercent = 0.0
    var streams = 0
    var forwardStats: [String: UiForwardStats] = [:] // by label
    var tunnelStatus: [String: TunnelStatus] = [:] // by tunnel id
    private var last: (up: UInt64, down: UInt64, queries: UInt64, lost: UInt64, time: Date)?
    private var lastStats = Date.distantPast
    /// Open streams of the core (id -> target, opening time).
    private var openStreams: [UInt16: (String, Date)] = [:]

    var logs: [LogEntry] = []
    var terminals: [SshTerminal] = []
    var currentTerminal = 0
    var tab = "terminal"
    /// Changes of host forms not saved yet, by host id.
    var hostDrafts: [String: (host: HostDef, secret: String)] = [:]
    var prompts: [PromptRequest] = []
    var toast: String?
    /// Ticks every second (countdowns, durations).
    var now = Date()

    /// The user pressed Disconnect: terminals do not reconnect by themselves.
    var disconnectedByUser = false
    /// The server refused the token (deleted, or account deleted): no automatic retry until the token changes or a session opens.
    var tokenRefused = false
    /// Wording of the core (HELLO refused) and of the server (BYE after a revocation).
    static func isTokenRefusal(_ reason: String) -> Bool { reason.contains("token revoked") || reason.contains("token unknown") }
    /// The popup that offers another resolver: nothing answers through the current one.
    var resolverOffer = false
    /// "Rester" pressed: not offered again by automatic retries, until a session opens, Connecter is pressed or the resolver changes.
    private var resolverOfferMuted = false
    private var attempt = 0
    static let resolverOfferSeconds = 5.0
    private var reopenAfterClose = false
    private var streamsBeforeClose = 0
    private var waitingForwards: [String: CheckedContinuation<Int, Error>] = [:]
    private var ephemeral = 0
    private var ticks = 0
    private var ticker: Timer?
    private var sink: CoreEventSink?
    private var notified: [String: Date] = [:]
    let startedAt = Date()
    @ObservationIgnored var started = false

    var settings: AppSettings {
        get { store.settings }
        set { store.settings = newValue }
    }

    var hasCredentials: Bool { settings.anonymous || !(token ?? "").isEmpty }

    var historyWindow: HistoryWindow {
        get { HistoryWindow(rawValue: settings.historyWindow) ?? .minute }
        set { settings.historyWindow = newValue.rawValue; store.save() }
    }

    // MARK: - anonymous mode

    /// Anonymous mode: the server resets each connection this many seconds after it opened.
    var anonymousConnectionSeconds: Int { lifetimeSeconds ?? 120 }

    func anonymousLeft(_ start: Date?) -> Int? {
        guard session == .open, anonymousSession, let start else { return nil }
        return max(0, anonymousConnectionSeconds - Int(now.timeIntervalSince(start)))
    }

    func anonymousReached(_ start: Date?) -> Bool {
        guard anonymousSession, let start else { return false }
        return Int(Date().timeIntervalSince(start)) >= anonymousConnectionSeconds - 3
    }

    var anonymousLimitText: String {
        L("En mode anonyme, chaque connexion est coupée par le serveur \(anonymousConnectionSeconds) s après son ouverture")
    }

    var oldestAnyStream: Date? { openStreams.values.map(\.1).min() }

    func oldestStream(_ target: String) -> Date? { openStreams.values.filter { $0.0 == target }.map(\.1).min() }

    // MARK: - service

    init() {
        store.load()
        token = Secrets.read(Secrets.token)
        restoreSessions()
    }

    func start() async {
        ticker = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { [weak self] _ in
            MainActor.assumeIsolated { self?.tick() }
        }
        if settings.onboarded && settings.notifications { requestNotifications() }
        await startService()
    }

    private func config() -> AppConfig {
        AppConfig(token: settings.anonymous ? nil : token, resolver: settings.resolver.isEmpty ? nil : settings.resolver,
                  encoding: settings.encoding, parallel: UInt32(settings.parallel), rate: UInt32(settings.rate),
                  idleSeconds: UInt32(settings.idleMinutes * 60), verbose: settings.verbose)
    }

    private func spec(_ t: TunnelDef) -> ForwardSpec {
        ForwardSpec(bindAddress: t.bindAddress, localPort: UInt16(clamping: t.localPort), host: t.host, port: UInt16(clamping: t.port), label: t.label)
    }

    /// (Re)starts the core service: the automatic tunnels listen at once.
    func startService() async {
        tunnelStatus.removeAll()
        let forwards = store.tunnels.filter(\.autoStart).map(spec)
        let s = CoreEventSink(self)
        sink = s
        do {
            try await VpnOverDNS.start(config: config(), forwards: forwards, sink: s)
            log(L("Démarrage : \(forwards.count) tunnel(s) au démarrage"))
        } catch {
            log(L("Impossible de démarrer le service : \(String(describing: error))"), .error)
        }
    }

    /// New settings or token: used by the next session.
    func applySettings() {
        store.save()
        do { try update(config: config()) } catch { log(L("Réglages refusés : \(String(describing: error))"), .error) }
    }

    /// Direct mode: new SSH connections go straight to the hosts. Only changed while no DNS session is open.
    func setDirect(_ v: Bool) {
        guard session == .idle, settings.direct != v else { return }
        settings.direct = v
        store.save()
        log(v ? L("SSH direct : les nouvelles connexions SSH vont directement aux hôtes, sans le tunnel DNS")
              : L("SSH par DNS : les nouvelles connexions SSH passent par le tunnel DNS"))
    }

    /// Changes the resolver or the encoding: the open session is reopened at once with it.
    func setTransport(resolver: String? = nil, encoding: String? = nil) {
        let changed = (resolver != nil && resolver != settings.resolver) || (encoding != nil && encoding != settings.encoding)
        if let resolver { settings.resolver = resolver }
        if let encoding { settings.encoding = encoding }
        applySettings()
        if changed { resolverOfferMuted = false }
        if changed && session != .idle {
            log(L("Résolveur ou encodage changé : la session est rouverte avec le nouveau réglage"))
            reopenAfterClose = true
            disconnect_core()
        }
    }

    func setToken(_ value: String?) {
        let v = value?.trimmed ?? ""
        token = v.isEmpty ? nil : v
        tokenRefused = false
        Secrets.write(Secrets.token, token)
        applySettings()
    }

    func connectNow() {
        disconnectedByUser = false
        resolverOfferMuted = false
        VpnOverDNS.connect()
    }

    /// Offers to change the resolver, unless a session is open, the user gave up or said no.
    private func offerResolver() {
        guard session != .open, !resolverOfferMuted, !disconnectedByUser, !settings.direct, settings.onboarded else { return }
        resolverOffer = true
    }

    /// Answer of the popup: a resolver ("" is the system one; the connection starts again at once), or nil to keep the current one.
    func answerResolverOffer(_ resolver: String?) {
        resolverOffer = false
        guard let resolver else {
            resolverOfferMuted = true
            return
        }
        let wasIdle = session == .idle
        setTransport(resolver: resolver) // a session being opened is closed and reopened with it
        if wasIdle { connectNow() }
    }

    func disconnect() {
        disconnectedByUser = true
        resolverOffer = false
        for t in terminals { t.cancelRetry() }
        disconnect_core()
    }

    private func disconnect_core() { VpnOverDNS.disconnect() }

    // MARK: - tunnels

    func saveTunnel(_ t: TunnelDef, previous: TunnelDef?) {
        if let previous {
            unlisten(previous)
            if let i = store.tunnels.firstIndex(where: { $0.id == previous.id }) { store.tunnels[i] = t }
        } else {
            store.tunnels.append(t)
        }
        if t.autoStart { listen(t) }
        store.save()
    }

    func deleteTunnel(_ t: TunnelDef) {
        unlisten(t)
        store.tunnels.removeAll { $0.id == t.id }
        store.save()
    }

    func toggleTunnel(_ t: TunnelDef, _ on: Bool) {
        guard let i = store.tunnels.firstIndex(where: { $0.id == t.id }) else { return }
        store.tunnels[i].autoStart = on
        on ? listen(store.tunnels[i]) : unlisten(store.tunnels[i])
        store.save()
    }

    private func listen(_ t: TunnelDef) {
        do { try addForward(forward: spec(t)) } catch { tunnelStatus[t.id, default: TunnelStatus()].error = "\(error)" }
    }

    private func unlisten(_ t: TunnelDef) {
        if let st = tunnelStatus[t.id], st.listening {
            try? removeForward(bindAddress: st.bind, localPort: UInt16(clamping: st.localPort))
        }
        tunnelStatus[t.id] = nil
        forwardStats[t.label] = nil
    }

    /// A temporary local port to host:port through the DNS tunnel (terminals); returns the port.
    func ephemeralForward(host: String, port: Int) async throws -> Int {
        ephemeral += 1
        let label = "eph:\(ephemeral)"
        return try await withCheckedThrowingContinuation { (c: CheckedContinuation<Int, Error>) in
            waitingForwards[label] = c
            do {
                try addForward(forward: ForwardSpec(bindAddress: "127.0.0.1", localPort: 0, host: host, port: UInt16(clamping: port), label: label))
            } catch {
                waitingForwards[label] = nil
                c.resume(throwing: error)
                return
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 5) { [weak self] in
                MainActor.assumeIsolated {
                    if let c = self?.waitingForwards.removeValue(forKey: label) {
                        c.resume(throwing: VodError.Failed(message: L("le port local n’a pas pu être ouvert")))
                    }
                }
            }
        }
    }

    func releaseForward(_ port: Int) {
        try? removeForward(bindAddress: "127.0.0.1", localPort: UInt16(clamping: port))
    }

    // MARK: - hosts and terminals

    func saveHost(_ h: HostDef) {
        if let i = store.hosts.firstIndex(where: { $0.id == h.id }) {
            store.hosts[i] = h
        } else {
            store.hosts.append(h)
        }
        store.save()
        for t in terminals where t.host.id == h.id { t.host = h }
    }

    func deleteHost(_ h: HostDef) {
        hostDrafts[h.id] = nil
        store.hosts.removeAll { $0.id == h.id }
        for i in store.hosts.indices where store.hosts[i].jumpHostId == h.id { store.hosts[i].jumpHostId = nil }
        Secrets.write(Secrets.hostPassword(h.id), nil)
        Secrets.write(Secrets.keyPassphrase(h.id), nil)
        store.save()
    }

    func hostById(_ id: String?) -> HostDef? {
        guard let id else { return nil }
        return store.hosts.first { $0.id == id }
    }

    func openTerminal(_ h: HostDef) {
        guard h.missing.isEmpty else { return }
        disconnectedByUser = false
        // persistent sessions: the smallest number no open terminal to this host uses
        let used = Set(terminals.filter { $0.host.id == h.id }.map(\.sessionNumber))
        var n = 1
        while used.contains(n) { n += 1 }
        let t = SshTerminal(app: self, host: h, sessionNumber: n)
        withAnimation(.smooth) {
            terminals.append(t)
            currentTerminal = terminals.count - 1
            tab = "terminal"
        }
        saveSessions()
        Task { await t.open() }
    }

    func closeTerminal(_ t: SshTerminal) {
        t.close()
        t.deleteScreen()
        withAnimation(.smooth) {
            terminals.removeAll { $0 === t }
            if currentTerminal >= terminals.count { currentTerminal = max(0, terminals.count - 1) }
        }
        saveSessions()
    }

    func selectTerminal(_ i: Int) {
        withAnimation(.snappy) { currentTerminal = i }
        saveSessions()
    }

    func moveTerminal(from: Int, to: Int) {
        guard from != to, terminals.indices.contains(from), terminals.indices.contains(to) else { return }
        let current = terminals[min(currentTerminal, terminals.count - 1)]
        let t = terminals.remove(at: from)
        terminals.insert(t, at: to)
        currentTerminal = terminals.firstIndex { $0 === current } ?? 0
        saveSessions()
    }

    func addDetachedSession(_ h: HostDef, _ n: Int) {
        if terminals.contains(where: { $0.host.id == h.id && $0.sessionNumber == n }) { return }
        withAnimation(.smooth) { terminals.append(SshTerminal(app: self, host: h, sessionNumber: n, detached: true)) }
        saveSessions()
    }

    var currentTerm: SshTerminal? { terminals.isEmpty ? nil : terminals[min(currentTerminal, terminals.count - 1)] }

    /// Remembers the tabs of persistent sessions (not the ended ones), to show them again at the next launch.
    func saveSessions() {
        let list = terminals.filter { $0.persistent && $0.state != .closed && $0.state != .failed && hostById($0.host.id) != nil }
            .map { SessionRef(host: $0.host.id, n: $0.sessionNumber) }
        let cur = currentTerm
        let sel = cur != nil && cur!.persistent && hostById(cur!.host.id) != nil ? SessionRef(host: cur!.host.id, n: cur!.sessionNumber) : nil
        if list == settings.sessions && sel == settings.currentSession { return }
        settings.sessions = list
        settings.currentSession = sel
        store.save()
    }

    private func restoreSessions() {
        for e in settings.sessions {
            guard let h = hostById(e.host), h.persist != "off" else { continue }
            if terminals.contains(where: { $0.host.id == h.id && $0.sessionNumber == e.n }) { continue }
            terminals.append(SshTerminal(app: self, host: h, sessionNumber: e.n, detached: true))
        }
        if let sel = settings.currentSession, let i = terminals.firstIndex(where: { $0.host.id == sel.host && $0.sessionNumber == sel.n }) {
            currentTerminal = i
        }
    }

    func selectTab(_ t: String) {
        withAnimation(.snappy) { tab = t }
    }

    func showToast(_ s: String) {
        withAnimation(.spring(duration: 0.35)) { toast = s }
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.6) { [weak self] in
            MainActor.assumeIsolated {
                guard let self, self.toast == s else { return }
                withAnimation(.easeOut(duration: 0.3)) { self.toast = nil }
            }
        }
    }

    // MARK: - prompts

    func ask(_ kind: PromptRequest.Kind) async -> String? {
        await withCheckedContinuation { c in
            var done = false
            let req = PromptRequest(kind: kind) { v in
                guard !done else { return }
                done = true
                c.resume(returning: v)
            }
            prompts.append(req)
        }
    }

    func answer(_ p: PromptRequest, _ v: String?) {
        prompts.removeAll { $0.id == p.id }
        p.answer(v)
    }

    // MARK: - events

    func log(_ message: String, _ kind: LogKind = .info) {
        logs.append(LogEntry(message: message, kind: kind))
        if logs.count > 2000 { logs.removeFirst(logs.count - 2000) }
    }

    /// Asked once onboarding is done (not over the welcome screen).
    func requestNotifications() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound]) { _, _ in }
    }

    func notify(_ subject: String, _ title: String, _ body: String) {
        guard settings.notifications else { return }
        if let t = notified[subject], Date().timeIntervalSince(t) < 60 { return }
        notified[subject] = Date()
        let c = UNMutableNotificationContent()
        c.title = title
        c.body = body
        UNUserNotificationCenter.current().add(UNNotificationRequest(identifier: UUID().uuidString, content: c, trigger: nil))
    }

    private func tunnelByLabel(_ label: String) -> TunnelDef? {
        label.hasPrefix("tun:") ? store.tunnels.first { $0.label == label } : nil
    }

    func onEvent(_ e: UiEvent) {
        switch e {
        case let .log(verbose, message):
            if !verbose || settings.verbose { log(message) }
        case let .probed(enc, size):
            encoding = "\(enc) \(size)"
            log(L("Sondage : \(String(describing: enc)) \(String(describing: size)) retenu"))
        case .sessionConnecting:
            withAnimation(.smooth) { session = .connecting }
            attempt += 1
            let this = attempt
            DispatchQueue.main.asyncAfter(deadline: .now() + Self.resolverOfferSeconds) { [weak self] in
                MainActor.assumeIsolated {
                    guard let self, self.attempt == this, self.session == .connecting else { return }
                    self.offerResolver()
                }
            }
            resolverInUse = settings.resolver.isEmpty ? (systemResolver() ?? L("système")) : settings.resolver
            log(L("Ouverture de la session DNS (résolveur \(resolverInUse))…"))
        case let .sessionOpened(sid, anonymous, lifetime, ports):
            withAnimation(.smooth) { session = .open }
            resolverOffer = false
            resolverOfferMuted = false
            disconnectedByUser = false
            tokenRefused = false
            sessionId = sid
            sessionStart = Date()
            anonymousSession = anonymous
            lifetimeSeconds = lifetime.map(Int.init)
            allowedPorts = ports.map(Int.init)
            log(anonymous ? L("Session anonyme \(Int(sid)) ouverte : ssh seulement, \(lifetime.map(Int.init) ?? 120) s par connexion")
                          : L("Session \(Int(sid)) ouverte, ports autorisés : \(ports.map(String.init).joined(separator: " "))"), .ok)
        case let .sessionClosed(reason, error):
            withAnimation(.smooth) { session = .idle }
            sessionId = nil
            openStreams.removeAll()
            if reopenAfterClose {
                reopenAfterClose = false
                log(L("Session fermée pour changer de résolveur ou d’encodage : réouverture"))
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) { [weak self] in MainActor.assumeIsolated { self?.connectNow() } }
                return
            }
            log(error ? L("Échec de la session : \(reason)") : L("Session fermée : \(reason)"), error ? .error : .info)
            let byUser = reason == "disconnected" || reason.hasPrefix("no connection for")
            if Self.isTokenRefusal(reason) {
                tokenRefused = true
                log(L("Ce jeton n’est plus valable : il a été supprimé, ou votre compte a été supprimé. Créez un nouveau jeton sur le portail, puis enregistrez-le dans Réglages › Compte SSH-over-DNS, ou passez en mode anonyme."), .error)
                notify("token", L("Jeton refusé"), L("Ce jeton n’est plus valable : il a été supprimé, ou votre compte a été supprimé. Créez un nouveau jeton sur le portail, puis enregistrez-le dans Réglages › Compte SSH-over-DNS, ou passez en mode anonyme."))
            } else if !byUser && anonymousSession && reason.contains("expired") {
                log(L("Session anonyme terminée : durée maximale atteinte. Renseignez votre jeton dans Réglages › Compte SSH-over-DNS pour des sessions sans limite."), .warn)
                notify("session", L("Session anonyme terminée"),
                       L("Durée maximale de la session anonyme atteinte. Avec votre jeton (Réglages › Compte SSH-over-DNS), les sessions n’ont pas de limite."))
            } else if !byUser {
                notify("session", error ? L("Connexion DNS impossible") : L("Session DNS fermée"), reason)
                // also on the screen: otherwise the button just goes back to Connecter without any explanation
                if error && (reason.contains("no answer") || reason.contains("DNS resolver")) {
                    offerResolver()
                } else if error { showToast("\(L("Connexion DNS impossible")) (\(resolverInUse)) : \(reason)") }
                if settings.autoReconnect && streamsBeforeClose > 0 && !reason.contains("quota") && !reason.contains("expired") {
                    log(L("Reconnexion automatique…"))
                    DispatchQueue.main.asyncAfter(deadline: .now() + 2) { [weak self] in MainActor.assumeIsolated { self?.connectNow() } }
                }
            }
            streamsBeforeClose = 0
        case let .serverMessage(text):
            log(L("Message du serveur : \(text)"), .warn)
            notify("msg:\(text)", L("Message du serveur SSH-over-DNS"), text)
        case let .listening(label, bind, localPort, target):
            if let w = waitingForwards.removeValue(forKey: label) {
                w.resume(returning: Int(localPort))
            } else if let t = tunnelByLabel(label) {
                tunnelStatus[t.id] = TunnelStatus(listening: true, error: nil, bind: bind, localPort: Int(localPort))
                log(L("Tunnel « \(t.name) » en écoute sur \(bind):\(Int(localPort)) → \(target)"))
            }
        case let .forwardFailed(label, bind, error):
            if let w = waitingForwards.removeValue(forKey: label) {
                w.resume(throwing: VodError.Failed(message: error))
            } else {
                let t = tunnelByLabel(label)
                if let t { tunnelStatus[t.id, default: TunnelStatus()].error = error }
                log(L("Écoute impossible sur \(bind) : \(error)"), .error)
                notify("fwd:\(label)", L("Tunnel indisponible"), "\(t?.name ?? bind) : \(error)")
            }
        case .forwardRemoved:
            break
        case let .streamOpened(stream, target):
            openStreams[stream] = (target, Date())
            if settings.verbose { log(L("Flux \(Int(stream)) connecté à \(target)")) }
        case let .streamRefused(_, target, reason):
            log(L("Connexion à \(target) refusée par le serveur : \(reason)"), .error)
            notify("refused:\(target)", L("Connexion refusée"), "\(target) : \(reason)")
        case let .streamClosed(stream):
            openStreams[stream] = nil
        case let .stats(s):
            onStats(s)
        case let .quota(used, quota):
            quotaUsed = used
            quotaLimit = quota
        case let .closed(error):
            session = .idle
            if let error { log(L("Service arrêté : \(error)"), .error) }
        }
    }

    private func onStats(_ s: UiStats) {
        let now = Date()
        if let l = last, s.bytesDown >= l.down, s.bytesUp >= l.up, s.queries >= l.queries {
            let dt = now.timeIntervalSince(l.time)
            if dt > 0.2 {
                downRate = Double(s.bytesDown - l.down) * 8 / 1000 / dt
                upRate = Double(s.bytesUp - l.up) * 8 / 1000 / dt
                let dq = Double(s.queries - l.queries)
                queriesPerSecond = dq / dt
                lossPercent = dq > 0 ? 100 * Double(s.lost &- l.lost) / dq : 0
                push(downRate, upRate)
                lastStats = now
            }
        }
        last = (s.bytesUp, s.bytesDown, s.queries, s.lost, now)
        srttMs = Int(s.srttMs)
        inFlight = Int(s.inFlight)
        streams = Int(s.streams)
        if session == .open { streamsBeforeClose = Int(s.streams) }
        for f in s.forwards { forwardStats[f.label] = f }
    }

    private func push(_ down: Double, _ up: Double) {
        let now = Date()
        if now.timeIntervalSince(minute.start) >= 60 {
            if minute.n > 0 { minutes.append(minute) }
            if minutes.count > 31 * 1440 { minutes.removeFirst() }
            minute = Minute(start: now)
        }
        minute.add(down, up)
        downHistory.removeFirst(); downHistory.append(down)
        upHistory.removeFirst(); upHistory.append(up)
    }

    /// Rates over a window, as a fixed number of slots (nil: the application was not running yet).
    func history(_ w: HistoryWindow) -> RateHistory {
        if w == .minute {
            return RateHistory(down: downHistory, up: upHistory, peakDown: downHistory.max() ?? 0, peakUp: upHistory.max() ?? 0,
                               span: 60, end: Date())
        }
        let all = minutes + (minute.n > 0 ? [minute] : [])
        let span: Int
        let slots: Int
        switch w {
        case .hour: span = 60; slots = 60
        case .day: span = 1440; slots = 96
        default: span = max(1, all.count); slots = min(span, 120)
        }
        let recent = all.count > span ? Array(all.suffix(span)) : all
        let lead = span - recent.count
        var down: [Double?] = [], up: [Double?] = []
        for i in 0..<slots {
            let from = i * span / slots, to = max(from + 1, (i + 1) * span / slots)
            var n = 0, sd = 0.0, su = 0.0
            for m in from..<to where m >= lead {
                let x = recent[m - lead]
                sd += x.downSum / Double(x.n); su += x.upSum / Double(x.n); n += 1
            }
            down.append(n == 0 ? nil : sd / Double(n))
            up.append(n == 0 ? nil : su / Double(n))
        }
        return RateHistory(down: down, up: up, peakDown: recent.map(\.downMax).max() ?? 0, peakUp: recent.map(\.upMax).max() ?? 0,
                           span: TimeInterval(span * 60), end: Date())
    }

    /// Saves the screens of the persistent sessions (when quitting or going to the background).
    func saveScreens() {
        for t in terminals where t.state == .open { t.saveScreen() }
    }

    private func tick() {
        now = Date()
        ticks += 1
        if ticks % 20 == 0 { for t in terminals { t.saveScreenIfChanged() } }
        if Date().timeIntervalSince(lastStats) > 1.6 {
            downRate = 0; upRate = 0; queriesPerSecond = 0
            push(0, 0)
            if session != .open { last = nil }
        }
    }

    // MARK: - keys

    /// The public key next to a private key file (`.pub`), or read from the key itself.
    static func publicKey(_ keyPath: String) -> String? {
        let p = Paths.expand(keyPath)
        if let s = try? String(contentsOfFile: p + ".pub", encoding: .utf8) { return s.trimmed }
        if let pem = try? String(contentsOfFile: p, encoding: .utf8) { return keyInfo(pem: pem).publicKey }
        return nil
    }

    /// A new ed25519 key at `stored` (a config path, ~/... allowed) with `passphrase`; an existing file is only
    /// overwritten with `replace` (asked to the user first). Returns whether a key was made, and the message to show.
    static func generateKey(_ stored: String, _ passphrase: String, replace: Bool = false) -> (Bool, String) {
        let path = Paths.expand(stored)
        if !replace && FileManager.default.fileExists(atPath: path) { return (true, L("\(Paths.shown(stored)) existe déjà : gardée (pas écrasée)")) }
        do {
            let k = try generateEd25519(passphrase: passphrase, comment: "sshoverdns-app")
            try FileManager.default.createDirectory(atPath: (path as NSString).deletingLastPathComponent, withIntermediateDirectories: true)
            // written aside, then moved over the old key: a failure keeps the old one
            let tmp = path + ".new"
            try? FileManager.default.removeItem(atPath: tmp)
            guard FileManager.default.createFile(atPath: tmp, contents: Data(k.privateKey.utf8), attributes: [.posixPermissions: 0o600]) else {
                throw CocoaError(.fileWriteUnknown)
            }
            guard rename(tmp, path) == 0 else {
                try? FileManager.default.removeItem(atPath: tmp)
                throw CocoaError(.fileWriteUnknown)
            }
            try (k.publicKey + "\n").write(toFile: path + ".pub", atomically: true, encoding: .utf8)
            return (true, L("Clé créée : \(Paths.shown(stored))"))
        } catch {
            return (false, L("Génération impossible : \(String(describing: error))"))
        }
    }
}
