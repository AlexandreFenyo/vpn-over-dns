#!/bin/zsh -l
# Release build of the macOS application, as a .dmg in dist/.
#   tools/macos-release.sh                      ad-hoc signature (runs on this Mac; elsewhere: right click > Open)
#   DEVELOPER_ID="Developer ID Application: Alexandre Fenyo (TEAMID)" NOTARY_PROFILE=vpnoverdns tools/macos-release.sh
#                                               signed with the Developer ID certificate, notarized and stapled
# NOTARY_PROFILE is created once with:
#   xcrun notarytool store-credentials vpnoverdns --apple-id ADDRESS --team-id TEAMID   (asks an app-specific password)
set -e
cd "$(dirname "$0")/.."
VERSION=$(sed -n 's/^version: *\([0-9.]*\).*/\1/p' pubspec.yaml)
APP=build/macos/Build/Products/Release/VPN-over-DNS.app
DMG=dist/VPN-over-DNS-$VERSION-macos.dmg

flutter build macos --release
if [ -n "$DEVELOPER_ID" ]; then
  # inner code first (frameworks, the Rust library), then the application, with the hardened runtime
  find "$APP/Contents/Frameworks" \( -name "*.framework" -o -name "*.dylib" \) -maxdepth 1 | while read -r f; do
    codesign --force --timestamp --options runtime --sign "$DEVELOPER_ID" "$f"
  done
  codesign --force --timestamp --options runtime --entitlements macos/Runner/Release.entitlements --sign "$DEVELOPER_ID" "$APP"
else
  codesign --force --deep --sign - "$APP"
fi
codesign --verify --deep --strict "$APP"

mkdir -p dist
rm -rf dist/dmg "$DMG"
mkdir -p dist/dmg
cp -R "$APP" dist/dmg/
ln -s /Applications dist/dmg/Applications
hdiutil create -volname "VPN-over-DNS $VERSION" -srcfolder dist/dmg -ov -format UDZO "$DMG" >/dev/null
rm -rf dist/dmg
[ -n "$DEVELOPER_ID" ] && codesign --force --timestamp --sign "$DEVELOPER_ID" "$DMG"

if [ -n "$DEVELOPER_ID" ] && [ -n "$NOTARY_PROFILE" ]; then
  xcrun notarytool submit "$DMG" --keychain-profile "$NOTARY_PROFILE" --wait
  xcrun stapler staple "$DMG"
fi
shasum -a 256 "$DMG"
echo "$DMG ($(du -h "$DMG" | cut -f1))"
