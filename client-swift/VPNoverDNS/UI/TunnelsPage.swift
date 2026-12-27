import SwiftUI

struct TunnelsPage: View {
    @Environment(AppState.self) private var app
    @State private var editing: TunnelDef?
    @State private var creating = false
    @State private var deleting: TunnelDef?

    var body: some View {
        let refused = app.allowedPorts.isEmpty ? [] : app.store.tunnels.filter { !app.allowedPorts.contains($0.port) }
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                ViewThatFits(in: .horizontal) {
                    HStack(alignment: .top, spacing: 16) { intro; Spacer(); newButton }
                    VStack(alignment: .leading, spacing: 12) { intro; newButton }
                }
                if app.store.tunnels.isEmpty {
                    Panel {
                        Text("Aucun tunnel. Exemple : port local 2222 vers mon-serveur.example.com:22.").foregroundStyle(C.muted)
                    }
                }
                ForEach(app.store.tunnels) { t in
                    card(t).transition(.asymmetric(insertion: .move(edge: .top).combined(with: .opacity), removal: .scale.combined(with: .opacity)))
                }
                ForEach(refused) { t in
                    Banner(text: "« \(t.name) » : votre compte n’autorise que les ports \(app.allowedPorts.map(String.init).joined(separator: ", ")) (le port \(t.port) sera refusé). Les ports se règlent sur le portail.")
                }
            }
            .padding(24)
            .animation(.smooth, value: app.store.tunnels.map(\.id))
        }
        #if DEBUG
        .task { if DebugHooks.env["VOD_NEW_TUNNEL"] == "1" { creating = true } }
        #endif
        .sheet(item: $editing) { t in TunnelEditor(tunnel: t, isNew: false) { app.saveTunnel($0, previous: t) } }
        .sheet(isPresented: $creating) { TunnelEditor(tunnel: TunnelDef(localPort: 0), isNew: true) { app.saveTunnel($0, previous: nil) } }
        .confirmationDialog("Supprimer le tunnel ?", isPresented: Binding(get: { deleting != nil }, set: { if !$0 { deleting = nil } }),
                            titleVisibility: .visible) {
            Button("Supprimer", role: .destructive) {
                if let t = deleting { withAnimation(.smooth) { app.deleteTunnel(t) } }
                deleting = nil
            }
        } message: { Text("« \(deleting?.name ?? "") » ne sera plus en écoute.") }
    }

    private var intro: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("Tunnels permanents").font(.system(size: 20, weight: .semibold))
            Text("Les tunnels « au démarrage » écoutent dès le lancement de l’application. La session DNS n’est ouverte qu’à la première connexion locale, puis refermée après quelques minutes sans connexion.")
                .font(.system(size: 13)).foregroundStyle(C.muted)
        }
    }

    private var newButton: some View {
        Button("+ Nouveau tunnel") { creating = true }.buttonStyle(AccentButtonStyle())
    }

    private func source(_ t: TunnelDef) -> some View {
        Text(verbatim: "\(t.bindAddress):\(t.localPort)").font(.mono(13)).lineLimit(1).minimumScaleFactor(0.8)
    }

    private func destination(_ t: TunnelDef) -> some View {
        HStack(spacing: 6) {
            Text("→").foregroundStyle(C.dim)
            Text(verbatim: "\(t.host):\(t.port)").font(.mono(13)).foregroundStyle(C.text2).lineLimit(1).truncationMode(.middle)
        }
    }

    private func card(_ t: TunnelDef) -> some View {
        let st = app.tunnelStatus[t.id]
        let fs = app.forwardStats[t.label]
        let (dot, state): (Color, String) = {
            if !t.autoStart { return (C.dim, L("arrêté")) }
            if let e = st?.error { return (C.red, e.contains("in use") || e.contains("utilis") ? L("port local occupé") : L("erreur")) }
            if st?.listening == true, let fs, fs.active > 0 {
                let left = app.anonymousLeft(app.oldestStream(fs.target)).map { L(" · coupure \(mmss($0))") } ?? ""
                return (C.green, L("\(Int(fs.active)) connexions") + left)
            }
            if st?.listening == true { return (C.blue, L("en écoute")) }
            return (C.dim, "…")
        }()
        return Panel {
            HStack(alignment: .center, spacing: 14) {
                VStack(alignment: .leading, spacing: 6) {
                    Text(t.name).font(.system(size: 14, weight: .semibold))
                    ViewThatFits(in: .horizontal) {
                        HStack(spacing: 6) { source(t); destination(t) }
                        VStack(alignment: .leading, spacing: 2) { source(t); destination(t) } // iPhone in portrait
                    }
                    HStack(spacing: 8) {
                        Dot(color: dot)
                        Text(state).font(.system(size: 13)).foregroundStyle(dot == C.red ? C.redText : C.text2)
                            .contentTransition(.numericText())
                        if let fs {
                            Text("↓ \(fmtBytes(fs.bytesDown))  ↑ \(fmtBytes(fs.bytesUp))").font(.mono(12.5)).foregroundStyle(C.muted)
                                .contentTransition(.numericText())
                        }
                    }
                    .help(st?.error ?? (app.anonymousSession ? app.anonymousLimitText : ""))
                    .animation(.smooth, value: state)
                }
                Spacer()
                VStack(alignment: .trailing, spacing: 8) {
                    Toggle("Au démarrage", isOn: Binding(get: { t.autoStart }, set: { v in withAnimation(.smooth) { app.toggleTunnel(t, v) } }))
                        .toggleStyle(.switch).font(.system(size: 12)).foregroundStyle(C.muted)
                    HStack(spacing: 12) {
                        Button { editing = t } label: { Image(systemName: "pencil") }.buttonStyle(.plain).foregroundStyle(C.muted).help("Modifier")
                        Button { deleting = t } label: { Image(systemName: "trash") }.buttonStyle(.plain).foregroundStyle(C.muted).help("Supprimer")
                    }
                }
            }
        }
    }
}

private struct TunnelEditor: View {
    @Environment(\.dismiss) private var dismiss
    let tunnel: TunnelDef
    let isNew: Bool
    var onSave: (TunnelDef) -> Void
    @State private var name = ""
    @State private var bind = ""
    @State private var local = ""
    @State private var host = ""
    @State private var port = ""
    @State private var auto = true
    @State private var error: String?

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text(isNew ? "Nouveau tunnel" : "Modifier le tunnel").font(.system(size: 18, weight: .semibold))
            LabeledField(label: "Nom", text: $name, hint: "SSH maison")
            HStack(spacing: 12) {
                LabeledField(label: "Adresse d’écoute", text: $bind, mono: true)
                LabeledField(label: "Port local", text: $local, hint: "2222", mono: true).frame(width: 120)
            }
            Text("127.0.0.1 : cet appareil seulement ; 0.0.0.0 : tout le réseau local.").font(.system(size: 12)).foregroundStyle(C.muted)
            HStack(spacing: 12) {
                LabeledField(label: "Destination (nom ou adresse)", text: $host, hint: "serveur.example.com", mono: true)
                LabeledField(label: "Port", text: $port, mono: true).frame(width: 100)
            }
            Toggle("Écouter au démarrage de l’application", isOn: $auto).toggleStyle(.switch)
            if let error {
                Text(error).font(.system(size: 13)).foregroundStyle(C.redText).transition(.move(edge: .top).combined(with: .opacity))
            }
            HStack {
                Spacer()
                Button("Annuler") { dismiss() }.buttonStyle(OutlineButtonStyle())
                Button("Enregistrer", action: save).buttonStyle(AccentButtonStyle()).keyboardShortcut(.defaultAction)
            }
        }
        .padding(24)
        #if os(macOS)
        .frame(minWidth: 420, idealWidth: 540)
        #else
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        #endif
        .background(C.card2)
        .animation(.smooth, value: error)
        .onAppear {
            name = tunnel.name
            bind = tunnel.bindAddress
            local = isNew ? "" : "\(tunnel.localPort)"
            host = tunnel.host
            port = "\(tunnel.port)"
            auto = tunnel.autoStart
        }
    }

    private func save() {
        guard !name.trimmed.isEmpty, !host.trimmed.isEmpty else { error = L("Nom et destination obligatoires"); return }
        guard let lp = Int(local.trimmed), (1...65535).contains(lp), let rp = Int(port.trimmed), (1...65535).contains(rp) else {
            error = L("Ports entre 1 et 65535")
            return
        }
        onSave(TunnelDef(id: tunnel.id, name: name.trimmed, bindAddress: bind.trimmed.isEmpty ? "127.0.0.1" : bind.trimmed, localPort: lp,
                         host: host.trimmed, port: rp, autoStart: auto))
        dismiss()
    }
}

struct LogPage: View {
    @Environment(AppState.self) private var app

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text("Journal").font(.system(size: 18, weight: .semibold))
                Spacer()
                Button("Copier pour le support") {
                    copyToClipboard(app.logs.map { "\($0.time.ISO8601Format()) \($0.message)" }.joined(separator: "\n"))
                    app.showToast(L("Journal copié"))
                }
                .buttonStyle(OutlineButtonStyle(small: true))
            }
            ScrollView {
                LazyVStack(alignment: .leading, spacing: 4) {
                    ForEach(app.logs.reversed()) { l in
                        HStack(alignment: .top, spacing: 14) {
                            Text(l.time.formatted(.dateTime.hour(.twoDigits(amPM: .omitted)).minute(.twoDigits).second(.twoDigits)))
                                .font(.mono(12.5)).foregroundStyle(C.dim)
                            Text(l.message).font(.mono(12.5)).foregroundStyle(color(l.kind)).textSelection(.enabled)
                            Spacer(minLength: 0)
                        }
                        .transition(.move(edge: .top).combined(with: .opacity))
                    }
                }
                .padding(.horizontal, 16).padding(.vertical, 12)
                .animation(.smooth, value: app.logs.count)
            }
            .background(C.terminal, in: RoundedRectangle(cornerRadius: 12, style: .continuous))
            .overlay(RoundedRectangle(cornerRadius: 12, style: .continuous).strokeBorder(C.border))
        }
        .padding(16)
    }

    private func color(_ k: LogKind) -> Color {
        switch k {
        case .info: C.text2
        case .ok: C.greenText
        case .warn: C.warnText
        case .error: C.redText
        }
    }
}
