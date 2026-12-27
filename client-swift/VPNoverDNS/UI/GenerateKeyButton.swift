import SwiftUI

/// Makes a key pair at `path` (or at the default place); asks before replacing a key that is already there.
struct GenerateKeyButton: View {
    @Environment(AppState.self) private var app
    var path: String
    var passphrase: String
    /// Called with the path of the new key.
    var done: (String) -> Void
    @State private var asking = false

    private var stored: String { path.trimmed.isEmpty ? "~/.ssh/id_ed25519_sshoverdns" : path.trimmed }

    var body: some View {
        Button("Générer une nouvelle clé", action: press)
        .buttonStyle(OutlineButtonStyle(small: true))
        #if DEBUG
        .task {
            // VOD_GENKEY=ask: presses the button; =replace: replaces the key without the question
            let v = ProcessInfo.processInfo.environment["VOD_GENKEY"]
            if v == "ask" { try? await Task.sleep(for: .seconds(1)); press() }
            if v == "replace" { make(replace: true) }
        }
        #endif
        .alert("Remplacer la clé", isPresented: $asking) {
            Button("Annuler", role: .cancel) {}
            Button("Remplacer la clé", role: .destructive) { make(replace: true) }
        } message: {
            Text("\(Paths.shown(stored)) existe déjà. La remplacer supprime définitivement l’ancienne clé : ajoutez ensuite la nouvelle clé publique sur vos serveurs.")
        }
    }

    private func press() {
        if FileManager.default.fileExists(atPath: Paths.expand(stored)) { asking = true } else { make(replace: false) }
    }

    private func make(replace: Bool) {
        let (made, msg) = AppState.generateKey(stored, passphrase, replace: replace)
        app.showToast(msg)
        if made { done(stored) }
    }
}
