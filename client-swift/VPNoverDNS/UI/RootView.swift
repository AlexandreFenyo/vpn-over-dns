import SwiftUI

struct RootView: View {
    @Environment(AppState.self) private var app
    #if os(iOS)
    @Environment(\.horizontalSizeClass) private var sizeClass
    #endif

    var body: some View {
        ZStack {
            C.bg.ignoresSafeArea()
            if !app.settings.onboarded {
                Onboarding()
                    .transition(.asymmetric(insertion: .opacity, removal: .move(edge: .leading).combined(with: .opacity)))
            } else if compact {
                CompactRoot()
                    .transition(.opacity)
            } else {
                WideRoot()
                    .transition(.opacity.combined(with: .scale(scale: 0.98)))
            }
        }
        .animation(.smooth(duration: 0.45), value: app.settings.onboarded)
        .overlay(alignment: .bottom) {
            if let t = app.toast {
                Text(t)
                    .font(.system(size: 13, weight: .medium))
                    .foregroundStyle(C.text)
                    .padding(.horizontal, 16).padding(.vertical, 10)
                    .background(.ultraThinMaterial, in: Capsule())
                    .overlay(Capsule().strokeBorder(C.border2))
                    .padding(.bottom, 28)
                    .transition(.move(edge: .bottom).combined(with: .opacity))
            }
        }
        .sheet(item: Binding(get: { app.prompts.first }, set: { _ in })) { p in
            PromptSheet(prompt: p)
                .environment(app)
                .interactiveDismissDisabled()
        }
        .background {
            // on another view: one view presents one sheet (and the SSH questions come first)
            Color.clear.sheet(isPresented: Binding(get: { app.resolverOffer && app.prompts.isEmpty },
                                                   set: { if !$0 && app.prompts.isEmpty && app.resolverOffer { app.answerResolverOffer(nil) } })) {
                ResolverSheet().environment(app)
            }
        }
    }

    private var compact: Bool {
        #if os(iOS)
        sizeClass == .compact
        #else
        false
        #endif
    }
}

/// The tabs of the right side (and of the iPhone's tab bar).
enum Page: String, CaseIterable, Identifiable {
    case terminal, hosts, tunnels, settings, log
    var id: String { rawValue }
    var label: LocalizedStringKey {
        switch self {
        case .terminal: "Terminal"
        case .hosts: "Hôtes SSH"
        case .tunnels: "Tunnels"
        case .settings: "Réglages"
        case .log: "Journal"
        }
    }
    var icon: String {
        switch self {
        case .terminal: "terminal"
        case .hosts: "server.rack"
        case .tunnels: "point.3.connected.trianglepath.dotted"
        case .settings: "gearshape"
        case .log: "list.bullet.rectangle"
        }
    }
}

/// iPad and Mac: the instrument panel on the left, the pages on the right under a tab bar.
struct WideRoot: View {
    @Environment(AppState.self) private var app
    @Namespace private var tabNS

    var body: some View {
        HStack(spacing: 0) {
            ScrollView {
                LeftPanel().padding(20)
            }
            .frame(width: 390)
            .background(C.panel)
            .overlay(alignment: .trailing) { Rectangle().fill(C.border).frame(width: 1) }
            VStack(spacing: 0) {
                HStack(spacing: 4) {
                    ForEach(Page.allCases) { p in tabButton(p) }
                    Spacer()
                    if let u = app.quotaUsed, let l = app.quotaLimit, u >= l {
                        Text("quota du mois atteint").font(.system(size: 12)).foregroundStyle(C.redText)
                    }
                }
                .padding(.horizontal, 16).padding(.top, 10)
                .overlay(alignment: .bottom) { Rectangle().fill(C.border).frame(height: 1) }
                page(Page(rawValue: app.tab) ?? .terminal)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
        }
    }

    private func tabButton(_ p: Page) -> some View {
        let on = app.tab == p.rawValue
        return Button {
            app.selectTab(p.rawValue)
        } label: {
            Text(p.label)
                .font(.system(size: 14, weight: on ? .semibold : .medium))
                .foregroundStyle(on ? C.bright : C.muted)
                .padding(.horizontal, 14)
                .frame(height: 40)
                .overlay(alignment: .bottom) {
                    if on {
                        Capsule().fill(C.accent).frame(height: 2.5)
                            .matchedGeometryEffect(id: "tab", in: tabNS)
                    }
                }
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }

    @ViewBuilder
    private func page(_ p: Page) -> some View {
        switch p {
        case .terminal: TerminalPage()
        case .hosts: HostsPage()
        case .tunnels: TunnelsPage()
        case .settings: SettingsPage()
        case .log: LogPage()
        }
    }
}

/// iPhone: a tab bar; the instrument panel is the first tab.
struct CompactRoot: View {
    @Environment(AppState.self) private var app

    var body: some View {
        @Bindable var app = app
        TabView(selection: $app.tab) {
            NavigationStack {
                ScrollView { LeftPanel().padding(16) }
                    .background(C.panel)
                    .navigationTitle("SSH-over-DNS")
                    #if os(iOS)
                    .navigationBarTitleDisplayMode(.inline)
                    #endif
            }
            .tabItem { Label("Tableau de bord", systemImage: "gauge.with.dots.needle.50percent") }
            .tag("dashboard")
            TerminalPage()
                .tabItem { Label("Terminal", systemImage: Page.terminal.icon) }
                .tag(Page.terminal.rawValue)
            HostsPage()
                .tabItem { Label("Hôtes", systemImage: Page.hosts.icon) }
                .tag(Page.hosts.rawValue)
            NavigationStack { TunnelsPage().navigationTitle("Tunnels") }
                .tabItem { Label("Tunnels", systemImage: Page.tunnels.icon) }
                .tag(Page.tunnels.rawValue)
            NavigationStack {
                SettingsPage()
                    .navigationTitle("Réglages")
                    .toolbar {
                        NavigationLink {
                            LogPage().navigationTitle("Journal")
                        } label: {
                            Label("Journal", systemImage: Page.log.icon)
                        }
                    }
            }
            .tabItem { Label("Réglages", systemImage: Page.settings.icon) }
            .tag(Page.settings.rawValue)
        }
        .onAppear {
            // the iPhone opens on the instrument panel, unless terminals are there
            if app.tab == Page.terminal.rawValue && app.terminals.isEmpty { app.tab = "dashboard" }
        }
    }
}

/// SSH host key, password and passphrase questions.
struct PromptSheet: View {
    @Environment(AppState.self) private var app
    let prompt: PromptRequest
    @State private var text = ""

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            switch prompt.kind {
            case let .hostKey(host, fp, previous):
                let changed = previous != nil
                Label(changed ? "La clé de \(host) a changé !" : "Première connexion à \(host)",
                      systemImage: changed ? "exclamationmark.shield.fill" : "checkmark.shield")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundStyle(changed ? C.redText : C.text)
                Text(changed
                     ? "La clé présentée diffère de celle enregistrée. C’est peut-être une attaque (interception) ou une réinstallation du serveur."
                     : "Vérifiez l’empreinte de la clé du serveur avant de l’accepter :")
                    .font(.system(size: 13)).foregroundStyle(C.text2)
                Text(fp).font(.mono(12)).foregroundStyle(changed ? C.redText : C.greenText).textSelection(.enabled)
                if let previous {
                    Text("Enregistrée : \(previous)").font(.mono(12)).foregroundStyle(C.muted).textSelection(.enabled)
                }
                HStack {
                    Spacer()
                    Button("Refuser") { app.answer(prompt, nil) }.buttonStyle(OutlineButtonStyle())
                    Button(changed ? "Remplacer la clé" : "Accepter") { app.answer(prompt, "yes") }.buttonStyle(AccentButtonStyle())
                }
            case let .secret(title, why):
                Text(title).font(.system(size: 16, weight: .semibold))
                if let why { Text(why).font(.system(size: 13)).foregroundStyle(C.text2) }
                FieldBox(text: $text, secure: true)
                    .onSubmit { app.answer(prompt, text) }
                HStack {
                    Spacer()
                    Button("Annuler") { app.answer(prompt, nil) }.buttonStyle(OutlineButtonStyle())
                    Button("OK") { app.answer(prompt, text) }.buttonStyle(AccentButtonStyle()).keyboardShortcut(.defaultAction)
                }
            }
        }
        .padding(24)
        .frame(minWidth: 380, maxWidth: 520)
        .presentationBackground(C.card2)
        .presentationDetents([.medium])
    }
}
