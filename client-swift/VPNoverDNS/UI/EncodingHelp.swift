import SwiftUI

/// Wraps a view: tapping it (or resting the pointer on it) shows what the DNS encodings are, the one in use
/// (`current`, e.g. "txt-raw 1232") highlighted.
struct EncodingHelpButton<Label: View>: View {
    var current: String
    @ViewBuilder var label: Label
    @State private var shown = false
    @State private var hoverTask: Task<Void, Never>?

    var body: some View {
        label
            .contentShape(Rectangle())
            .onTapGesture { shown.toggle() }
            .onHover { inside in
                hoverTask?.cancel()
                if inside {
                    hoverTask = Task { try? await Task.sleep(for: .milliseconds(450)); if !Task.isCancelled { shown = true } }
                }
            }
            .popover(isPresented: $shown) {
                ScrollView { EncodingCard(current: current) }
                    .frame(idealWidth: 440, maxHeight: 560)
                    .presentationCompactAdaptation(.sheet)
            }
    }
}

struct EncodingCard: View {
    var current: String

    private static let rows: [(String, String, String, String, LocalizedStringKey)] = [
        ("txt-raw", "TXT", "≈ 1 120", "≈ 380", "octets bruts : le plus rapide"),
        ("txt-b64", "TXT", "≈ 840", "≈ 280", "base64, si le résolveur abîme les octets non imprimables"),
        ("aaaa", "AAAA", "≈ 640", "≈ 200", "adresses IPv6, si les réponses TXT sont filtrées"),
        ("a", "A", "≈ 250", "≈ 80", "adresses IPv4 : passe partout, le plus lent"),
    ]

    var body: some View {
        let parts = current.split(separator: " ").map(String.init)
        let name = parts.first ?? ""
        let size = parts.count > 1 ? parts[1] : ""
        VStack(alignment: .leading, spacing: 10) {
            Text("Encodage des réponses DNS").font(.system(size: 14, weight: .semibold))
            Text("Les données qui descendent du serveur voyagent dans les réponses DNS. L’encodage dit sous quelle forme. À chaque connexion, l’application essaie du plus efficace au plus tolérant et garde le premier que votre résolveur laisse passer intact.").font(.system(size: 12)).foregroundStyle(C.text2)
            Grid(alignment: .leading, horizontalSpacing: 14, verticalSpacing: 6) {
                GridRow {
                    Text("Encodage").textCase(.uppercase).font(.system(size: 10.5)).tracking(latinScript ? 0.6 : 0).foregroundStyle(C.muted)
                    Text("Type").textCase(.uppercase).font(.system(size: 10.5)).tracking(latinScript ? 0.6 : 0).foregroundStyle(C.muted)
                    Text(verbatim: "1232").font(.system(size: 10.5)).tracking(latinScript ? 0.6 : 0).foregroundStyle(C.muted)
                    Text(verbatim: "512").font(.system(size: 10.5)).tracking(latinScript ? 0.6 : 0).foregroundStyle(C.muted)
                }
                ForEach(Self.rows, id: \.0) { n, type, big, little, _ in
                    GridRow {
                        Text(n).font(.mono(12.5, .semibold)).foregroundStyle(n == name ? C.accent : C.text)
                        Text(type).font(.mono(12)).foregroundStyle(C.muted)
                        Text(L("\(big) o")).font(.mono(12)).foregroundStyle(n == name && size == "1232" ? C.accent : C.text2)
                        Text(L("\(little) o")).font(.mono(12)).foregroundStyle(n == name && size == "512" ? C.accent : C.text2)
                    }
                    .padding(.vertical, 2)
                    .background(n == name ? C.accent.opacity(0.14) : .clear, in: RoundedRectangle(cornerRadius: 6))
                }
            }
            ForEach(Self.rows, id: \.0) { n, _, _, _, what in
                HStack(alignment: .top) {
                    Text(n).font(.mono(11.5)).foregroundStyle(n == name ? C.accent : C.muted).frame(width: 64, alignment: .leading)
                    Text(what).font(.system(size: 12)).foregroundStyle(C.text2)
                }
            }
            Group {
                Text("Débit. ").bold().foregroundColor(C.text)
                    + Text("Les colonnes donnent les données utiles par réponse. Le débit descendant leur est à peu près proportionnel : à nombre de requêtes égal, txt-raw va environ 4,5 fois plus vite que a. Le sens montant (128 octets par requête) ne dépend pas de l’encodage.")
                Text("1232 ou 512. ").bold().foregroundColor(C.text)
                    + Text("Taille de réponse que le chemin jusqu’à vous laisse passer : 1232 octets avec EDNS, 512 sinon (environ trois fois moins de débit).")
                Text("Forcer un encodage ").bold().foregroundColor(C.text)
                    + Text("(Réglages › Avancé) n’est utile que si « auto » choisit mal. Un encodage trop ambitieux pour le résolveur donne des pertes, ou pas de connexion du tout.")
            }
            .font(.system(size: 12)).foregroundStyle(C.text2)
            if current.isEmpty {
                Text("Pas de session ouverte : l’encodage sera choisi à la prochaine connexion.")
                    .font(.system(size: 12)).italic().foregroundStyle(C.muted)
            }
        }
        .padding(16)
        .background(C.card2)
    }
}
