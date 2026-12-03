#!/bin/zsh
# Archives the iPhone/iPad application (Release) and uploads it to App Store Connect.
# Run it in Terminal on the Mac mini (code signing needs the unlocked login keychain, not available over ssh):
#   cd ~/git3/vpnoverdns/client-swift && ./appstore-upload.sh [build number]
# Signing for the App Store uses the Apple account signed in to Xcode (Xcode > Settings > Accounts: the account holder may
# use Apple's cloud-managed distribution certificate; the App Manager API key of appstore/asc.py may not). The build number must grow at each upload
# (default: date and time, yymmddHHMM).
set -e
cd "$(dirname "$0")"
BUILD=${1:-$(date +%y%m%d%H%M)}
OUT=build-appstore
rm -rf $OUT
./build-rust.sh >/dev/null
xcodegen generate >/dev/null
echo "archive, build $BUILD..."
xcodebuild -project VPNoverDNS.xcodeproj -scheme VPNoverDNS -configuration Release -destination 'generic/platform=iOS' \
  -archivePath $OUT/VPNoverDNS.xcarchive CURRENT_PROJECT_VERSION=$BUILD -allowProvisioningUpdates \
  -skipPackagePluginValidation -skipMacroValidation archive 2>&1 | grep -E ' error: |^error: |ARCHIVE (SUCCEEDED|FAILED)' | cut -c1-400
[ -d $OUT/VPNoverDNS.xcarchive ] || { echo "archive failed"; exit 1; }
cat > $OUT/ExportOptions.plist <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
  <key>method</key><string>app-store-connect</string>
  <key>destination</key><string>upload</string>
  <key>teamID</key><string>JHZ84Y8364</string>
  <key>signingStyle</key><string>automatic</string>
  <key>uploadSymbols</key><true/>
  <key>manageAppVersionAndBuildNumber</key><false/>
</dict></plist>
PLIST
echo "upload to App Store Connect..."
xcodebuild -exportArchive -archivePath $OUT/VPNoverDNS.xcarchive -exportOptionsPlist $OUT/ExportOptions.plist \
  -exportPath $OUT/export -allowProvisioningUpdates 2>&1 | tee $OUT/export.log | grep -E 'error|Upload|EXPORT (SUCCEEDED|FAILED)|uploaded' | cut -c1-400
grep -q 'EXPORT SUCCEEDED' $OUT/export.log || { echo "upload failed (log: $OUT/export.log)"; exit 1; }
echo "done: the build appears in App Store Connect (TestFlight) after Apple's processing, usually 10 to 30 minutes"
