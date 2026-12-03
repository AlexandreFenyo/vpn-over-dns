import SwiftUI

struct SettingsPage: View {
    @Environment(AppState.self) private var app
    @State private var token = ""
    @State private var tokenError: String?
    @State private var custom = ""
    @State private var customError: String?
    @State private var parallel = ""
    @State private var rate = ""
    @State private var idle = ""
    @State private var passphrase = ""
    @State private var publicKey: String?
    @State private var results: [String: RttReport] = [:]
    @State private var measuring = false
    @State private var best: (String, String)? // (resolver, message)
    @State private var importing = false
    @State private var loaded = false

    private static let resolvers = [("", "Système"), ("8.8.8.8", "Google"), ("1.1.1.1", "Cloudflare"), ("9.9.9.9", "Quad9")]
    private static let known = Set(resolvers.map(\.0))

    var body: some View {
        ScrollView {
            LazyVGrid(columns: [GridItem(.adaptive(minimum: 380, maximum: 560), spacing: 16, alignment: .top)], spacing: 16) {
                account
                resolver
                defaultAuth
                application
                advanced
            }
            .padding(20)
        }
        .onAppear(perform: load)
        .alert("Un résolveur plus rapide", isPresented: Binding(get: { best != nil }, set: { if !$0 { best = nil } })) {
            Button("Rester") { best = nil }
            Button("Changer") {
                if let b = best {
                    if !Self.known.contains(b.0) { custom = b.0 }
                    app.setTransport(resolver: b.0)
                }
                best = nil
            }
        } message: { Text(best?.1 ?? "") }
        .fileImporter(isPresented: $importing, allowedContentTypes: [.data, .item, .text]) { r in
            if case let .success(url) = r { importKey(url) }
        }
    }

    private func load() {
        guard !loaded else { return }
        loaded = true
        token = app.token ?? ""
        custom = Self.known.contains(app.settings.resolver) ? "" : app.settings.resolver
        parallel = "\(app.settings.parallel)"
        rate = "\(app.settings.rate)"
        idle = "\(app.settings.idleMinutes)"
        passphrase = Secrets.read(Secrets.defaultKeyPassphrase) ?? ""
        publicKey = AppState.publicKey(app.settings.defaultKeyPath)
    }

    private func card<Content: View>(_ title: LocalizedStringKey, @ViewBuilder _ content: () -> Content) -> some View {
        Panel(padding: 18, color: C.panel) {
            VStack(alignment: .leading, spacing: 12) {
                Text(title).font(.system(size: 15, weight: .semibold))
                content()
            }
        }
    }

    // MARK: account

    private var account: some View {
        @Bindable var app = app
        return card("Compte VPN-over-DNS") {
            HStack(alignment: .bottom, spacing: 6) {
                LabeledField(label: "Jeton d’API (créé sur le portail)", text: $token, hint: "vod3_…", mono: true, secure: true)
                Button("Coller") { if let s = clipboardText() { token = s.trimmed } }.buttonStyle(OutlineButtonStyle(small: true))
            }
            if let tokenError {
                Text(tokenError).font(.system(size: 12.5)).foregroundStyle(C.redText).transition(.opacity)
            }
            HStack {
                Button("Enregistrer le jeton", action: saveToken).buttonStyle(AccentButtonStyle())
                Link(destination: portalURL) { Text("Se connecter ou créer un compte") }.buttonStyle(OutlineButtonStyle())
                if !app.allowedPorts.isEmpty && !app.anonymousSession {
                    Text("Ports autorisés : \(app.allowedPorts.map(String.init).joined(separator: ", "))").font(.system(size: 12)).foregroundStyle(C.muted)
                }
            }
            Toggle("Mode anonyme (ssh seulement, sessions de 2 minutes)", isOn: Binding(get: { app.settings.anonymous }, set: { v in
                app.settings.anonymous = v
                app.applySettings()
            }))
            .font(.system(size: 13.5))
        }
        .animation(.smooth, value: tokenError)
    }

    private func saveToken() {
        let t = token.trimmed
        if !t.isEmpty {
            do { try checkToken(token: t) } catch {
                tokenError = L("Jeton invalide : il commence par vod3_ et vient du portail")
                return
            }
        }
        tokenError = nil
        app.setToken(t)
        app.showToast(t.isEmpty ? L("Jeton supprimé") : L("Jeton enregistré dans le \(Secrets.storeName)"))
    }

    // MARK: resolver

    private var choice: String { Self.known.contains(app.settings.resolver) ? app.settings.resolver : "custom" }

    private var resolver: some View {
        card("Résolveur DNS") {
            HStack {
                Text("Le résolveur pèse le plus sur le débit.").font(.system(size: 12.5)).foregroundStyle(C.muted)
                Spacer()
                Button {
                    Task { await measureAll() }
                } label: {
                    HStack(spacing: 6) {
                        if measuring { ProgressView().controlSize(.small) }
                        Text(measuring ? "Mesure…" : "Tout mesurer").contentTransition(.interpolate)
                    }
                }
                .buttonStyle(OutlineButtonStyle(small: true))
                .disabled(measuring)
                .animation(.smooth, value: measuring)
            }
            ForEach(Self.resolvers, id: \.0) { ip, name in
                resolverRow(ip, ip.isEmpty ? "Système (\(systemResolver() ?? L("introuvable")))" : "\(name) (\(ip))")
            }
            resolverRow("custom", "Personnalisé", field: true)
            if let customError { Text(customError).font(.system(size: 12)).foregroundStyle(C.redText) }
        }
    }

    private func resolverRow(_ value: String, _ label: LocalizedStringKey, field: Bool = false) -> some View {
        let on = choice == value
        let key = field ? custom.trimmed : value
        return HStack(spacing: 10) {
            Image(systemName: on ? "largecircle.fill.circle" : "circle")
                .foregroundStyle(on ? C.accent : C.muted)
                .contentTransition(.symbolEffect(.replace))
            if field {
                TextField("adresse IP du résolveur, puis Entrée", text: $custom)
                    .textFieldStyle(.plain).font(.mono(13))
                    .autocorrectionDisabled()
                    .onSubmit(applyCustom)
            } else {
                Text(label).font(.system(size: 13))
            }
            Spacer()
            Text(result(key)).font(.mono(12)).foregroundStyle(resultColor(key)).contentTransition(.numericText())
        }
        .padding(.horizontal, 10).frame(minHeight: 36)
        .background(on ? C.selected : C.card, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: 8, style: .continuous).strokeBorder(on ? C.accent.opacity(0.6) : C.border))
        .contentShape(Rectangle())
        .onTapGesture {
            if field { applyCustom() } else { withAnimation(.snappy) { app.setTransport(resolver: value) }; customError = nil }
        }
        .animation(.snappy, value: on)
    }

    private func applyCustom() {
        let ip = custom.trimmed
        guard isIPAddress(ip) else {
            customError = ip.isEmpty ? L("Saisissez l’adresse IP du résolveur, puis Entrée") : L("Adresse IP invalide")
            return
        }
        customError = nil
        withAnimation(.snappy) { app.setTransport(resolver: ip) }
        app.showToast(L("Résolveur \(ip) utilisé"))
    }

    private func result(_ r: String) -> String {
        guard let x = results[r] else { return "" }
        if let e = x.error { return e }
        if x.answered == 0 { return L("aucune réponse (filtre le tunnel ?)") }
        let loss = 100 * Int(x.sent - x.answered) / Int(max(1, x.sent))
        return "\(x.averageMs) ms" + (loss > 0 ? L(" · \(loss) % perdues") : "")
    }

    private func resultColor(_ r: String) -> Color {
        guard let x = results[r] else { return C.text2 }
        return x.error != nil || x.answered == 0 ? C.redText : C.text2
    }

    private func measureAll() async {
        measuring = true
        let customIp = isIPAddress(custom.trimmed) ? custom.trimmed : nil
        let list = Self.resolvers.map(\.0) + (customIp.map { [$0] } ?? [])
        await withTaskGroup(of: (String, RttReport).self) { g in
            for r in list {
                g.addTask { (r, await measureResolver(resolver: r.isEmpty ? nil : r, count: 20)) }
            }
            for await (r, rep) in g {
                withAnimation(.smooth) { results[r] = rep }
            }
        }
        measuring = false
        offerBest(list)
    }

    /// After a measure: if the fastest resolver that works is not the one in use, offers to switch to it.
    private func offerBest(_ measured: [String]) {
        func works(_ x: RttReport?) -> Bool { x != nil && x!.error == nil && x!.answered > 0 && x!.answered * 2 >= x!.sent }
        let ok = measured.filter { works(results[$0]) }.sorted { results[$0]!.averageMs < results[$1]!.averageMs }
        guard let b = ok.first, b != app.settings.resolver else { return }
        func name(_ r: String) -> String {
            r.isEmpty ? L("système (\(systemResolver() ?? "?"))") : (Self.resolvers.first { $0.0 == r }.map { "\($0.1) (\(r))" } ?? r)
        }
        let cur = results[app.settings.resolver]
        let curText = cur == nil ? L("n’a pas été mesuré") : (works(cur) ? L("répond en \(Int(cur!.averageMs)) ms") : L("ne répond pas correctement"))
        best = (b, L("\(name(b)) répond en moyenne en \(Int(results[b]!.averageMs)) ms.\nCelui que vous utilisez, \(name(app.settings.resolver)), \(curText).\n\nLe changement rouvre la session en cours."))
    }

    // MARK: default authentication

    private var defaultAuth: some View {
        card("Authentification SSH par défaut") {
            Text("Utilisée par les hôtes réglés sur « Par défaut » (le choix des nouveaux hôtes).").font(.system(size: 12.5)).foregroundStyle(C.muted)
            Picker("Authentification", selection: Binding(get: { app.settings.defaultAuth }, set: { v in
                withAnimation(.smooth) { app.settings.defaultAuth = v }
                app.applySettings()
            })) {
                Text("Clés standard").tag("default")
                Text("Clé SSH").tag("key")
            }
            .pickerStyle(.segmented).labelsHidden()
            if app.settings.defaultAuth == "default" {
                Text("Essaie \(Paths.shown("~/.ssh/id_ed25519")), id_ecdsa puis id_rsa.").font(.system(size: 13)).foregroundStyle(C.text2)
                    .transition(.opacity)
            } else {
                VStack(alignment: .leading, spacing: 10) {
                    KeyPathField(label: "Clé privée", path: Binding(get: { app.settings.defaultKeyPath }, set: { v in
                        app.settings.defaultKeyPath = v
                        app.applySettings()
                        publicKey = AppState.publicKey(v)
                    }), importing: $importing)
                    LabeledField(label: "Passphrase (gardée dans le \(Secrets.storeName) ; vide : demandée si la clé en a une)", text: $passphrase, secure: true)
                        .onChange(of: passphrase) { _, v in Secrets.write(Secrets.defaultKeyPassphrase, v.isEmpty ? nil : v) }
                    HStack(spacing: 8) {
                        Text(publicKey.map(shortKey) ?? L("pas de clé publique")).font(.mono(12)).foregroundStyle(C.text2).lineLimit(1)
                        if let pk = publicKey {
                            Button("Copier la clé publique") { copyToClipboard(pk); app.showToast(L("Clé publique copiée")) }
                                .buttonStyle(OutlineButtonStyle(small: true))
                        }
                        Button("Générer une nouvelle clé") {
                            let p = app.settings.defaultKeyPath.trimmed
                            let stored = p.isEmpty ? "~/.ssh/id_ed25519_vpnoverdns" : p
                            let (_, msg) = AppState.generateKey(stored, passphrase)
                            app.showToast(msg)
                            app.settings.defaultKeyPath = stored
                            app.applySettings()
                            publicKey = AppState.publicKey(stored)
                        }
                        .buttonStyle(OutlineButtonStyle(small: true))
                    }
                }
                .transition(.opacity.combined(with: .move(edge: .top)))
            }
        }
    }

    private func importKey(_ url: URL) {
        let scoped = url.startAccessingSecurityScopedResource()
        defer { if scoped { url.stopAccessingSecurityScopedResource() } }
        #if os(macOS)
        let p = url.path, home = NSHomeDirectory()
        app.settings.defaultKeyPath = p.hasPrefix(home + "/") ? "~" + p.dropFirst(home.count) : p
        #else
        guard let data = try? Data(contentsOf: url) else { return }
        let dest = Paths.sshDir.appendingPathComponent(url.lastPathComponent)
        if !FileManager.default.fileExists(atPath: dest.path) {
            FileManager.default.createFile(atPath: dest.path, contents: data, attributes: [.posixPermissions: 0o600])
        }
        app.settings.defaultKeyPath = "~/.ssh/" + url.lastPathComponent
        #endif
        app.applySettings()
        publicKey = AppState.publicKey(app.settings.defaultKeyPath)
    }

    // MARK: application

    private var application: some View {
        card("Application") {
            #if os(macOS)
            toggle("Lancer à l’ouverture de session (fenêtre cachée, tunnels en écoute)", \.launchAtLogin) { LaunchAtLogin.sync($0) }
            toggle("Rester dans la barre des menus à la fermeture de la fenêtre", \.stayInMenuBar)
            #endif
            toggle("Reconnexion automatique si la session tombe pendant une connexion", \.autoReconnect)
            toggle("Notification quand un tunnel ou la session tombe", \.notifications)
            #if os(iOS)
            Text("iOS suspend l’application peu après qu’elle quitte l’écran : les connexions s’arrêtent alors. Les sessions persistantes (tmux, screen) se reprennent au retour dans l’application.").font(.system(size: 12)).foregroundStyle(C.muted)
            #endif
        }
    }

    private func toggle(_ label: LocalizedStringKey, _ kp: WritableKeyPath<AppSettings, Bool>, _ extra: ((Bool) -> Void)? = nil) -> some View {
        Toggle(label, isOn: Binding(get: { app.settings[keyPath: kp] }, set: { v in
            app.settings[keyPath: kp] = v
            extra?(v)
            app.applySettings()
        }))
        .font(.system(size: 13.5))
    }

    // MARK: advanced

    private var advanced: some View {
        card("Avancé") {
            HStack(alignment: .bottom, spacing: 10) {
                VStack(alignment: .leading, spacing: 6) {
                    EncodingHelpButton(current: app.encoding) {
                        HStack(spacing: 4) {
                            Text("Encodage").font(.system(size: 12)).foregroundStyle(C.muted)
                            Image(systemName: "info.circle").font(.system(size: 11)).foregroundStyle(C.dim)
                        }
                    }
                    Picker("Encodage", selection: Binding(get: { app.settings.encoding }, set: { app.setTransport(encoding: $0) })) {
                        ForEach(["auto", "txt-raw", "txt-b64", "aaaa", "a"], id: \.self) { Text($0).tag($0) }
                    }
                    .labelsHidden()
                }
                LabeledField(label: "En parallèle", text: $parallel, mono: true)
                LabeledField(label: "Requêtes/s max", text: $rate, mono: true)
            }
            HStack(alignment: .bottom, spacing: 10) {
                LabeledField(label: "Fermer la session après (min sans connexion)", text: $idle, mono: true)
                Toggle("Journal détaillé", isOn: Binding(get: { app.settings.verbose }, set: { app.settings.verbose = $0; app.applySettings() }))
                    .font(.system(size: 13.5))
            }
            Text("Au-delà de 400 requêtes par seconde, les résolveurs publics brident l’adresse du serveur. L’encodage s’applique tout de suite (la session est rouverte) ; les autres réglages, à la prochaine session.")
                .font(.system(size: 12)).foregroundStyle(C.muted)
        }
        .onChange(of: parallel) { _, _ in applyNumbers() }
        .onChange(of: rate) { _, _ in applyNumbers() }
        .onChange(of: idle) { _, _ in applyNumbers() }
    }

    private func applyNumbers() {
        guard loaded else { return }
        app.settings.parallel = min(256, max(1, Int(parallel) ?? 16))
        app.settings.rate = min(100_000, max(1, Int(rate) ?? 400))
        app.settings.idleMinutes = min(1440, max(1, Int(idle) ?? 5))
        app.applySettings()
    }
}

func isIPAddress(_ s: String) -> Bool {
    var a4 = in_addr(), a6 = in6_addr()
    return !s.isEmpty && (inet_pton(AF_INET, s, &a4) == 1 || inet_pton(AF_INET6, s, &a6) == 1)
}
