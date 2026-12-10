import SwiftUI
#if os(macOS)
import ServiceManagement
#endif

@main
struct VPNoverDNSApp: App {
    @State private var app = AppState()
    #if os(macOS)
    @NSApplicationDelegateAdaptor(MacDelegate.self) private var delegate
    #endif
    @Environment(\.scenePhase) private var phase

    var body: some Scene {
        WindowGroup {
            RootView()
                .environment(app)
                .preferredColorScheme(.dark)
                .tint(C.accent)
                .task {
                    #if os(macOS)
                    delegate.app = app
                    #endif
                    await app.startOnce()
                }
        }
        #if os(macOS)
        .defaultSize(width: 1320, height: 840)
        .commands {
            CommandGroup(replacing: .newItem) {}
        }
        #endif
        .onChange(of: phase) { _, p in
            if p != .active { app.saveScreens() }
            #if os(iOS)
            if p == .background { Background.keepAlive() }
            #endif
        }

        #if os(macOS)
        MenuBarExtra {
            MenuBarContent().environment(app)
        } label: {
            MenuBarLabel(app: app)
        }
        #endif
    }
}

extension AppState {
    /// Starts the service once (the window's task runs again when a window is reopened).
    func startOnce() async {
        guard !started else { return }
        started = true
        #if DEBUG
        if ProcessInfo.processInfo.environment["VOD_ANONYMOUS"] == "1" {
            settings.onboarded = true
            settings.anonymous = true
        }
        if ProcessInfo.processInfo.environment["VOD_DIRECT"] == "1" { settings.direct = true }
        #endif
        await start()
        #if DEBUG
        DebugHooks.run(self)
        #endif
    }
}

#if os(iOS)
import UIKit

/// iOS suspends an application shortly after it leaves the screen: ask for the extra time the system grants, so
/// that a short visit to another application does not cut the connections (persistent sessions reconnect anyway).
@MainActor
enum Background {
    private static var task: UIBackgroundTaskIdentifier = .invalid
    static func keepAlive() {
        guard task == .invalid else { return }
        task = UIApplication.shared.beginBackgroundTask(withName: "vpnoverdns") {
            UIApplication.shared.endBackgroundTask(task)
            task = .invalid
        }
    }
}
#endif

#if os(macOS)
final class MacDelegate: NSObject, NSApplicationDelegate {
    weak var app: AppState?

    func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool {
        MainActor.assumeIsolated { !(app?.settings.stayInMenuBar ?? true) }
    }

    func applicationWillTerminate(_ notification: Notification) {
        MainActor.assumeIsolated { app?.saveScreens() }
    }
}

enum LaunchAtLogin {
    static func sync(_ on: Bool) {
        do {
            if on { try SMAppService.mainApp.register() } else { try SMAppService.mainApp.unregister() }
        } catch {}
    }
}

/// Menu bar item: the gauge icon, and the downstream rate while traffic flows.
struct MenuBarLabel: View {
    let app: AppState
    var body: some View {
        HStack(spacing: 4) {
            Image(systemName: app.session == .open ? "gauge.with.dots.needle.67percent" : "gauge.with.dots.needle.0percent")
            if app.downRate + app.upRate >= 0.5 { Text("\(fmtRate(app.downRate)) kbit/s") }
        }
    }
}

struct MenuBarContent: View {
    @Environment(AppState.self) private var app
    @Environment(\.openWindow) private var openWindow

    var body: some View {
        Text(stateText)
        if app.session == .idle {
            Button("Connecter") { app.connectNow() }.disabled(!app.hasCredentials || app.settings.direct)
        } else {
            Button("Déconnecter") { app.disconnect() }
        }
        Divider()
        Button("Ouvrir SSH-over-DNS") {
            NSApp.activate(ignoringOtherApps: true)
            if let w = NSApp.windows.first(where: { $0.canBecomeMain }) { w.makeKeyAndOrderFront(nil) }
        }
        Divider()
        Button("Quitter SSH-over-DNS") {
            app.saveScreens()
            NSApp.terminate(nil)
        }
        .keyboardShortcut("q")
    }

    private var stateText: String {
        switch app.session {
        case .open: L("Connecté · ↓ \(fmtRate(app.downRate)) ↑ \(fmtRate(app.upRate)) kbit/s")
        case .connecting: L("Connexion…")
        case .idle: app.settings.direct ? L("SSH direct (sans DNS)") : L("En veille")
        }
    }
}
#endif
