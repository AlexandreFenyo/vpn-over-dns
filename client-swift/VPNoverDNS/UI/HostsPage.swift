import SwiftUI
import UniformTypeIdentifiers

struct HostsPage: View {
    @Environment(AppState.self) private var app
    #if os(iOS)
    @Environment(\.horizontalSizeClass) private var sizeClass
    #endif
    @State private var selected: String?
    @State private var filter = ""
    @State private var revision = 0
    @State private var deleting: HostDef?
    @State private var path: [String] = []

    private var compact: Bool {
        #if os(iOS)
        sizeClass == .compact
        #else
        false
        #endif
    }

    private var hosts: [HostDef] {
        app.store.hosts.filter { filter.isEmpty || "\($0.name) \($0.host) \($0.user)".localizedCaseInsensitiveContains(filter) }
    }

    var body: some View {
        Group {
            if compact {
                NavigationStack(path: $path) {
                    List {
                        ForEach(hosts) { h in
                            NavigationLink(value: h.id) { row(h) }
                                .swipeActions {
                                    Button("Supprimer", role: .destructive) { deleting = h }
                                    Button("Dupliquer") { duplicate(h) }.tint(C.blue)
                                }
                        }
                    }
                    .searchable(text: $filter, prompt: "nom, adresse…")
                    .navigationTitle("Hôtes SSH")
                    .navigationDestination(for: String.self) { id in
                        if let h = app.hostById(id) {
                            HostForm(host: h, onCancel: { revision += 1 }).id("\(id)/\(revision)")
                        }
                    }
                    .toolbar {
                        Button { addHost() } label: { Label("Nouvel hôte", systemImage: "plus") }
                    }
                    .overlay {
                        if app.store.hosts.isEmpty {
                            ContentUnavailableView("Aucun hôte", systemImage: "server.rack", description: Text("Ajoutez un hôte avec +."))
                        }
                    }
                }
            } else {
                HStack(spacing: 0) {
                    sidebar.frame(width: 280)
                    Rectangle().fill(C.border).frame(width: 1)
                    if let cur = app.hostById(selected) ?? app.store.hosts.first {
                        HostForm(host: cur, onCancel: { revision += 1 })
                            .id("\(cur.id)/\(revision)")
                            .transition(.opacity)
                    } else {
                        ContentUnavailableView("Aucun hôte", systemImage: "server.rack",
                                               description: Text("Ajoutez un hôte, ou importez un fichier de configuration ssh."))
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                    }
                }
                .animation(.smooth(duration: 0.3), value: selected)
            }
        }
        #if DEBUG
        .task { // VOD_FORM: opens the first host
            if DebugHooks.env["VOD_FORM"] != nil, compact, path.isEmpty, let h = app.store.hosts.first { path = [h.id] }
        }
        #endif
        .confirmationDialog("Supprimer l’hôte ?", isPresented: Binding(get: { deleting != nil }, set: { if !$0 { deleting = nil } }),
                            titleVisibility: .visible) {
            Button("Supprimer", role: .destructive) {
                if let h = deleting {
                    withAnimation(.smooth) { app.deleteHost(h) }
                    if selected == h.id { selected = nil }
                }
                deleting = nil
            }
        } message: {
            Text("« \(deleting?.title ?? "") » et ses secrets enregistrés seront supprimés.")
        }
    }

    private func row(_ h: HostDef) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            HStack(spacing: 6) {
                Text(h.title.isEmpty ? L("(sans nom)") : h.title).font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(h.title.isEmpty ? C.muted : C.text).lineLimit(1)
                if app.hostDrafts[h.id] != nil {
                    Circle().fill(C.accent).frame(width: 6, height: 6).help("Modifications non enregistrées")
                        .transition(.scale)
                }
            }
            Text(h.userAtHost.isEmpty ? L("à compléter") : h.userAtHost).font(.mono(12)).foregroundStyle(C.muted).lineLimit(1)
        }
        .animation(.smooth, value: app.hostDrafts[h.id] != nil)
    }

    private var sidebar: some View {
        let cur = app.hostById(selected) ?? app.store.hosts.first
        return VStack(alignment: .leading, spacing: 10) {
            Text("Rechercher").font(.system(size: 12)).foregroundStyle(C.muted)
            FieldBox(text: $filter, hint: "nom, adresse…")
            ScrollView {
                LazyVStack(spacing: 4) {
                    ForEach(hosts) { h in
                        HStack {
                            row(h)
                            Spacer()
                            Button { duplicate(h) } label: { Image(systemName: "doc.on.doc") }
                                .buttonStyle(.plain).foregroundStyle(C.dim).help("Dupliquer l’hôte (nom suivi de #1, #2…)")
                            Button { deleting = h } label: { Image(systemName: "trash") }
                                .buttonStyle(.plain).foregroundStyle(C.dim).help("Supprimer l’hôte")
                        }
                        .padding(.vertical, 8).padding(.leading, 12).padding(.trailing, 8)
                        .background {
                            if cur?.id == h.id {
                                RoundedRectangle(cornerRadius: 10, style: .continuous).fill(C.selected)
                                    .overlay(RoundedRectangle(cornerRadius: 10, style: .continuous).strokeBorder(C.border2))
                            }
                        }
                        .contentShape(Rectangle())
                        .onTapGesture { selected = h.id }
                        .transition(.move(edge: .leading).combined(with: .opacity))
                    }
                }
                .animation(.smooth, value: hosts.map(\.id))
            }
            Button { addHost() } label: { Text("+ Nouvel hôte").frame(maxWidth: .infinity) }.buttonStyle(OutlineButtonStyle())
            #if os(macOS)
            Button(L("Importer \("~/.ssh/config")")) { importConfig() }.buttonStyle(OutlineButtonStyle(small: true)).help(L("Importe les hôtes de \("~/.ssh/config")"))
            #endif
        }
        .padding(16)
    }

    private func addHost() {
        let h = HostDef(name: "") // empty: the red cross asks for a name
        withAnimation(.smooth) { app.saveHost(h) }
        selected = h.id
        if compact { path = [h.id] }
    }

    /// A copy of the host (settings, forwardings, known host key, password and passphrase), just below it, selected.
    private func duplicate(_ h: HostDef) {
        var base = h.title.replacingOccurrences(of: #"\s*(#\d+|\(copie\))$"#, with: "", options: .regularExpression).trimmed
        if base.isEmpty { base = L("Hôte") }
        let names = Set(app.store.hosts.map(\.title))
        var n = 1
        while names.contains("\(base) #\(n)") { n += 1 }
        var copy = h
        copy.id = newId()
        copy.name = "\(base) #\(n)"
        for (from, to) in [(Secrets.hostPassword(h.id), Secrets.hostPassword(copy.id)), (Secrets.keyPassphrase(h.id), Secrets.keyPassphrase(copy.id))] {
            if let v = Secrets.read(from), !v.isEmpty { Secrets.write(to, v) }
        }
        let i = app.store.hosts.firstIndex { $0.id == h.id }
        withAnimation(.smooth) { app.store.hosts.insert(copy, at: i.map { $0 + 1 } ?? app.store.hosts.count) }
        app.store.save()
        selected = copy.id
    }

    private func importConfig() {
        guard let text = try? String(contentsOfFile: Paths.expand("~/.ssh/config"), encoding: .utf8) else {
            app.showToast(L("\("~/.ssh/config") introuvable"))
            return
        }
        var added = 0
        for h in parseSshConfig(text) where !app.store.hosts.contains(where: { $0.name == h.name }) {
            app.store.hosts.append(h)
            added += 1
        }
        app.store.save()
        app.showToast(L("\(added) hôtes importés de ~/.ssh/config"))
    }
}

/// The form of a host: an edited copy, saved by "Enregistrer"; the changes left pending stay (other tab or host).
struct HostForm: View {
    @Environment(AppState.self) private var app
    let host: HostDef
    var onCancel: () -> Void

    @State private var h = HostDef()
    @State private var portText = ""
    @State private var keepAliveText = ""
    @State private var secret = ""
    @State private var savedSecrets: [Bool: String] = [:]
    @State private var loaded = false
    @State private var publicKey: String?
    @State private var importing = false

    private var isPassword: Bool { h.auth == "password" }
    private var badPort: Bool { Int(portText.trimmed).map { !(1...65535).contains($0) } ?? true }

    private var saved: HostDef { app.hostById(h.id) ?? host }

    private var dirty: Bool {
        guard loaded else { return false }
        if Int(portText.trimmed) == nil || Int(keepAliveText.trimmed) == nil { return true }
        var x = h
        x.port = Int(portText.trimmed) ?? h.port
        x.keepAlive = Int(keepAliveText.trimmed) ?? h.keepAlive
        if !x.sameSettings(as: saved) { return true }
        if let s = savedSecrets[isPassword] { return secret != s }
        return false
    }

    private var missing: [String] {
        HostDef.missingFields(name: h.name, host: h.host, port: Int(portText.trimmed), user: h.user, auth: h.auth, keyPath: h.keyPath,
                              forwards: h.forwards)
    }

    var body: some View {
        VStack(spacing: 0) {
            header
            ScrollView { form.padding(EdgeInsets(top: 18, leading: 24, bottom: 24, trailing: 24)) }
                .defaultScrollAnchor(debugAnchor)
        }
        .onAppear(perform: load)
        .onChange(of: h) { _, _ in touch() }
        .onChange(of: portText) { _, _ in touch() }
        .onChange(of: keepAliveText) { _, _ in touch() }
        .onChange(of: secret) { _, _ in touch() }
        .onChange(of: h.keyPath) { _, p in publicKey = AppState.publicKey(p) }
        .fileImporter(isPresented: $importing, allowedContentTypes: [.data, .item, .text]) { r in
            if case let .success(url) = r { importKey(url) }
        }
    }

    private func load() {
        guard !loaded else { return }
        if let d = app.hostDrafts[host.id] {
            h = d.host
            secret = d.secret
        } else {
            h = host
        }
        portText = "\(h.port)"
        keepAliveText = "\(h.keepAlive)"
        savedSecrets[true] = Secrets.read(Secrets.hostPassword(h.id)) ?? ""
        savedSecrets[false] = Secrets.read(Secrets.keyPassphrase(h.id)) ?? ""
        if app.hostDrafts[host.id] == nil { secret = savedSecrets[isPassword] ?? "" }
        publicKey = AppState.publicKey(h.keyPath)
        loaded = true
        #if DEBUG
        // VOD_FORM=forward: adds a forwarding (and scrolls to it); key: the key authentication
        switch DebugHooks.env["VOD_FORM"] {
        case "forward": Task { try? await Task.sleep(for: .seconds(1)); withAnimation(.smooth) { h.forwards.append(SshForward()) } }
        case "key": h.auth = "key"
        default: break
        }
        #endif
    }

    /// After each change: the form is "modified" only while it differs from the saved host.
    private func touch() {
        guard loaded else { return }
        var x = h
        x.port = Int(portText.trimmed) ?? h.port
        x.keepAlive = Int(keepAliveText.trimmed) ?? h.keepAlive
        if dirty {
            app.hostDrafts[h.id] = (x, secret)
        } else {
            app.hostDrafts[h.id] = nil
        }
    }

    private func save() {
        h.name = h.name.trimmed
        h.host = h.host.trimmed
        h.user = h.user.trimmed
        h.port = Int(portText.trimmed) ?? 22
        h.keepAlive = Int(keepAliveText.trimmed) ?? 30
        h.sessionName = sanitizeSessionName(h.sessionName)
        Secrets.write(isPassword ? Secrets.hostPassword(h.id) : Secrets.keyPassphrase(h.id), secret)
        savedSecrets[isPassword] = secret
        if h.fingerprint == nil { h.fingerprint = saved.fingerprint; h.fingerprintDate = saved.fingerprintDate }
        app.saveHost(h)
        app.hostDrafts[h.id] = nil
        app.showToast(L("Hôte « \(h.title) » enregistré"))
    }

    /// Development only: VOD_FORM_AT=center|bottom, the part of the form shown at launch.
    private var debugAnchor: UnitPoint? {
        #if DEBUG
        switch DebugHooks.env["VOD_FORM_AT"] { case "center": return .center; case "bottom": return .bottom; default: return nil }
        #else
        return nil
        #endif
    }

    // MARK: header

    private var header: some View {
        let openMissing = !missing.isEmpty ? missing : (dirty ? saved.missing : [])
        return VStack(alignment: .leading, spacing: 10) {
            HStack(alignment: .firstTextBaseline, spacing: 12) {
                Text(h.title.isEmpty ? L("Nouvel hôte") : h.title).font(.system(size: 20, weight: .semibold)).lineLimit(1)
                    .contentTransition(.interpolate)
                if dirty {
                    Text("● Modifications non enregistrées").font(.system(size: 12.5)).foregroundStyle(C.accent)
                        .transition(.move(edge: .leading).combined(with: .opacity))
                }
                Spacer(minLength: 0)
                if !dirty { openButton(openMissing).transition(.opacity) }
            }
            if dirty {
                ViewThatFits(in: .horizontal) {
                    HStack(spacing: 8) { Spacer(minLength: 0); openButton(openMissing); cancelButton; saveButton }
                    VStack(alignment: .trailing, spacing: 8) {
                        openButton(openMissing)
                        HStack(spacing: 8) { cancelButton; saveButton }
                    }
                    .frame(maxWidth: .infinity, alignment: .trailing)
                }
                .transition(.move(edge: .top).combined(with: .opacity))
            }
        }
        .padding(EdgeInsets(top: 18, leading: 24, bottom: 14, trailing: 24))
        .overlay(alignment: .bottom) { Rectangle().fill(C.border).frame(height: 1) }
        .animation(.spring(response: 0.42, dampingFraction: 0.82), value: dirty)
    }

    private var cancelButton: some View {
        Button("Annuler") {
            app.hostDrafts[h.id] = nil
            withAnimation(.smooth) { onCancel() }
        }
        .buttonStyle(OutlineButtonStyle())
        .help("Annuler les modifications : le formulaire revient aux réglages enregistrés")
    }

    private var saveButton: some View {
        Button("Enregistrer") { withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) { save() } }
            .buttonStyle(AccentButtonStyle())
            .disabled(!missing.isEmpty)
            .help(missing.isEmpty ? "" : L("À remplir avant d’enregistrer : \(missing.joined(separator: ", "))"))
            .keyboardShortcut("s", modifiers: .command)
    }

    /// One button: "Ouvrir un terminal" (accent) turns into "… sans enregistrer" (outlined) while changes are pending.
    private func openButton(_ openMissing: [String]) -> some View {
        let off = !openMissing.isEmpty
        return Button {
            app.openTerminal(saved)
        } label: {
            Text(dirty ? "Ouvrir un terminal sans enregistrer" : "Ouvrir un terminal")
                .font(.system(size: dirty ? 13.5 : 14, weight: dirty ? .medium : .semibold))
                .foregroundStyle(dirty ? C.text2 : (off ? C.onAccentOff : C.onAccent))
                .contentTransition(.interpolate)
                .padding(.horizontal, 14).frame(minHeight: 38)
                .background(dirty ? C.card2 : (off ? C.accentOff : C.accent), in: RoundedRectangle(cornerRadius: 10, style: .continuous))
                .overlay(RoundedRectangle(cornerRadius: 10, style: .continuous).strokeBorder(dirty ? C.border2 : .clear))
        }
        .buttonStyle(AsIsButtonStyle())
        .disabled(off)
        .opacity(off && dirty ? C.disabledOpacity : 1)
        .help(!openMissing.isEmpty ? (missing.isEmpty ? L("À remplir (réglages enregistrés) : \(openMissing.joined(separator: ", "))") : L("À remplir : \(openMissing.joined(separator: ", "))"))
            : (dirty ? L("Ouvre le terminal avec les réglages enregistrés ; vos modifications restent dans le formulaire") : ""))
    }

    // MARK: form

    private var form: some View {
        VStack(alignment: .leading, spacing: 18) {
            LabeledField(label: "Nom affiché", text: $h.name, missing: h.name.trimmed.isEmpty)
            ViewThatFits(in: .horizontal) {
                HStack(spacing: 14) { hostField.frame(minWidth: 220); portField.frame(width: 90); userField.frame(minWidth: 140) }
                VStack(spacing: 14) { hostField; HStack(spacing: 14) { portField.frame(width: 100); userField } }
            }
            authBox
            fingerprintRow
            forwardsBox
            ViewThatFits(in: .horizontal) {
                HStack(alignment: .bottom, spacing: 14) { startupField; jumpField }
                VStack(spacing: 14) { startupField; jumpField }
            }
            persistence
            ViewThatFits(in: .horizontal) {
                HStack(alignment: .bottom, spacing: 14) { keepAliveField; themeField }
                VStack(spacing: 14) { keepAliveField; themeField }
            }
        }
        .animation(.smooth(duration: 0.3), value: h.auth)
        .animation(.smooth(duration: 0.3), value: h.persist)
        .animation(.smooth(duration: 0.3), value: h.forwards.count)
    }

    private var hostField: some View {
        LabeledField(label: "Hôte (nom ou adresse IPv4 / IPv6)", text: $h.host, mono: true, missing: h.host.trimmed.isEmpty)
    }
    private var portField: some View { LabeledField(label: "Port", text: $portText, mono: true, missing: badPort, problem: "Port de 1 à 65535") }
    private var userField: some View { LabeledField(label: "Utilisateur", text: $h.user, mono: true, missing: h.user.trimmed.isEmpty) }
    private var startupField: some View { LabeledField(label: "Commande au démarrage", text: $h.startupCommand, hint: "htop", mono: true) }
    private var keepAliveField: some View { LabeledField(label: "Keepalive (secondes, 0 : aucun)", text: $keepAliveText, mono: true) }

    private var jumpField: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Rebond (ProxyJump)").font(.system(size: 12)).foregroundStyle(C.muted)
            Picker("Rebond", selection: $h.jumpHostId) {
                Text("Aucun").tag(String?.none)
                ForEach(app.store.hosts.filter { $0.id != h.id }) { o in Text(o.title).tag(String?.some(o.id)) }
            }
            .labelsHidden()
            .lineLimit(1)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }

    private var themeField: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Thème et police du terminal").font(.system(size: 12)).foregroundStyle(C.muted)
            Picker("Thème", selection: Binding(get: { "\(h.theme)/\(Int(h.fontSize))" }, set: { v in
                let p = v.split(separator: "/")
                h.theme = String(p[0]); h.fontSize = Double(p[1]) ?? 13
            })) {
                ForEach(["night", "light"], id: \.self) { t in
                    ForEach([12, 13, 14, 16], id: \.self) { s in Text(L("\(t == "night" ? L("Nuit") : L("Clair")) · \(s) pt")).tag("\(t)/\(s)") }
                }
            }
            .labelsHidden()
            .lineLimit(1)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }

    private var authBox: some View {
        Panel(padding: 16, color: C.panel) {
            VStack(alignment: .leading, spacing: 14) {
                Text("Authentification").font(.system(size: 14, weight: .semibold))
                Picker("Authentification", selection: Binding(get: { h.auth }, set: { v in
                    h.auth = v
                    secret = savedSecrets[v == "password"] ?? ""
                })) {
                    Text("Par défaut").tag("inherit")
                    Text("Clé SSH").tag("key")
                    Text("Mot de passe").tag("password")
                    Text("Clés standard").tag("default")
                }
                .pickerStyle(.segmented)
                .labelsHidden()
                Group {
                    switch h.auth {
                    case "key":
                        VStack(alignment: .leading, spacing: 10) {
                            KeyPathField(label: "Clé privée", path: $h.keyPath, importing: $importing)
                            LabeledField(label: "Passphrase (gardée dans le \(Secrets.storeName) ; vide : demandée si la clé en a une)",
                                         text: $secret, secure: true)
                            publicKeyRow
                        }
                    case "password":
                        LabeledField(label: "Mot de passe (gardé dans le \(Secrets.storeName) ; vide : demandé à chaque connexion)",
                                     text: $secret, secure: true)
                            .frame(maxWidth: 420)
                    case "inherit":
                        Text("Authentification par défaut, réglée dans Réglages : \(defaultAuthText).")
                            .font(.system(size: 13)).foregroundStyle(C.text2)
                    default:
                        Text("L’app cherche une clé SSH nommée id_ed25519, id_ecdsa ou id_rsa dans \(Paths.sshDirShown).").font(.system(size: 13)).foregroundStyle(C.text2)
                    }
                }
                .transition(.opacity.combined(with: .move(edge: .top)))
            }
        }
    }

    private var defaultAuthText: String {
        let s = app.settings
        return s.defaultAuth == "key" ? L("clé \(Paths.shown(s.defaultKeyPath))") : L("clés standard (id_ed25519, id_ecdsa, id_rsa)")
    }

    private var publicKeyRow: some View {
        HStack(spacing: 8) {
            Text(publicKey.map(shortKey) ?? L("pas de clé publique")).font(.mono(12)).foregroundStyle(C.text2).lineLimit(1)
            if let pk = publicKey {
                Button("Copier la clé publique") { copyToClipboard(pk); app.showToast(L("Clé publique copiée")) }
                    .buttonStyle(OutlineButtonStyle(small: true))
            }
            GenerateKeyButton(path: h.keyPath, passphrase: secret) { stored in
                h.keyPath = stored
                publicKey = AppState.publicKey(stored)
            }
        }
    }

    private var fingerprintRow: some View {
        HStack(spacing: 10) {
            Text("Empreinte du serveur :").font(.system(size: 12)).foregroundStyle(C.muted)
            Text(saved.fingerprint ?? L("enregistrée à la première connexion")).font(.mono(12))
                .foregroundStyle(saved.fingerprint == nil ? C.muted : C.greenText).lineLimit(1).textSelection(.enabled)
            if let d = saved.fingerprintDate { Text("· vue le \(d)").font(.system(size: 12)).foregroundStyle(C.muted) }
            if saved.fingerprint != nil {
                Button("Oublier") {
                    var s = saved
                    s.fingerprint = nil; s.fingerprintDate = nil
                    h.fingerprint = nil; h.fingerprintDate = nil
                    withAnimation(.smooth) { app.saveHost(s) }
                }
                .buttonStyle(OutlineButtonStyle(small: true))
            }
        }
    }

    private var forwardsBox: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text("Redirections de cet hôte (dans la session SSH)").font(.system(size: 14, weight: .semibold))
                Spacer()
                Button("+ Ajouter") { withAnimation(.smooth) { h.forwards.append(SshForward()) } }.buttonStyle(OutlineButtonStyle(small: true))
            }
            if h.forwards.isEmpty {
                Text("Aucune. Locale (-L) : un port de cet appareil vers une adresse vue du serveur ; distante (-R) : un port du serveur vers cet appareil.")
                    .font(.system(size: 12.5)).foregroundStyle(C.muted)
            }
            ForEach($h.forwards) { $f in
                ForwardRow(f: $f) { withAnimation(.smooth) { h.forwards.removeAll { $0.id == f.id } } }
                    .transition(.move(edge: .top).combined(with: .opacity))
            }
        }
    }

    private static let persistLabels: [(String, LocalizedStringKey)] = [("off", "Non"), ("auto", "Auto (tmux, screen ou zellij)"), ("tmux", "tmux"),
                                                                        ("screen", "screen"), ("zellij", "zellij")]

    private var persistence: some View {
        VStack(alignment: .leading, spacing: 8) {
            ViewThatFits(in: .horizontal) {
                HStack(alignment: .bottom, spacing: 14) { persistPicker; sessionField }
                VStack(spacing: 14) { persistPicker; sessionField }
            }
            let n = sanitizeSessionName(h.sessionName)
            let autoNote = h.persist == "auto" ? L("Auto prend le premier outil installé sur le serveur ; s’il n’y en a aucun, un shell normal.") + " " : ""
            Text(h.persist == "off"
                 ? L("Avec une session persistante, vos programmes continuent sur le serveur quand la connexion est perdue, et la session peut être reprise : l’application se reconnecte toute seule et vous retrouvez votre écran.")
                 : L("Chaque terminal vers cet hôte a sa propre session sur le serveur : « \(n)-1 », « \(n)-2 »… (le premier numéro libre), créée si elle n’existe pas (la commande au démarrage n’est lancée qu’à sa création). Connexion perdue : reconnexion automatique, jusqu’à 8 tentatives sur 4 minutes. Un terminal fermé laisse sa session sur le serveur : le prochain terminal la retrouve. \(autoNote)Pour quitter sans fermer la session : détacher (tmux : Ctrl-b d, screen : Ctrl-a d, zellij : Ctrl-o d)."))
                .font(.system(size: 12.5)).foregroundStyle(C.muted)
                .contentTransition(.opacity)
        }
    }

    private var persistPicker: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Session persistante sur le serveur").font(.system(size: 12)).foregroundStyle(C.muted)
            Picker("Session persistante", selection: $h.persist) {
                ForEach(Self.persistLabels, id: \.0) { Text($0.1).tag($0.0) }
            }
            .labelsHidden()
            .lineLimit(1)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }

    private var sessionField: some View {
        LabeledField(label: "Nom de la session", text: $h.sessionName, mono: true)
            .opacity(h.persist == "off" ? C.disabledOpacity : 1)
            .disabled(h.persist == "off")
    }

    private func importKey(_ url: URL) {
        let scoped = url.startAccessingSecurityScopedResource()
        defer { if scoped { url.stopAccessingSecurityScopedResource() } }
        #if os(macOS)
        let p = url.path
        let home = NSHomeDirectory()
        h.keyPath = p.hasPrefix(home + "/") ? "~" + p.dropFirst(home.count) : p
        #else
        guard let data = try? Data(contentsOf: url) else { app.showToast(L("Lecture impossible")); return }
        let dest = Paths.sshDir.appendingPathComponent(url.lastPathComponent)
        if !FileManager.default.fileExists(atPath: dest.path) {
            FileManager.default.createFile(atPath: dest.path, contents: data, attributes: [.posixPermissions: 0o600])
        }
        h.keyPath = "~/.ssh/" + url.lastPathComponent
        app.showToast(L("Clé importée : \(url.lastPathComponent)"))
        #endif
        publicKey = AppState.publicKey(h.keyPath)
    }
}

func shortKey(_ k: String) -> String {
    let p = k.split(separator: " ").map(String.init)
    guard p.count >= 2, p[1].count >= 24 else { return k }
    return "\(p[0]) \(p[1].prefix(12))…\(p[1].suffix(8))" + (p.count > 2 ? " " + p[2...].joined(separator: " ") : "")
}

/// A private key path: typed, chosen among the keys of the SSH folder, or imported (Files on iOS).
struct KeyPathField: View {
    var label: LocalizedStringKey
    @Binding var path: String
    @Binding var importing: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(label).font(.system(size: 12)).foregroundStyle(C.muted)
            HStack(spacing: 6) {
                FieldBox(text: $path, mono: true, missing: path.trimmed.isEmpty)
                Menu {
                    let keys = sshKeyFiles()
                    ForEach(keys, id: \.self) { k in Button(Paths.shown(k)) { path = k } }
                    if keys.isEmpty { Text("Aucune clé dans le dossier ssh") }
                    Divider()
                    Button("Importer un fichier de clé…", systemImage: "square.and.arrow.down") { importing = true }
                } label: {
                    Image(systemName: "key.horizontal").frame(width: 34, height: 34)
                        .overlay(RoundedRectangle(cornerRadius: 8).strokeBorder(C.border2))
                }
                .menuStyle(.borderlessButton).menuIndicator(.hidden).fixedSize()
            }
        }
    }
}

/// A forwarding: type, listening port → destination host and port, each checked.
private struct ForwardRow: View {
    @Binding var f: SshForward
    var remove: () -> Void
    @State private var listen = ""
    @State private var target = ""
    @State private var targetPort = ""

    var body: some View {
        // The ideal widths are fixed: the choice depends on the room available, never on the text typed (a switch would lose the focus).
        ViewThatFits(in: .horizontal) {
            HStack(spacing: 8) {
                typePicker.frame(width: 130)
                listenField.frame(minWidth: 70, idealWidth: 70)
                Text("→").foregroundStyle(C.dim)
                targetField.frame(minWidth: 120, idealWidth: 120)
                targetPortField.frame(minWidth: 70, idealWidth: 70)
                removeButton
            }
            // iPhone in portrait: two lines
            VStack(spacing: 8) {
                HStack(spacing: 8) {
                    typePicker.fixedSize()
                    listenField
                    removeButton.padding(.leading, 4)
                }
                HStack(spacing: 8) {
                    Text("→").foregroundStyle(C.dim)
                    targetField
                    targetPortField.frame(width: 92)
                }
            }
            .padding(10)
            .overlay(RoundedRectangle(cornerRadius: 10, style: .continuous).strokeBorder(C.border))
        }
        .onAppear {
            listen = f.listenPort == 0 ? "" : "\(f.listenPort)"
            target = f.targetHost
            targetPort = f.targetPort == 0 ? "" : "\(f.targetPort)"
        }
        .onChange(of: listen) { _, v in f.listenPort = Int(v.trimmed) ?? 0 }
        .onChange(of: target) { _, v in f.targetHost = v.trimmed }
        .onChange(of: targetPort) { _, v in f.targetPort = Int(v.trimmed) ?? 0 }
    }

    private var typePicker: some View {
        Picker("Type", selection: $f.type) {
            Text("Locale -L").tag("L")
            Text("Distante -R").tag("R")
        }
        .labelsHidden()
    }

    private var listenField: some View {
        FieldBox(text: $listen, hint: "port", mono: true, missing: !SshForward.validPort(f.listenPort), problem: "Port de 1 à 65535")
    }

    private var targetField: some View {
        FieldBox(text: $target, hint: "hôte de destination", mono: true, missing: !SshForward.validHost(f.targetHost),
                 problem: f.targetHost.trimmed.isEmpty ? "Obligatoire" : "L’hôte seul : le port va dans le champ de droite")
    }

    private var targetPortField: some View {
        FieldBox(text: $targetPort, hint: "port", mono: true, missing: !SshForward.validPort(f.targetPort), problem: "Port de 1 à 65535")
    }

    private var removeButton: some View {
        Button(action: remove) { Image(systemName: "xmark") }.buttonStyle(.plain).foregroundStyle(C.muted).help("Supprimer la redirection")
    }
}
