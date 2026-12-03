import Foundation
import Security

/// API token, SSH passwords and key passphrases, in the keychain (service "vpnoverdns-native").
enum Secrets {
    private static let service = "vpnoverdns-native"

    static func read(_ key: String) -> String? {
        let q: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: key,
            kSecReturnData as String: true,
            kSecMatchLimit as String: kSecMatchLimitOne,
        ]
        var out: CFTypeRef?
        guard SecItemCopyMatching(q as CFDictionary, &out) == errSecSuccess, let d = out as? Data else { return nil }
        return String(data: d, encoding: .utf8)
    }

    static func write(_ key: String, _ value: String?) {
        let base: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: key,
        ]
        SecItemDelete(base as CFDictionary)
        guard let value, !value.isEmpty else { return }
        var add = base
        add[kSecValueData as String] = Data(value.utf8)
        add[kSecAttrAccessible as String] = kSecAttrAccessibleAfterFirstUnlock
        SecItemAdd(add as CFDictionary, nil)
    }

    /// Where the secrets are kept, as the system calls it.
    static var storeName: String { L("Trousseau") }

    static let token = "token"
    static func hostPassword(_ id: String) -> String { "host:\(id):password" }
    static func keyPassphrase(_ id: String) -> String { "host:\(id):passphrase" }
    /// Passphrase of the key of the default authentication (Settings).
    static let defaultKeyPassphrase = "default:passphrase"
}
