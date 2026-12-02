//! SSH keys: what a private key file is (encrypted or not, public part), and new ed25519 keys.

use russh::keys::ssh_key::private::{Ed25519Keypair, KeypairData};
use russh::keys::ssh_key::LineEnding;
use russh::keys::{decode_secret_key, PrivateKey};

use crate::VodError;

#[derive(Clone, Debug, uniffi::Record)]
pub struct KeyInfo {
    /// A passphrase is needed to use the key.
    pub encrypted: bool,
    /// `ssh-ed25519 AAAA… comment`, when it can be read without the passphrase.
    pub public_key: Option<String>,
    /// `ssh-ed25519`, `rsa-sha2-512`… when known.
    pub algorithm: Option<String>,
}

#[derive(Clone, Debug, uniffi::Record)]
pub struct GeneratedKey {
    /// OpenSSH private key file (encrypted with the passphrase when one was given).
    pub private_key: String,
    /// `ssh-ed25519 AAAA… comment`
    pub public_key: String,
}

/// Is the key in this file encrypted? (OpenSSH format, or the old PEM formats.)
pub(crate) fn pem_is_encrypted(pem: &str) -> bool {
    if pem.contains("ENCRYPTED") {
        return true; // "Proc-Type: 4,ENCRYPTED" (PEM) or "BEGIN ENCRYPTED PRIVATE KEY" (PKCS#8)
    }
    match PrivateKey::from_openssh(pem.trim()) {
        Ok(k) => k.is_encrypted(),
        Err(_) => false,
    }
}

/// What a private key file holds, without its passphrase.
#[uniffi::export]
pub fn key_info(pem: String) -> KeyInfo {
    let encrypted = pem_is_encrypted(&pem);
    let public = if let Ok(k) = PrivateKey::from_openssh(pem.trim()) {
        // the public part of an OpenSSH key is readable even when the key is encrypted
        Some(k.public_key().clone())
    } else if !encrypted {
        decode_secret_key(&pem, None).ok().map(|k| k.public_key().clone())
    } else {
        None
    };
    KeyInfo {
        encrypted,
        algorithm: public.as_ref().map(|p| p.algorithm().as_str().to_string()),
        public_key: public.and_then(|p| p.to_openssh().ok()),
    }
}

/// Checks a passphrase: the key can be decoded with it.
#[uniffi::export]
pub fn check_key(pem: String, passphrase: Option<String>) -> Result<(), VodError> {
    decode_secret_key(&pem, passphrase.as_deref().filter(|p| !p.is_empty())).map(|_| ()).map_err(|e| VodError::from(e.to_string()))
}

/// A new ed25519 key, encrypted with `passphrase` when it is not empty.
#[uniffi::export]
pub fn generate_ed25519(passphrase: String, comment: String) -> Result<GeneratedKey, VodError> {
    let mut seed = [0u8; 32];
    getrandom::fill(&mut seed).map_err(|e| VodError::from(e.to_string()))?;
    let kp = Ed25519Keypair::from_seed(&seed);
    let key = PrivateKey::new(KeypairData::Ed25519(kp), comment).map_err(|e| VodError::from(e.to_string()))?;
    let public_key = key.public_key().to_openssh().map_err(|e| VodError::from(e.to_string()))?;
    let stored = if passphrase.is_empty() {
        key
    } else {
        key.encrypt(&mut getrandom::SysRng, passphrase.as_bytes()).map_err(|e| VodError::from(e.to_string()))?
    };
    let private_key = stored.to_openssh(LineEnding::LF).map_err(|e| VodError::from(e.to_string()))?.to_string();
    Ok(GeneratedKey { private_key, public_key })
}
