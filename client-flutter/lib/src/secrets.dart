import 'dart:io';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// API token, SSH passwords and key passphrases, in the system keychain (macOS Keychain, Windows Credential
/// Manager, libsecret on Linux).
class Secrets {
  static const _storage = FlutterSecureStorage(
    mOptions: MacOsOptions(accountName: 'vpnoverdns', usesDataProtectionKeychain: false),
  );

  static Future<String?> read(String key) async {
    try {
      return await _storage.read(key: key);
    } catch (_) {
      return null;
    }
  }

  static Future<void> write(String key, String? value) async {
    if (value == null || value.isEmpty) {
      await _storage.delete(key: key);
    } else {
      await _storage.write(key: key, value: value);
    }
  }

  /// Where the secrets are kept, as the system calls it.
  static String get storeName => Platform.isWindows
      ? 'Gestionnaire d’identification'
      : (Platform.isMacOS ? 'Trousseau' : 'trousseau du système');

  static String token = 'token';
  static String hostPassword(String hostId) => 'host:$hostId:password';
  static String keyPassphrase(String hostId) => 'host:$hostId:passphrase';

  /// Passphrase of the key of the default authentication (Settings).
  static String defaultKeyPassphrase = 'default:passphrase';
}
