#!/bin/zsh -l
# Builds the macOS app, signs it with the Developer ID certificate and installs it in /Applications.
# A stable signature keeps the keychain's "Always Allow" from one build to the next (ad hoc builds ask again each time).
# Run it in Terminal on the Mac (not over ssh: codesign needs the unlocked login keychain).
set -e
cd "$(dirname "$0")"
DEST=/Applications/SSH-over-DNS.app
if pgrep -f "$DEST/Contents/MacOS/" >/dev/null; then echo "quit SSH-over-DNS first (menu bar icon included)"; exit 1; fi
[ -d VpnOverDnsFFI.xcframework ] || ./build-rust.sh
xcodegen generate >/dev/null
APP=build/Build/Products/Release/SSH-over-DNS.app
rm -rf "$APP"
xcodebuild -project VPNoverDNS.xcodeproj -scheme VPNoverDNS -configuration Release -destination 'platform=macOS,arch=arm64' \
  -derivedDataPath build CODE_SIGN_IDENTITY=- CODE_SIGN_STYLE=Manual DEVELOPMENT_TEAM= \
  -skipPackagePluginValidation -skipMacroValidation build 2>&1 | grep -E ' error: |^error: |BUILD (SUCCEEDED|FAILED)' | cut -c1-400 || true
[ -d "$APP" ] || { echo "build failed"; exit 1; }
codesign --force --deep --preserve-metadata=entitlements --sign "Developer ID Application" "$APP"
codesign --verify --deep --strict "$APP"
rm -rf "$DEST"
ditto "$APP" "$DEST"
open "$DEST"
echo "installed: $DEST"
