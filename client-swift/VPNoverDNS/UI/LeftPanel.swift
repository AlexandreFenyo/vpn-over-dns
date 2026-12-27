import SwiftUI

/// The instrument panel: session state and its button, direct mode, speedometer, rate graph, metrics, tunnels, quota.
struct LeftPanel: View {
    @Environment(AppState.self) private var app
    @Namespace private var ns

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            VStack(alignment: .leading, spacing: 8) {
                stateRow
                directSwitch
            }
            VStack(spacing: 0) {
                SpeedGauge(down: app.downRate, up: app.upRate)
                    .frame(maxWidth: .infinity)
                HStack(spacing: 12) {
                    legend(C.accent, "réception", app.downRate)
                    legend(C.blue, "émission", app.upRate)
                }
                .padding(.horizontal, 12)
            }
            .padding(EdgeInsets(top: 8, leading: 8, bottom: 16, trailing: 8))
            .background(RadialGradient(colors: [Color(hex: 0x161C28), Color(hex: 0x10141C)], center: UnitPoint(x: 0.5, y: 0.55),
                                       startRadius: 10, endRadius: 260),
                        in: RoundedRectangle(cornerRadius: 20, style: .continuous))
            .overlay(RoundedRectangle(cornerRadius: 20, style: .continuous).strokeBorder(C.border))
            Panel(padding: 12) {
                Sparkline(history: app.history(app.historyWindow)) { windowMenu }
            }
            metrics
            tunnels
            if app.quotaLimit != nil { quota.transition(.move(edge: .bottom).combined(with: .opacity)) }
        }
        .animation(.smooth, value: app.quotaLimit != nil)
    }

    private func legend(_ c: Color, _ label: LocalizedStringKey, _ v: Double) -> some View {
        HStack(spacing: 8) {
            RoundedRectangle(cornerRadius: 2).fill(c).frame(width: 10, height: 10)
            Text(label).font(.system(size: 12)).foregroundStyle(C.muted)
            Text("\(fmtRate(v)) kbit/s").font(.mono(13)).contentTransition(.numericText(value: v)).animation(.snappy, value: fmtRate(v))
        }
        .lineLimit(1).minimumScaleFactor(0.7)
        .frame(maxWidth: .infinity)
    }

    // MARK: state

    private var stateRow: some View {
        let left = app.anonymousLeft(app.oldestAnyStream)
        let ending = left != nil && left! <= 20
        let (bg, border, dot, title, sub): (Color, Color, Color, String, String) = {
            switch app.session {
            case .open where app.anonymousSession:
                return (ending ? C.warnBg : C.greenBg, ending ? C.warnBorder : C.greenBorder, ending ? C.accent : C.green, L("Connecté"),
                        left == nil ? L("anonyme · \(app.anonymousConnectionSeconds) s par connexion") : L("anonyme · coupure \(mmss(left!))"))
            case .open:
                return (C.greenBg, C.greenBorder, C.green, L("Connecté"),
                        L("session \(app.sessionId.map(String.init) ?? "") · \(fmtDuration(app.now.timeIntervalSince(app.sessionStart ?? app.now)))"))
            case .connecting:
                return (Color(hex: 0x1A1712), C.warnBorder, C.accent, L("Connexion…"), L("sondage du résolveur"))
            case .idle where app.settings.direct:
                return (C.card, C.border, C.blue, L("SSH direct"), L("sans tunnel DNS · réseau routé"))
            case .idle:
                return (C.card, C.border, C.dim, L("En veille"), L("session ouverte à la première connexion"))
            }
        }()
        return HStack(spacing: 10) {
            HStack(spacing: 8) {
                Dot(color: dot)
                    .overlay {
                        if app.session == .connecting {
                            Circle().stroke(C.accent, lineWidth: 1.5).scaleEffect(2.2).opacity(0)
                                .animation(.easeOut(duration: 1.1).repeatForever(autoreverses: false), value: app.session)
                        }
                    }
                Text(title)
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(ending ? C.warnText : (app.session == .open ? C.greenText : C.text))
                    .contentTransition(.interpolate)
                Text(sub).font(.system(size: 12)).foregroundStyle(C.muted).lineLimit(1).truncationMode(.tail)
                    .contentTransition(.interpolate)
            }
            .padding(.horizontal, 12).padding(.vertical, 7)
            .background(bg, in: Capsule())
            .overlay(Capsule().strokeBorder(border))
            .frame(maxWidth: .infinity, alignment: .leading)
            sessionButton
        }
        .animation(.spring(response: 0.45, dampingFraction: 0.82), value: app.session)
        .animation(.smooth, value: app.settings.direct)
    }

    /// One button that turns from Connecter into Déconnecter (and back): its label, colors and width morph.
    private var sessionButton: some View {
        let idle = app.session == .idle
        return Button {
            idle ? app.connectNow() : app.disconnect()
        } label: {
            Text(idle ? "Connecter" : "Déconnecter")
                .font(.system(size: 12.5, weight: idle ? .medium : .semibold))
                .foregroundStyle(idle ? C.text2 : Color(hex: 0xFFB585))
                .contentTransition(.interpolate)
                .padding(.horizontal, 11)
                .frame(height: 30)
                .background(idle ? C.card2 : C.warnBg, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
                .overlay(RoundedRectangle(cornerRadius: 8, style: .continuous).strokeBorder(idle ? C.border2 : C.warnBorder))
        }
        .buttonStyle(AsIsButtonStyle())
        .disabled(idle && (!app.hasCredentials || app.settings.direct))
        .opacity(idle && (!app.hasCredentials || app.settings.direct) ? C.disabledOpacity : 1)
    }

    private var directSwitch: some View {
        let idle = app.session == .idle
        return Toggle(isOn: Binding(get: { app.settings.direct }, set: { v in withAnimation(.smooth) { app.setDirect(v) } })) {
            Text("SSH direct, sans DNS (réseau routé)").font(.system(size: 12.5)).foregroundStyle(idle ? C.text2 : C.dim)
        }
        .toggleStyle(.switch)
        .controlSize(.small)
        .disabled(!idle)
        .help(idle ? "Quand le réseau est routé vers Internet : les nouveaux terminaux SSH se connectent directement aux hôtes, sans passer par le DNS (bien plus rapide). Les tunnels de l’onglet Tunnels passent toujours par le DNS."
            : "Déconnectez d’abord la session DNS pour passer en SSH direct")
    }

    private var windowMenu: some View {
        Menu {
            ForEach(HistoryWindow.allCases) { w in
                Button(w.label) { withAnimation(.smooth) { app.historyWindow = w } }
            }
        } label: {
            Text(app.historyWindow.label).font(.system(size: 12)).foregroundStyle(C.text2)
        }
        .menuStyle(.borderlessButton)
        .menuIndicator(.visible)
        .fixedSize()
    }

    // MARK: metrics

    private var metrics: some View {
        let open = app.session == .open
        let m: [(String, LocalizedStringKey, String)] = [
            ("rtt", "Aller-retour", app.srttMs > 0 ? "\(app.srttMs) ms" : "—"),
            ("loss", "Pertes", open ? "\(dec(app.lossPercent, 1)) %" : "—"),
            ("qps", "Requêtes/s", open ? String(Int(app.queriesPerSecond.rounded())) : "—"),
            ("inflight", "En vol", open ? "\(app.inFlight) / \(app.settings.parallel)" : "—"),
            ("encoding", "Encodage", app.encoding.isEmpty ? "—" : app.encoding),
            ("resolver", "Résolveur", app.resolverInUse.isEmpty ? (app.settings.resolver.isEmpty ? L("système") : app.settings.resolver) : app.resolverInUse),
        ]
        return LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 8), count: 3), spacing: 8) {
            ForEach(m, id: \.0) { id, label, value in
                tile(id, label, value)
            }
        }
    }

    @ViewBuilder
    private func tile(_ id: String, _ label: LocalizedStringKey, _ value: String) -> some View {
        let t = VStack(alignment: .leading, spacing: 3) {
            HStack(spacing: 4) {
                Text(label).textCase(.uppercase).font(.system(size: 10.5)).tracking(latinScript ? 0.8 : 0).foregroundStyle(C.muted)
                if id == "encoding" { Image(systemName: "info.circle").font(.system(size: 10)).foregroundStyle(C.dim) }
            }
            .lineLimit(1).minimumScaleFactor(0.7)
            Text(value).font(.mono(14.5, .medium)).lineLimit(1).minimumScaleFactor(0.5)
                .contentTransition(.numericText())
                .animation(.snappy, value: value)
        }
        .padding(.horizontal, 12).padding(.vertical, 9)
        .frame(maxWidth: .infinity, minHeight: 58, alignment: .leading)
        .background(C.card, in: RoundedRectangle(cornerRadius: 12, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: 12, style: .continuous).strokeBorder(C.border))
        if id == "encoding" {
            EncodingHelpButton(current: app.encoding) { t }
        } else {
            t
        }
    }

    // MARK: tunnels

    private var tunnels: some View {
        let listening = app.store.tunnels.filter { app.tunnelStatus[$0.id]?.listening ?? false }
        let active = listening.reduce(0) { $0 + Int(app.forwardStats[$1.label]?.active ?? 0) }
        return Panel {
            VStack(alignment: .leading, spacing: 10) {
                HStack {
                    Text("Tunnels").font(.system(size: 13, weight: .semibold))
                    Spacer()
                    Text("\(listening.count) en écoute · \(L("\(active) connexions"))")
                        .font(.system(size: 12)).foregroundStyle(C.muted).contentTransition(.numericText())
                }
                if listening.isEmpty {
                    Text("Aucun tunnel en écoute").font(.system(size: 12.5)).foregroundStyle(C.dim)
                }
                ForEach(listening) { t in
                    let n = Int(app.forwardStats[t.label]?.active ?? 0)
                    HStack(spacing: 8) {
                        Dot(color: n > 0 ? C.green : C.blue).animation(.smooth, value: n)
                        Text(verbatim: ":\(app.tunnelStatus[t.id]?.localPort ?? 0)").font(.mono(13))
                        Text("→").foregroundStyle(C.dim)
                        Text(verbatim: "\(t.host):\(t.port)").font(.system(size: 13)).foregroundStyle(C.text2).lineLimit(1)
                        Spacer()
                        Text(n == 0 ? L("en écoute") : L("\(n) connexions")).font(.system(size: 12)).foregroundStyle(C.muted)
                            .contentTransition(.numericText())
                    }
                    .transition(.move(edge: .top).combined(with: .opacity))
                }
            }
            .animation(.smooth, value: listening.map(\.id))
        }
    }

    private var quota: some View {
        let used = Double(app.quotaUsed ?? 0), limit = Double(app.quotaLimit ?? 1)
        let frac = limit <= 0 ? 1 : min(1, max(0, used / limit))
        return VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text("Trafic du mois").font(.system(size: 12)).foregroundStyle(C.muted)
                Spacer()
                Text("\(fmtBytes(UInt64(used))) / \(fmtBytes(UInt64(limit)))").font(.mono(12))
            }
            ProgressView(value: frac).tint(frac >= 0.9 ? C.red : C.blue).animation(.smooth, value: frac)
            Text("réception + émission dans le tunnel · remis à zéro le 1er du mois").font(.system(size: 11)).foregroundStyle(C.muted)
        }
    }
}
