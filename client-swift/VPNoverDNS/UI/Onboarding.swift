import SwiftUI

/// First launch: account token or anonymous trial, and a test of the DNS path.
struct Onboarding: View {
    @Environment(AppState.self) private var app
    @State private var anonymous = false
    @State private var token = ""
    @State private var errorText: String?
    @State private var test: RttReport?
    @State private var testing = true
    @Namespace private var ns

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 22) {
                HStack(spacing: 12) {
                    Image(systemName: "gauge.with.dots.needle.67percent").font(.system(size: 34)).foregroundStyle(C.accent)
                        .symbolEffect(.bounce, value: testing)
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Bienvenue dans VPN-over-DNS").font(.system(size: 24, weight: .bold))
                        Text("Vos connexions TCP passent par le DNS, là où le reste est bloqué.").font(.system(size: 14)).foregroundStyle(C.muted)
                    }
                }
                ViewThatFits(in: .horizontal) {
                    HStack(spacing: 14) { choice(false); choice(true) }
                    VStack(spacing: 14) { choice(false); choice(true) }
                }
                Group {
                    if !anonymous {
                        VStack(alignment: .leading, spacing: 6) {
                            HStack(alignment: .bottom, spacing: 6) {
                                LabeledField(label: "Jeton d’API", text: $token, hint: "vod3_xxxxxxxx_…", mono: true)
                                Button("Coller") { if let s = clipboardText() { token = s.trimmed } }.buttonStyle(OutlineButtonStyle())
                            }
                            if let errorText { Text(errorText).font(.system(size: 13)).foregroundStyle(C.redText) }
                            Text("Pas encore de jeton ? Connectez-vous au portail https://www.vpnoverdns.com avec Google.")
                                .font(.system(size: 13)).foregroundStyle(C.muted)
                            Link(destination: portalURL) { Text("Se connecter ou créer un compte") }.buttonStyle(OutlineButtonStyle())
                        }
                        .transition(.asymmetric(insertion: .move(edge: .leading), removal: .move(edge: .trailing)).combined(with: .opacity))
                    } else {
                        Panel {
                            Text("L’essai anonyme ouvre une session de 2 minutes vers le port 22 de la machine de votre choix. Un compte gratuit lève ces limites.").font(.system(size: 13)).foregroundStyle(C.text2)
                        }
                        .transition(.asymmetric(insertion: .move(edge: .trailing), removal: .move(edge: .leading)).combined(with: .opacity))
                    }
                }
                pathTest
                HStack {
                    Spacer()
                    Button("Continuer", action: next).buttonStyle(AccentButtonStyle()).keyboardShortcut(.defaultAction)
                }
            }
            .padding(.horizontal, 40).padding(.vertical, 36)
            .frame(maxWidth: 760)
            .background(C.panel, in: RoundedRectangle(cornerRadius: 18, style: .continuous))
            .overlay(RoundedRectangle(cornerRadius: 18, style: .continuous).strokeBorder(C.border))
            .padding(20)
            .frame(maxWidth: .infinity)
            .animation(.spring(response: 0.45, dampingFraction: 0.85), value: anonymous)
            .animation(.smooth, value: errorText)
        }
        .task {
            let r = await measureResolver(resolver: nil, count: 10)
            withAnimation(.smooth) { test = r; testing = false }
        }
    }

    private func choice(_ anon: Bool) -> some View {
        let on = anonymous == anon
        return Button {
            anonymous = anon
        } label: {
            VStack(alignment: .leading, spacing: 8) {
                Text(anon ? "Essai anonyme" : "Avec mon compte").font(.system(size: 15, weight: .semibold)).foregroundStyle(C.bright)
                Text(anon ? "Sans compte : ssh (port 22) uniquement, session coupée au bout de 2 minutes."
                          : "Tous vos ports autorisés, sans limite de durée. Créez un jeton sur le portail, puis collez-le ici.")
                    .font(.system(size: 13)).foregroundStyle(Color(hex: 0xA4AEC2)).multilineTextAlignment(.leading)
            }
            .padding(18)
            .frame(maxWidth: .infinity, minHeight: 120, alignment: .topLeading)
            .background {
                RoundedRectangle(cornerRadius: 14, style: .continuous).fill(C.card)
                if on {
                    RoundedRectangle(cornerRadius: 14, style: .continuous).fill(Color(hex: 0x1A1712))
                        .overlay(RoundedRectangle(cornerRadius: 14, style: .continuous).strokeBorder(C.accent, lineWidth: 2))
                        .matchedGeometryEffect(id: "choice", in: ns)
                }
            }
            .overlay(RoundedRectangle(cornerRadius: 14, style: .continuous).strokeBorder(on ? .clear : C.border, lineWidth: 2))
        }
        .buttonStyle(.plain)
    }

    private var pathTest: some View {
        let ok = test != nil && test!.error == nil && test!.answered > 0
        return Panel {
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text("Test du chemin DNS").font(.system(size: 13, weight: .semibold))
                    Spacer()
                    Text(testing ? L("en cours…") : ok ? L("résolveur \(test!.resolver) · \(Int(test!.averageMs)) ms") : L("pas de réponse"))
                        .font(.system(size: 12)).foregroundStyle(testing ? C.muted : ok ? C.greenText : C.redText)
                        .contentTransition(.interpolate)
                }
                if testing {
                    ProgressView().progressViewStyle(.linear).tint(C.accent)
                } else {
                    ProgressView(value: 1).tint(ok ? C.green : C.red)
                }
                Text(testing ? "Quelques requêtes vers le serveur VPN-over-DNS à travers votre résolveur…"
                     : ok ? "Le serveur répond à travers votre résolveur."
                     : "Votre résolveur ne relaie pas les requêtes du tunnel : choisissez-en un autre dans les réglages.")
                    .font(.system(size: 12)).foregroundStyle(C.muted)
            }
        }
    }

    private func next() {
        if !anonymous {
            do { try checkToken(token: token.trimmed) } catch {
                errorText = L("Jeton invalide : il commence par vod3_ et vient du portail")
                return
            }
            app.setToken(token.trimmed)
        }
        app.settings.anonymous = anonymous
        withAnimation(.smooth(duration: 0.5)) { app.settings.onboarded = true }
        app.requestNotifications()
        app.applySettings()
    }
}
