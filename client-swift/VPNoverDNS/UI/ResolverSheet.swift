import SwiftUI

/// Shown when no session opens within a few seconds: tests the resolvers and lets the user pick another one.
struct ResolverSheet: View {
    @Environment(AppState.self) private var app
    @State private var results: [String: RttReport] = [:]

    private var choices: [(String, String)] {
        let cur = app.settings.resolver
        return SettingsPage.resolvers + (SettingsPage.known.contains(cur) ? [] : [(cur, "")])
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Label("Connexion DNS impossible", systemImage: "exclamationmark.triangle.fill")
                .font(.system(size: 17, weight: .semibold)).foregroundStyle(C.warnText)
            Text(L("\(name(app.settings.resolver)) ne répond pas. Choisissez un autre résolveur DNS : la connexion sera relancée aussitôt."))
                .font(.system(size: 13.5)).foregroundStyle(C.text2)
                .fixedSize(horizontal: false, vertical: true)
            ScrollView {
                VStack(spacing: 8) {
                    ForEach(choices, id: \.0) { ip, _ in row(ip) }
                }
            }
            HStack {
                Spacer()
                Button("Rester") { app.answerResolverOffer(nil) }.buttonStyle(OutlineButtonStyle())
            }
        }
        .padding(24)
        .frame(minWidth: 320, maxWidth: 520)
        .presentationBackground(C.card2)
        .presentationDetents([.medium, .large])
        .task { await measure() }
    }

    private func row(_ ip: String) -> some View {
        let on = ip == app.settings.resolver
        let r = results[ip]
        return Button { app.answerResolverOffer(ip) } label: {
            HStack(spacing: 10) {
                Image(systemName: on ? "largecircle.fill.circle" : "circle").foregroundStyle(on ? C.accent : C.muted)
                Text(name(ip)).font(.system(size: 14, weight: ip == best ? .semibold : .regular)).foregroundStyle(C.text)
                Spacer()
                if let r {
                    Text(works(r) ? "\(r.averageMs) ms" : L("ne répond pas correctement"))
                        .font(.system(size: 12.5)).foregroundStyle(works(r) ? C.greenText : C.redText)
                } else {
                    ProgressView().controlSize(.small)
                }
            }
            .padding(.horizontal, 12).frame(minHeight: 44)
            .background(ip == best ? C.greenBg : C.card, in: RoundedRectangle(cornerRadius: 10, style: .continuous))
            .overlay(RoundedRectangle(cornerRadius: 10, style: .continuous).strokeBorder(ip == best ? C.greenBorder : C.border2))
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }

    private func name(_ ip: String) -> String {
        if ip.isEmpty { return L("Système (\(systemResolver() ?? "?"))") }
        return SettingsPage.resolvers.first { $0.0 == ip }.map { "\($0.1) (\(ip))" } ?? ip
    }

    private func works(_ r: RttReport) -> Bool { r.error == nil && r.answered > 0 && r.answered * 2 >= r.sent }

    /// The fastest resolver that works, highlighted.
    private var best: String? {
        results.filter { works($0.value) }.min { $0.value.averageMs < $1.value.averageMs }?.key
    }

    private func measure() async {
        await withTaskGroup(of: (String, RttReport).self) { g in
            for (ip, _) in choices {
                g.addTask { (ip, await measureResolver(resolver: ip.isEmpty ? nil : ip, count: 6, timeoutMs: 3000)) }
            }
            for await (ip, rep) in g {
                withAnimation(.smooth) { results[ip] = rep }
            }
        }
    }
}
