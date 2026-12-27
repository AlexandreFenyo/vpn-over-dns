import SwiftTerm
import SwiftUI

/// The terminal view of a session (SwiftTerm), kept by the session: switching tabs moves the same view.
#if os(macOS)
struct TermHost: NSViewRepresentable {
    let term: SshTerminal
    func makeNSView(context: Context) -> NSView {
        let c = NSView()
        attach(c)
        return c
    }
    func updateNSView(_ c: NSView, context: Context) {
        if term.view.superview !== c { attach(c) }
        term.applyAppearance()
    }
    private func attach(_ c: NSView) {
        let v = term.view
        v.removeFromSuperview()
        v.frame = c.bounds
        v.autoresizingMask = [.width, .height]
        c.addSubview(v)
        DispatchQueue.main.async { v.window?.makeFirstResponder(v) }
    }
}
#else
struct TermHost: UIViewRepresentable {
    let term: SshTerminal
    func makeUIView(context: Context) -> UIView {
        let c = UIView()
        attach(c)
        return c
    }
    func updateUIView(_ c: UIView, context: Context) {
        if term.view.superview !== c { attach(c) }
        term.applyAppearance()
    }
    private func attach(_ c: UIView) {
        let v = term.view
        v.removeFromSuperview()
        v.frame = c.bounds
        v.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        c.addSubview(v)
    }
}
#endif

struct TerminalPage: View {
    @Environment(AppState.self) private var app
    @Namespace private var ns
    @State private var ending: SshTerminal?

    var body: some View {
        Group {
            if let cur = app.currentTerm {
                VStack(alignment: .leading, spacing: 10) {
                    header(cur)
                    ZStack {
                        TermHost(term: cur)
                            .id(cur.id)
                            .transition(.opacity)
                        if cur.state == .detached {
                            resumeCard(cur).transition(.scale(scale: 0.92).combined(with: .opacity))
                        }
                    }
                    .padding(EdgeInsets(top: 10, leading: 12, bottom: 6, trailing: 6))
                    .background(cur.host.theme == "light" ? SwiftUI.Color(white: 0.98) : C.terminal, in: RoundedRectangle(cornerRadius: 12, style: .continuous))
                    .overlay(RoundedRectangle(cornerRadius: 12, style: .continuous).strokeBorder(C.border))
                    .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                    .animation(.smooth(duration: 0.35), value: cur.state)
                    #if os(iOS)
                    .overlay(alignment: .topTrailing) { zoomButton(cur) }
                    .animation(.snappy, value: cur.zoom != 1)
                    #endif
                }
                .padding(12)
            } else {
                empty.transition(.opacity)
            }
        }
        .animation(.smooth, value: app.terminals.count)
        .alert("Terminer la session « \(ending?.sessionLabel ?? "") » ?", isPresented: Binding(get: { ending != nil }, set: { if !$0 { ending = nil } })) {
            Button("Annuler", role: .cancel) { ending = nil }
            Button("Terminer", role: .destructive) {
                if let t = ending { Task { await t.endPersistentSession() } }
                ending = nil
            }
        } message: {
            if let t = ending {
                Text(verbatim: L("Les programmes qui tournent dans cette session sur \(t.host.title) seront arrêtés.")
                    + (t.connected ? "" : "\n\n" + L("L’onglet n’est pas connecté : une connexion sera rouverte pour cela (mot de passe ou passphrase demandés s’ils ne sont pas enregistrés). Si elle échoue, l’onglet est fermé quand même et la session peut rester sur le serveur.")))
            }
        }
    }

    /// Shown when the terminal is pinched away from 100 %: its scale, and a tap goes back to 100 %.
    @ViewBuilder
    private func zoomButton(_ cur: SshTerminal) -> some View {
        if cur.zoom != 1 {
            Button { withAnimation(.smooth) { cur.setZoom(1) } } label: {
                HStack(spacing: 5) {
                    Image(systemName: "arrow.uturn.backward").font(.system(size: 11, weight: .semibold))
                    Text("\(cur.zoomPercent) %").font(.mono(12.5, .semibold))
                        .contentTransition(.numericText(value: cur.zoom))
                        .animation(.snappy, value: cur.zoomPercent)
                }
                .foregroundStyle(C.text)
                .padding(.horizontal, 10)
                .frame(height: 28)
                .background(.ultraThinMaterial, in: Capsule())
                .overlay(Capsule().strokeBorder(C.border2))
                .contentShape(Capsule())
            }
            .buttonStyle(.plain)
            .padding(8)
            .transition(.scale(scale: 0.6, anchor: .topTrailing).combined(with: .opacity))
            .accessibilityLabel("Texte à \(cur.zoomPercent) %, revenir à 100 %")
        }
    }

    // MARK: header: tabs, buttons, state

    private func header(_ cur: SshTerminal) -> some View {
        ViewThatFits(in: .horizontal) {
            HStack(alignment: .top, spacing: 12) {
                tabStrip
                Divider().frame(height: 34)
                stateColumn(cur).frame(maxWidth: 340, alignment: .trailing)
            }
            VStack(alignment: .leading, spacing: 8) {
                tabStrip
                stateColumn(cur).frame(maxWidth: .infinity, alignment: .leading)
            }
        }
    }

    private var tabStrip: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 4) {
                ForEach(Array(app.terminals.enumerated()), id: \.element.id) { i, t in
                    tab(t, selected: i == min(app.currentTerminal, app.terminals.count - 1), index: i)
                        .transition(.asymmetric(insertion: .scale(scale: 0.6).combined(with: .opacity), removal: .opacity))
                }
                if app.terminals.count > 1 { allMenu }
                newButton
            }
            .padding(.vertical, 1)
        }
    }

    private func tab(_ t: SshTerminal, selected: Bool, index: Int) -> some View {
        HStack(spacing: 8) {
            if t.state == .detached {
                Circle().strokeBorder(C.warnText, lineWidth: 1.3).frame(width: 7, height: 7)
            } else {
                Dot(color: t.state == .open ? C.green : t.state == .connecting ? C.accent : C.dim, size: 7)
            }
            Text(t.title)
                .font(.system(size: 13))
                .italic(t.state == .detached)
                .lineLimit(1)
                .frame(maxWidth: 180)
                .foregroundStyle(selected ? C.text : C.muted)
            closeControl(t)
        }
        .padding(.leading, 12).padding(.trailing, 4)
        .frame(height: 34)
        .background {
            if selected {
                RoundedRectangle(cornerRadius: 8, style: .continuous).fill(C.selected)
                    .overlay(RoundedRectangle(cornerRadius: 8, style: .continuous).strokeBorder(C.border2))
                    .matchedGeometryEffect(id: "selectedTab", in: ns)
            }
        }
        .contentShape(Rectangle())
        .onTapGesture { app.selectTerminal(index) }
        .draggable(t.id.uuidString)
        .dropDestination(for: String.self) { items, _ in
            guard let s = items.first, let from = app.terminals.firstIndex(where: { $0.id.uuidString == s }) else { return false }
            withAnimation(.snappy) { app.moveTerminal(from: from, to: index) }
            return true
        }
        .animation(.smooth, value: t.state)
    }

    @ViewBuilder
    private func closeControl(_ t: SshTerminal) -> some View {
        let cross = Image(systemName: "xmark").font(.system(size: 10, weight: .semibold)).foregroundStyle(C.muted)
            .frame(width: 20, height: 20).contentShape(Rectangle())
        if !t.persistent {
            Button { app.closeTerminal(t) } label: { cross }.buttonStyle(.plain).help("Fermer la session SSH")
        } else {
            Menu {
                if t.state != .detached {
                    Button("Détacher", systemImage: "pause.circle") { t.detach() }
                        .help("L’onglet reste ; la session continue sur le serveur et pourra être reprise")
                }
                Button("Terminer", systemImage: "stop.circle", role: .destructive) { ending = t }
                    .help("Arrête la session « \(t.sessionLabel) » sur le serveur et ferme l’onglet")
            } label: { cross }
                .menuStyle(.borderlessButton)
                .menuIndicator(.hidden)
                .fixedSize()
        }
    }

    private var allMenu: some View {
        Menu {
            ForEach(Array(app.terminals.enumerated()), id: \.element.id) { i, t in
                Button { app.selectTerminal(i) } label: {
                    Label(t.title, systemImage: t.state == .open ? "circle.fill" : "circle")
                }
            }
        } label: {
            HStack(spacing: 6) {
                Image(systemName: "list.bullet").font(.system(size: 13))
                Text("\(app.terminals.count)").font(.mono(12.5)).contentTransition(.numericText())
            }
            .foregroundStyle(C.text2)
            .padding(.horizontal, 10).frame(height: 34)
            .overlay(RoundedRectangle(cornerRadius: 8).strokeBorder(C.border2))
        }
        .menuStyle(.borderlessButton).menuIndicator(.hidden).fixedSize()
        .help("Tous les terminaux")
    }

    @ViewBuilder
    private var newButton: some View {
        let box = Image(systemName: "plus").font(.system(size: 15, weight: .medium)).foregroundStyle(C.muted)
            .frame(width: 34, height: 34).overlay(RoundedRectangle(cornerRadius: 8).strokeBorder(C.border2)).contentShape(Rectangle())
        let hosts = app.store.hosts
        if hosts.count == 1, let h = hosts.first {
            Button { app.openTerminal(h) } label: { box }
                .buttonStyle(AsIsButtonStyle())
                .disabled(!h.missing.isEmpty)
                .opacity(h.missing.isEmpty ? 1 : C.disabledOpacity)
                .help(h.missing.isEmpty ? "Nouveau terminal vers \(h.title)" : "À remplir dans Hôtes SSH : \(h.missing.joined(separator: ", "))")
        } else {
            Menu {
                ForEach(hosts) { h in
                    Button(h.missing.isEmpty ? h.title : L("\(h.title) (à compléter)")) { app.openTerminal(h) }.disabled(!h.missing.isEmpty)
                }
                if hosts.isEmpty { Text("Aucun hôte : ajoutez-en dans « Hôtes SSH »") }
            } label: { box }
                .menuStyle(.borderlessButton).menuIndicator(.hidden).fixedSize()
                .help("Nouveau terminal")
        }
    }

    private func stateColumn(_ cur: SshTerminal) -> some View {
        VStack(alignment: .trailing, spacing: 4) {
            HStack(spacing: 6) {
                if cur.state == .detached {
                    Button { Task { await cur.reconnect() } } label: { Label("Reprendre", systemImage: "play.fill") }
                        .buttonStyle(AccentButtonStyle())
                        .transition(.scale.combined(with: .opacity))
                }
                if cur.state == .closed || cur.state == .failed {
                    Button { Task { await cur.reconnect() } } label: { Image(systemName: "arrow.clockwise") }
                        .buttonStyle(OutlineButtonStyle(small: true))
                        .help(cur.persistent ? "Se reconnecter et retrouver la session" : "Se reconnecter")
                        .transition(.scale.combined(with: .opacity))
                }
            }
            ForEach(Array(status(cur).enumerated()), id: \.offset) { _, line in
                Text(line.0).font(.system(size: 11.5)).foregroundStyle(line.1).multilineTextAlignment(.trailing)
                    .contentTransition(.numericText())
            }
        }
        .animation(.smooth, value: cur.state)
    }

    /// State of a terminal, as short lines (text, colour).
    private func status(_ t: SshTerminal) -> [(String, SwiftUI.Color)] {
        let left = t.anonymousSecondsLeft
        switch t.state {
        case .connecting:
            return [(app.settings.direct ? L("connexion directe…") : L("connexion par le tunnel DNS…"), C.muted)]
        case .open:
            let via = t.direct ? L("SSH direct, sans DNS") : L("via le tunnel DNS")
            var l = [(t.host.fingerprint != nil ? L("\(via) · empreinte vérifiée") : via, C.muted)]
            if t.persistent { l.append((L("session persistante « \(t.sessionLabel) »"), C.muted)) }
            if let left { l.append((L("connexion anonyme coupée dans \(mmss(left))"), left <= 20 ? C.accent : C.warnText)) }
            return l
        case .closed: return [(L("session terminée"), C.muted)]
        case .detached: return [(L("session « \(t.sessionLabel) » détachée"), C.warnText), (L("elle continue sur le serveur"), C.muted)]
        case .failed: return [(L("échec de la connexion"), C.redText)]
        }
    }

    private func resumeCard(_ t: SshTerminal) -> some View {
        VStack(spacing: 10) {
            Text("Session « \(t.sessionLabel) » détachée").font(.system(size: 15, weight: .semibold))
            Text("Elle continue sur \(t.host.title) et peut être reprise là où vous l’avez laissée.")
                .font(.system(size: 13)).foregroundStyle(C.text2).multilineTextAlignment(.center)
            Button("Reprendre la session") { Task { await t.reconnect() } }.buttonStyle(AccentButtonStyle())
        }
        .padding(20)
        .frame(maxWidth: 420)
        .background(C.card2.opacity(0.96), in: RoundedRectangle(cornerRadius: 14, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: 14, style: .continuous).strokeBorder(C.border2))
        .shadow(color: .black.opacity(0.6), radius: 24, y: 8)
        .padding()
    }

    private var empty: some View {
        VStack(spacing: 14) {
            Image(systemName: "terminal").font(.system(size: 40)).foregroundStyle(C.dim)
                .symbolEffect(.pulse, options: .repeating, isActive: app.store.hosts.isEmpty)
            Text("Aucune session SSH ouverte").font(.system(size: 16, weight: .semibold))
            Text(app.settings.direct ? "Choisissez un hôte : connexion SSH directe, sans le tunnel DNS."
                                     : "Choisissez un hôte : la connexion passe par le tunnel DNS.")
                .foregroundStyle(C.muted).contentTransition(.interpolate)
            FlowButtons(hosts: app.store.hosts) { app.openTerminal($0) }
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .animation(.smooth, value: app.settings.direct)
    }
}

/// The hosts as buttons, wrapped on several lines.
private struct FlowButtons: View {
    var hosts: [HostDef]
    var open: (HostDef) -> Void
    var body: some View {
        CenteredFlow(spacing: 8) {
            ForEach(hosts) { h in
                Button { open(h) } label: {
                    Label(h.title.isEmpty ? L("(sans nom)") : h.title, systemImage: "terminal").lineLimit(1)
                }
                .buttonStyle(OutlineButtonStyle())
                .disabled(!h.missing.isEmpty)
                .help(h.missing.isEmpty ? "" : "À remplir dans Hôtes SSH : \(h.missing.joined(separator: ", "))")
            }
        }
        .frame(maxWidth: 640)
    }
}

/// Lays its views out in rows, as many as fit in the width, each row centered.
private struct CenteredFlow: Layout {
    var spacing: CGFloat = 8

    private func rows(_ sizes: [CGSize], _ width: CGFloat) -> [[Int]] {
        var rows: [[Int]] = [[]]
        var x: CGFloat = 0
        for (i, s) in sizes.enumerated() {
            if !rows[rows.count - 1].isEmpty && x + spacing + s.width > width {
                rows.append([]); x = 0
            }
            x += (rows[rows.count - 1].isEmpty ? 0 : spacing) + s.width
            rows[rows.count - 1].append(i)
        }
        return rows
    }

    private func rowWidth(_ r: [Int], _ sizes: [CGSize]) -> CGFloat {
        var w: CGFloat = 0
        for i in r { w += sizes[i].width }
        return w + spacing * CGFloat(max(0, r.count - 1))
    }

    private func rowHeight(_ r: [Int], _ sizes: [CGSize]) -> CGFloat {
        var h: CGFloat = 0
        for i in r { h = max(h, sizes[i].height) }
        return h
    }

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let width = proposal.width ?? .infinity
        let sizes = subviews.map { $0.sizeThatFits(.unspecified) }
        var w: CGFloat = 0, h: CGFloat = 0
        let rs = rows(sizes, width)
        for r in rs {
            w = max(w, rowWidth(r, sizes))
            h += rowHeight(r, sizes)
        }
        h += spacing * CGFloat(max(0, rs.count - 1))
        return CGSize(width: min(w, width), height: h)
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let sizes = subviews.map { $0.sizeThatFits(.unspecified) }
        var y = bounds.minY
        for r in rows(sizes, bounds.width) {
            let rh = rowHeight(r, sizes)
            var x = bounds.minX + (bounds.width - rowWidth(r, sizes)) / 2
            for i in r {
                let s = sizes[i]
                subviews[i].place(at: CGPoint(x: x, y: y + (rh - s.height) / 2), proposal: ProposedViewSize(s))
                x += s.width + spacing
            }
            y += rh + spacing
        }
    }
}
