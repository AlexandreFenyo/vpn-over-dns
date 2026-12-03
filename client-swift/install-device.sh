#!/bin/zsh -l
# Builds the app for a connected iPhone or iPad, signs it with the team's Apple Development identity (automatic
# signing, device registered and profile created if needed) and installs it.
# Run it in Terminal on the Mac (not over ssh: codesign needs the unlocked login keychain).
#   ./install-device.sh            first connected physical device
#   ./install-device.sh UDID
set -e
cd "$(dirname "$0")"
UDID=$1
if [ -z "$UDID" ]; then
  UDID=$(xcrun devicectl list devices 2>/dev/null | grep -v simulated | grep -E 'connected|available' |
         grep -oE '[0-9A-F]{8}-[0-9A-F]{16}' | head -1)
fi
[ -n "$UDID" ] || { echo "no connected device (unlock it and trust this Mac)"; exit 1; }
echo "device $UDID"
[ -d VpnOverDnsFFI.xcframework ] || ./build-rust.sh
[ -d VPNoverDNS/Assets.xcassets/AppIcon.appiconset ] || ./make-icons.sh
xcodegen generate >/dev/null
xcodebuild -project VPNoverDNS.xcodeproj -scheme VPNoverDNS -configuration Release \
  -destination "id=$UDID" -derivedDataPath build-device \
  -allowProvisioningUpdates -allowProvisioningDeviceRegistration \
  -skipPackagePluginValidation -skipMacroValidation build 2>&1 | grep -E ' error: |^error: |BUILD (SUCCEEDED|FAILED)' | cut -c1-400 || true
APP=build-device/Build/Products/Release-iphoneos/VPN-over-DNS.app
[ -d "$APP" ] || { echo "build failed (see xcodebuild output)"; exit 1; }
xcrun devicectl device install app --device "$UDID" "$APP"
xcrun devicectl device process launch --device "$UDID" net.fenyo.apple.vpnoverdns || \
  echo "installed; first launch: Settings > General > VPN & Device Management > trust the developer, and enable Developer Mode"
