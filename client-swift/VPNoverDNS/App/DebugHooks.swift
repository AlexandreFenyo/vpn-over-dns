#if DEBUG
import SwiftUI

/// Development only, from environment variables (simctl: SIMCTL_CHILD_ prefix):
///   VOD_TEST_HOST=user@host[,persist]  opens a terminal to a host that is not saved (default keys)
///   VOD_ACCEPT_HOSTKEYS=1              accepts host keys without asking
///   VOD_TYPE=text                      typed in that terminal once open ("\n" for Enter), VOD_TYPE_WAIT seconds after (default 3)
///   VOD_SHOTS=dir                      macOS: PNG of the window every VOD_SHOT_EVERY seconds (default 4), VOD_SHOT_COUNT times (6)
///   VOD_TAB=hosts|tunnels|settings|log selects a tab at launch
///   VOD_TAB_AFTER=tab                  that tab a few seconds after VOD_TYPE (VOD_TAB_AFTER_WAIT, default 6)
///   VOD_FORM=open|forward|key          iPhone: opens the first host (and adds a forwarding / chooses the key authentication)
///   VOD_FORM_AT=center|bottom          the part of that form shown
///   VOD_NEW_TUNNEL=1                   opens the new tunnel sheet (with VOD_TAB=tunnels)
///   VOD_TOKEN=vod3_...                 saves this token and leaves the anonymous mode (empty: removes the token)
@MainActor
enum DebugHooks {
    static var env: [String: String] { ProcessInfo.processInfo.environment }
    static var acceptHostKeys: Bool { env["VOD_ACCEPT_HOSTKEYS"] == "1" }

    static func run(_ app: AppState) {
        if let t = env["VOD_TOKEN"] {
            if !t.isEmpty { app.settings.anonymous = false }
            app.setToken(t)
        }
        #if os(iOS)
        // VOD_LANDSCAPE=1: interface in landscape (iPad screenshots; simctl can not rotate the simulator)
        if env["VOD_LANDSCAPE"] == "1" {
            Task {
                try? await Task.sleep(for: .milliseconds(300))
                for case let scene as UIWindowScene in UIApplication.shared.connectedScenes {
                    scene.requestGeometryUpdate(.iOS(interfaceOrientations: .landscapeRight)) { _ in }
                }
            }
        }
        #endif
        if let tab = env["VOD_TAB"] { app.tab = tab }
        if env["VOD_CONNECT"] == "1" { app.connectNow() }
        if let spec = env["VOD_TEST_HOST"] {
            // (VOD_ZOOM is applied once the terminal is open, before VOD_TYPE)
            let p = spec.split(separator: ",").map(String.init)
            var h = HostDef(name: "test")
            let ua = p[0].split(separator: "@").map(String.init)
            h.user = ua.count > 1 ? ua[0] : NSUserName()
            h.host = ua.last ?? ""
            h.auth = "default"
            if p.count > 1 { h.persist = p[1] }
            if p.count > 2 { h.sessionName = p[2] }
            Task {
                try? await Task.sleep(for: .seconds(2))
                app.openTerminal(h)
                if let text = env["VOD_TYPE"] {
                    let wait = Double(env["VOD_TYPE_WAIT"] ?? "") ?? 3
                    for _ in 0..<120 {
                        try? await Task.sleep(for: .milliseconds(500))
                        if app.terminals.last?.state == .open { break }
                    }
                    // VOD_ZOOM=1.5: the terminal's font scale (pinch), before typing
                    if let z = Double(env["VOD_ZOOM"] ?? "") { app.terminals.last?.setZoom(z) }
                    try? await Task.sleep(for: .seconds(wait))
                    app.terminals.last?.debugType(text.replacingOccurrences(of: "\\n", with: "\n"))
                }
                // VOD_TAB_AFTER=dashboard: that tab, VOD_TAB_AFTER_WAIT seconds (default 6) after typing (screenshots with live traffic)
                if let tab = env["VOD_TAB_AFTER"] {
                    try? await Task.sleep(for: .seconds(Double(env["VOD_TAB_AFTER_WAIT"] ?? "") ?? 6))
                    app.tab = tab
                }
                // VOD_DUMP=file: the terminal's text and the log, a few seconds later
                if let dump = env["VOD_DUMP"] {
                    try? await Task.sleep(for: .seconds(Double(env["VOD_DUMP_WAIT"] ?? "") ?? 4))
                    var s = "state: \(String(describing: app.terminals.last?.state))\n--- terminal\n"
                    if let t = app.terminals.last { s += String(data: t.view.getBufferAsData(), encoding: .utf8) ?? "" }
                    s += "\n--- log\n" + app.logs.map { "\($0.kind) \($0.message)" }.joined(separator: "\n")
                    try? s.write(toFile: dump, atomically: true, encoding: .utf8)
                }
            }
        }
        #if os(macOS)
        if let dir = env["VOD_SHOTS"] {
            let every = Double(env["VOD_SHOT_EVERY"] ?? "") ?? 4
            let count = Int(env["VOD_SHOT_COUNT"] ?? "") ?? 6
            Task {
                for i in 1...count {
                    try? await Task.sleep(for: .seconds(every))
                    shot("\(dir)/shot-\(i).png")
                }
                FileManager.default.createFile(atPath: "\(dir)/done", contents: nil)
            }
        }
        #endif
    }

    #if os(macOS)
    static func shot(_ path: String) {
        guard let w = NSApp.windows.first(where: { $0.isVisible && $0.contentView != nil && $0.canBecomeMain }),
              let v = w.contentView?.superview ?? w.contentView,
              let rep = v.bitmapImageRepForCachingDisplay(in: v.bounds) else { return }
        v.cacheDisplay(in: v.bounds, to: rep)
        try? rep.representation(using: .png, properties: [:])?.write(to: URL(fileURLWithPath: path))
    }
    #endif
}

extension SshTerminal {
    func debugType(_ s: String) {
        send(source: view, data: ArraySlice(Array(s.utf8)))
    }
}
#endif
