import Foundation
import Observation

/// Unique even for several ids made at once (time in microseconds, a sequence and a random part, base 36).
func newId() -> String {
    IdSeq.shared.next()
}

private final class IdSeq: @unchecked Sendable {
    static let shared = IdSeq()
    private var seq = 0
    private let lock = NSLock()
    func next() -> String {
        lock.lock()
        defer { lock.unlock() }
        seq += 1
        let t = String(UInt64(Date().timeIntervalSince1970 * 1_000_000), radix: 36)
        func two(_ v: Int) -> String { let s = String(v % 1296, radix: 36); return s.count < 2 ? "0" + s : s }
        return t + two(seq) + two(Int.random(in: 0..<1296))
    }
}

/// A permanent tunnel: a local port forwarded through the DNS tunnel.
struct TunnelDef: Codable, Identifiable, Equatable {
    var id: String = newId()
    var name = ""
    var bindAddress = "127.0.0.1"
    var localPort = 2222
    var host = ""
    var port = 22
    var autoStart = true

    var label: String { "tun:\(id)" }

    enum CodingKeys: String, CodingKey { case id, name, bindAddress, localPort, host, port, autoStart }

    init(id: String = newId(), name: String = "", bindAddress: String = "127.0.0.1", localPort: Int = 2222, host: String = "",
         port: Int = 22, autoStart: Bool = true) {
        (self.id, self.name, self.bindAddress, self.localPort, self.host, self.port, self.autoStart) =
            (id, name, bindAddress, localPort, host, port, autoStart)
    }

    init(from d: Decoder) throws {
        let c = try d.container(keyedBy: CodingKeys.self)
        id = (try? c.decodeIfPresent(String.self, forKey: .id)) ?? newId()
        name = (try? c.decodeIfPresent(String.self, forKey: .name)) ?? ""
        bindAddress = (try? c.decodeIfPresent(String.self, forKey: .bindAddress)) ?? "127.0.0.1"
        localPort = (try? c.decodeIfPresent(Int.self, forKey: .localPort)) ?? 0
        host = (try? c.decodeIfPresent(String.self, forKey: .host)) ?? ""
        port = (try? c.decodeIfPresent(Int.self, forKey: .port)) ?? 22
        autoStart = (try? c.decodeIfPresent(Bool.self, forKey: .autoStart)) ?? false
    }
}

/// A port forwarding inside an SSH session: "L" (local port -> host:port seen from the ssh server) or "R" (port of
/// the ssh server -> host:port seen from this device).
struct SshForward: Codable, Identifiable, Equatable {
    var id = UUID() // not saved
    var type = "L"
    var listenPort = 0
    var targetHost = "127.0.0.1"
    var targetPort = 0
    var note = ""

    enum CodingKeys: String, CodingKey { case type, listenPort, targetHost, targetPort, note }

    init() {}

    init(from d: Decoder) throws {
        let c = try d.container(keyedBy: CodingKeys.self)
        type = (try? c.decodeIfPresent(String.self, forKey: .type)) ?? "L"
        listenPort = (try? c.decodeIfPresent(Int.self, forKey: .listenPort)) ?? 0
        targetHost = (try? c.decodeIfPresent(String.self, forKey: .targetHost)) ?? "127.0.0.1"
        targetPort = (try? c.decodeIfPresent(Int.self, forKey: .targetPort)) ?? 0
        note = (try? c.decodeIfPresent(String.self, forKey: .note)) ?? ""
    }

    static func validPort(_ p: Int) -> Bool { p >= 1 && p <= 65535 }

    /// A destination host, without a port (an IPv6 address has several ':').
    static func validHost(_ h: String) -> Bool {
        let t = h.trimmingCharacters(in: .whitespaces)
        return !t.isEmpty && t.range(of: #"^[^:]*:\d+$"#, options: .regularExpression) == nil
    }

    var valid: Bool { Self.validPort(listenPort) && Self.validPort(targetPort) && Self.validHost(targetHost) }

    static func == (a: SshForward, b: SshForward) -> Bool {
        a.type == b.type && a.listenPort == b.listenPort && a.targetHost == b.targetHost && a.targetPort == b.targetPort && a.note == b.note
    }
}

/// An SSH destination. Passwords and key passphrases are in the keychain, not here.
struct HostDef: Codable, Identifiable, Equatable {
    var id: String = newId()
    var name = ""
    var host = ""
    var port = 22
    var user = ""
    /// "inherit" (the default authentication of the settings), "key", "password" or "default" (standard keys).
    var auth = "inherit"
    var keyPath = "~/.ssh/id_ed25519"
    var jumpHostId: String?
    var startupCommand = ""
    /// Persistent session on the server: "off", "auto", "tmux", "screen" or "zellij".
    var persist = "off"
    var sessionName = "sshoverdns"
    var keepAlive = 30
    var theme = "night"
    var fontSize: Double = 13
    var forwards: [SshForward] = []
    /// Host key accepted at the first connection (trust on first use).
    var fingerprint: String?
    var fingerprintDate: String?

    var title: String { name.isEmpty ? host : name }
    var userAtHost: String { user.isEmpty ? host : "\(user)@\(host)" }

    enum CodingKeys: String, CodingKey {
        case id, name, host, port, user, auth, keyPath, jumpHostId, startupCommand, persist, sessionName, keepAlive, theme, fontSize,
             forwards, fingerprint, fingerprintDate
    }

    init(name: String = "") { self.name = name }

    init(from d: Decoder) throws {
        let c = try d.container(keyedBy: CodingKeys.self)
        id = (try? c.decodeIfPresent(String.self, forKey: .id)) ?? newId()
        name = (try? c.decodeIfPresent(String.self, forKey: .name)) ?? ""
        host = (try? c.decodeIfPresent(String.self, forKey: .host)) ?? ""
        port = (try? c.decodeIfPresent(Int.self, forKey: .port)) ?? 22
        user = (try? c.decodeIfPresent(String.self, forKey: .user)) ?? ""
        auth = (try? c.decodeIfPresent(String.self, forKey: .auth)) ?? "key"
        keyPath = (try? c.decodeIfPresent(String.self, forKey: .keyPath)) ?? "~/.ssh/id_ed25519"
        jumpHostId = try? c.decodeIfPresent(String.self, forKey: .jumpHostId)
        startupCommand = (try? c.decodeIfPresent(String.self, forKey: .startupCommand)) ?? ""
        persist = (try? c.decodeIfPresent(String.self, forKey: .persist)) ?? "off"
        sessionName = (try? c.decodeIfPresent(String.self, forKey: .sessionName)) ?? "vpnoverdns"
        keepAlive = (try? c.decodeIfPresent(Int.self, forKey: .keepAlive)) ?? 30
        theme = (try? c.decodeIfPresent(String.self, forKey: .theme)) ?? "night"
        fontSize = (try? c.decodeIfPresent(Double.self, forKey: .fontSize)) ?? 13
        forwards = (try? c.decodeIfPresent([SshForward].self, forKey: .forwards)) ?? []
        fingerprint = try? c.decodeIfPresent(String.self, forKey: .fingerprint)
        fingerprintDate = try? c.decodeIfPresent(String.self, forKey: .fingerprintDate)
    }

    func encode(to e: Encoder) throws {
        var c = e.container(keyedBy: CodingKeys.self)
        try c.encode(id, forKey: .id)
        try c.encode(name, forKey: .name)
        try c.encode(host, forKey: .host)
        try c.encode(port, forKey: .port)
        try c.encode(user, forKey: .user)
        try c.encode(auth, forKey: .auth)
        try c.encode(keyPath, forKey: .keyPath)
        try c.encode(jumpHostId, forKey: .jumpHostId) // null kept, as in the other applications
        try c.encode(startupCommand, forKey: .startupCommand)
        try c.encode(persist, forKey: .persist)
        try c.encode(sessionName, forKey: .sessionName)
        try c.encode(keepAlive, forKey: .keepAlive)
        try c.encode(theme, forKey: .theme)
        try c.encode(fontSize, forKey: .fontSize)
        try c.encode(forwards, forKey: .forwards)
        try c.encode(fingerprint, forKey: .fingerprint)
        try c.encode(fingerprintDate, forKey: .fingerprintDate)
    }

    /// Fields that must be filled before a terminal can be opened (empty: ready).
    var missing: [String] {
        Self.missingFields(name: name, host: host, port: port, user: user, auth: auth, keyPath: keyPath, forwards: forwards)
    }

    static func missingFields(name: String, host: String, port: Int?, user: String, auth: String, keyPath: String,
                              forwards: [SshForward] = []) -> [String] {
        var m: [String] = []
        if name.trimmed.isEmpty { m.append(L("le nom affiché")) }
        if host.trimmed.isEmpty { m.append(L("l’hôte")) }
        if port == nil || port! < 1 || port! > 65535 { m.append(L("un port valide")) }
        if user.trimmed.isEmpty { m.append(L("l’utilisateur")) }
        if auth == "key" && keyPath.trimmed.isEmpty { m.append(L("la clé privée")) }
        if forwards.contains(where: { !$0.valid }) { m.append(L("les redirections (ports de 1 à 65535, hôte de destination)")) }
        return m
    }

    /// Equality for the form: the host key is recorded by terminals, not by the form.
    func sameSettings(as o: HostDef) -> Bool {
        var a = self, b = o
        a.fingerprint = nil; a.fingerprintDate = nil; b.fingerprint = nil; b.fingerprintDate = nil
        a.sessionName = sanitizeSessionName(a.sessionName); b.sessionName = sanitizeSessionName(b.sessionName)
        return a == b
    }
}

/// A persistent session tab remembered for the next launch.
struct SessionRef: Codable, Equatable {
    var host: String
    var n: Int
}

struct AppSettings: Codable, Equatable {
    var onboarded = false
    var anonymous = false
    /// "" = the system resolver, else an IP address.
    var resolver = ""
    var encoding = "auto"
    var parallel = 16
    var rate = 400
    var idleMinutes = 5
    var verbose = false
    var launchAtLogin = false
    var stayInMenuBar = true
    var autoReconnect = true
    var notifications = true
    /// SSH terminals connect straight to the host (routed network), not through the DNS tunnel.
    var direct = false
    /// Default SSH authentication, used by hosts set to "inherit": "default" or "key".
    var defaultAuth = "default"
    var defaultKeyPath = "~/.ssh/id_ed25519"
    /// Window of the rate graph: minute, hour, day or all.
    var historyWindow = "minute"
    var sessions: [SessionRef] = []
    var currentSession: SessionRef?

    enum CodingKeys: String, CodingKey {
        case onboarded, anonymous, resolver, encoding, parallel, rate, idleMinutes, verbose, launchAtLogin, stayInMenuBar, autoReconnect,
             notifications, direct, defaultAuth, defaultKeyPath, historyWindow, sessions, currentSession
    }

    init() {}

    init(from d: Decoder) throws {
        let c = try d.container(keyedBy: CodingKeys.self)
        func v<T: Decodable>(_ k: CodingKeys, _ def: T) -> T { (try? c.decodeIfPresent(T.self, forKey: k)) ?? def }
        onboarded = v(.onboarded, false)
        anonymous = v(.anonymous, false)
        resolver = v(.resolver, "")
        encoding = v(.encoding, "auto")
        parallel = v(.parallel, 16)
        rate = v(.rate, 400)
        idleMinutes = v(.idleMinutes, 5)
        verbose = v(.verbose, false)
        launchAtLogin = v(.launchAtLogin, false)
        stayInMenuBar = v(.stayInMenuBar, true)
        autoReconnect = v(.autoReconnect, true)
        notifications = v(.notifications, true)
        direct = v(.direct, false)
        defaultAuth = v(.defaultAuth, "default")
        defaultKeyPath = v(.defaultKeyPath, "~/.ssh/id_ed25519")
        historyWindow = v(.historyWindow, "minute")
        sessions = v(.sessions, [])
        currentSession = try? c.decodeIfPresent(SessionRef.self, forKey: .currentSession)
    }

    func encode(to e: Encoder) throws {
        var c = e.container(keyedBy: CodingKeys.self)
        try c.encode(onboarded, forKey: .onboarded)
        try c.encode(anonymous, forKey: .anonymous)
        try c.encode(resolver, forKey: .resolver)
        try c.encode(encoding, forKey: .encoding)
        try c.encode(parallel, forKey: .parallel)
        try c.encode(rate, forKey: .rate)
        try c.encode(idleMinutes, forKey: .idleMinutes)
        try c.encode(verbose, forKey: .verbose)
        try c.encode(launchAtLogin, forKey: .launchAtLogin)
        try c.encode(stayInMenuBar, forKey: .stayInMenuBar)
        try c.encode(autoReconnect, forKey: .autoReconnect)
        try c.encode(notifications, forKey: .notifications)
        try c.encode(direct, forKey: .direct)
        try c.encode(defaultAuth, forKey: .defaultAuth)
        try c.encode(defaultKeyPath, forKey: .defaultKeyPath)
        try c.encode(historyWindow, forKey: .historyWindow)
        try c.encode(sessions, forKey: .sessions)
        try c.encode(currentSession, forKey: .currentSession)
    }
}

private struct ConfigFile: Codable {
    var version = 1
    var settings = AppSettings()
    var tunnels: [TunnelDef] = []
    var hosts: [HostDef] = []

    enum CodingKeys: String, CodingKey { case version, settings, tunnels, hosts }

    init() {}

    init(from d: Decoder) throws {
        let c = try d.container(keyedBy: CodingKeys.self)
        version = (try? c.decodeIfPresent(Int.self, forKey: .version)) ?? 1
        settings = (try? c.decodeIfPresent(AppSettings.self, forKey: .settings)) ?? AppSettings()
        tunnels = (try? c.decodeIfPresent([TunnelDef].self, forKey: .tunnels)) ?? []
        hosts = (try? c.decodeIfPresent([HostDef].self, forKey: .hosts)) ?? []
    }
}

/// Settings, tunnels and hosts, in config.json (same format as the Flutter application) in Application Support.
@Observable
final class Store {
    var settings = AppSettings()
    var tunnels: [TunnelDef] = []
    var hosts: [HostDef] = []

    let dir: URL
    private var file: URL { dir.appendingPathComponent("config.json") }

    init() {
        let base = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
        #if os(macOS)
        dir = base.appendingPathComponent("com.vpnoverdns.native", isDirectory: true)
        #else
        dir = base
        #endif
        try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
    }

    func load() {
        guard let data = try? Data(contentsOf: file) else { return }
        do {
            let c = try JSONDecoder().decode(ConfigFile.self, from: data)
            settings = c.settings
            // ids repeated by older versions: later ones get a new id
            var seen = Set<String>(), fixed = false
            hosts = c.hosts.map { h in
                var h = h
                if !seen.insert(h.id).inserted { h.id = newId(); fixed = true }
                return h
            }
            seen.removeAll()
            tunnels = c.tunnels.map { t in
                var t = t
                if !seen.insert(t.id).inserted { t.id = newId(); fixed = true }
                return t
            }
            if fixed { save() }
        } catch {
            try? FileManager.default.removeItem(at: file.appendingPathExtension("broken"))
            try? FileManager.default.copyItem(at: file, to: file.appendingPathExtension("broken"))
        }
    }

    func save() {
        var c = ConfigFile()
        c.settings = settings
        c.tunnels = tunnels
        c.hosts = hosts
        let enc = JSONEncoder()
        enc.outputFormatting = [.prettyPrinted, .sortedKeys]
        guard let data = try? enc.encode(c) else { return }
        try? data.write(to: file, options: .atomic)
    }
}

extension String {
    var trimmed: String { trimmingCharacters(in: .whitespacesAndNewlines) }
}

// MARK: - Paths

enum Paths {
    /// The folder `~` stands for: the home folder on macOS; on iOS the application's Documents folder (visible in
    /// the Files application), where `~/.ssh` is the folder "ssh" (folders starting with a dot are hidden there).
    static var home: URL {
        #if os(macOS)
        URL(fileURLWithPath: NSHomeDirectory())
        #else
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        #endif
    }

    static func expand(_ path: String) -> String {
        guard path.hasPrefix("~") else { return path }
        var rest = String(path.dropFirst())
        #if os(iOS)
        if rest == "/.ssh" || rest.hasPrefix("/.ssh/") { rest = "/ssh" + rest.dropFirst(5) }
        #endif
        return home.path + rest
    }

    /// The SSH keys folder (created on iOS, so it shows in the Files application).
    static var sshDir: URL {
        let u = URL(fileURLWithPath: expand("~/.ssh"))
        #if os(iOS)
        try? FileManager.default.createDirectory(at: u, withIntermediateDirectories: true)
        #endif
        return u
    }

    /// A path as shown to the user.
    static func shown(_ path: String) -> String {
        #if os(iOS)
        if path.hasPrefix("~/.ssh/") { return L("Fichiers › SSH-over-DNS › ssh › \(String(path.dropFirst(7)))") }
        #endif
        return path
    }

    /// The SSH keys folder as shown to the user.
    static var sshDirShown: String {
        #if os(iOS)
        shown("~/.ssh/").trimmingCharacters(in: CharacterSet(charactersIn: " ›"))
        #else
        "~/.ssh"
        #endif
    }

    /// Where the saved screens of persistent sessions go.
    static func screens(_ store: Store) -> URL {
        let u = store.dir.appendingPathComponent("screens", isDirectory: true)
        try? FileManager.default.createDirectory(at: u, withIntermediateDirectories: true)
        return u
    }
}

/// The key files of the SSH folder (private keys: a .pub file next to them, or the usual names).
func sshKeyFiles() -> [String] {
    let dir = Paths.sshDir
    guard let names = try? FileManager.default.contentsOfDirectory(atPath: dir.path) else { return [] }
    let skip: Set<String> = ["config", "known_hosts", "known_hosts.old", "authorized_keys", "environment"]
    return names.filter { n in
        !n.hasPrefix(".") && !n.hasSuffix(".pub") && !skip.contains(n)
            && ((try? String(contentsOf: dir.appendingPathComponent(n), encoding: .utf8))?.contains("PRIVATE KEY") ?? false)
    }.sorted().map { "~/.ssh/\($0)" }
}

/// Hosts of an ssh config file (Host, HostName, User, Port, IdentityFile, ProxyJump); wildcard entries are skipped.
func parseSshConfig(_ text: String) -> [HostDef] {
    var out: [HostDef] = []
    var cur: Int?
    var jumps: [Int: String] = [:]
    for raw in text.components(separatedBy: "\n") {
        let line = raw.trimmed
        if line.isEmpty || line.hasPrefix("#") { continue }
        guard let m = line.range(of: #"^(\S+)\s*=?\s*(.*)$"#, options: .regularExpression) else { continue }
        let s = String(line[m])
        let parts = s.split(maxSplits: 1, whereSeparator: { $0 == " " || $0 == "\t" || $0 == "=" })
        let key = parts.first.map { $0.lowercased() } ?? ""
        let value = parts.count > 1 ? String(parts[1]).trimmingCharacters(in: CharacterSet(charactersIn: " =\t")) : ""
        if key == "host" {
            let name = value.split(separator: " ").first.map(String.init) ?? ""
            if name.contains("*") || name.contains("?") || name.isEmpty { cur = nil; continue }
            var h = HostDef(name: name)
            h.host = name
            h.auth = "default"
            out.append(h)
            cur = out.count - 1
        } else if let i = cur {
            switch key {
            case "hostname": out[i].host = value
            case "user": out[i].user = value
            case "port": out[i].port = Int(value) ?? 22
            case "identityfile": out[i].keyPath = value; out[i].auth = "key"
            case "proxyjump": jumps[i] = value
            default: break
            }
        }
    }
    for (i, j) in jumps {
        if let t = out.first(where: { $0.name == j }) { out[i].jumpHostId = t.id }
    }
    return out
}
