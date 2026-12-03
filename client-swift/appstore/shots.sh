#!/bin/zsh
# App Store screenshots of every language: appstore/screenshots/<App Store locale>/{iphone-6.9-N,ipad-13-N}.png
#   iPhone 6.9" (1320x2868, portrait): 1 terminal (htop over the DNS tunnel), 5 dashboard, 2 hosts, 3 tunnels, 4 settings
#   iPad 13" (2752x2064, landscape): 1 terminal, 2 hosts, 3 tunnels, 4 settings
# Run on the Mac mini: cd ~/git3/vpnoverdns/client-swift && appstore/shots.sh [locale...]   (default: all)
# Needs /tmp/demo-config.json (demo hosts and tunnels) and ~/.ssh/id_rsa accepted by fenyo@ovh.fenyo.net (copied into the
# simulator app, removed at the end). The Debug build gets UIRequiresFullScreen so that VOD_LANDSCAPE can rotate the iPad.
set -e
cd "$(dirname "$0")/.."
BID=net.fenyo.apple.vpnoverdns
OUT=appstore/screenshots
# App Store Connect locale = language given to the app (-AppleLanguages)
typeset -A LANGS
LANGS=(en-US en fr-FR fr ar-SA ar bn-BD bn ca ca cs cs da da de-DE de el el en-AU en-AU en-CA en-CA en-GB en-GB es-ES es
  es-MX es-MX fi fi fr-CA fr-CA gu-IN gu he he hi hi hr hr hu hu id id it it ja ja kn-IN kn ko ko ml-IN ml mr-IN mr ms ms
  no nb nl-NL nl or-IN or pa-IN pa pl pl pt-BR pt-BR ro ro ru ru sk sk sl-SI sl sv sv ta-IN ta te-IN te th th tr tr uk uk
  ur-PK ur vi vi zh-Hans zh-Hans zh-Hant zh-Hant)
if (( $# )); then LOCALES=(${=*}); else LOCALES=(${(k)LANGS}); fi   # (words split: a single quoted list works too)

xcodebuild -project VPNoverDNS.xcodeproj -scheme VPNoverDNS -configuration Debug -destination "platform=iOS Simulator,name=vod-ipad13" \
  -derivedDataPath build-sim CODE_SIGNING_ALLOWED=NO -skipPackagePluginValidation -skipMacroValidation build 2>&1 | grep -E " error: |BUILD (SUCCEEDED|FAILED)"
APP=$(find build-sim -name "*.app" -path "*Debug-iphonesimulator*" | head -1)
rm -rf /tmp/shotapp.app; cp -R "$APP" /tmp/shotapp.app
plutil -replace UIRequiresFullScreen -bool YES /tmp/shotapp.app/Info.plist

shot() {  # device id, file, rotate
  xcrun simctl io $1 screenshot $2 >/dev/null 2>&1
  [ -n "$3" ] && sips -r 270 $2 >/dev/null
  true
}
run() {  # device id, language, wait, file, rotate, env...
  local id=$1 lang=$2 wait=$3 file=$4 rot=$5; shift 5
  env "$@" xcrun simctl launch $id $BID -AppleLanguages "($lang)" -AppleLocale "$lang" >/dev/null
  sleep $wait; shot $id $file $rot
  xcrun simctl terminate $id $BID 2>/dev/null || true
}
LIVE=(SIMCTL_CHILD_VOD_TEST_HOST=fenyo@ovh.fenyo.net SIMCTL_CHILD_VOD_ACCEPT_HOSTKEYS=1 SIMCTL_CHILD_VOD_TYPE='htop\n' SIMCTL_CHILD_VOD_TYPE_WAIT=2)

for dev in vod-iphone-max vod-ipad13; do
  ID=$(xcrun simctl list devices | grep "$dev (" | grep -oE "[0-9A-F-]{36}" | head -1)
  xcrun simctl boot $ID 2>/dev/null || true; sleep 5
  xcrun simctl status_bar $ID override --time "9:41" --dataNetwork wifi --wifiMode active --wifiBars 3 --cellularMode active \
    --cellularBars 4 --batteryState charged --batteryLevel 100
  xcrun simctl install $ID /tmp/shotapp.app
  C=$(xcrun simctl get_app_container $ID $BID data)
  mkdir -p "$C/Library/Application Support" "$C/Documents/ssh"
  cp /tmp/demo-config.json "$C/Library/Application Support/config.json"
  cp ~/.ssh/id_rsa "$C/Documents/ssh/id_rsa"; chmod 600 "$C/Documents/ssh/id_rsa"
  for loc in $LOCALES; do
    lang=${LANGS[$loc]}; mkdir -p $OUT/$loc
    if [ $dev = vod-iphone-max ]; then
      p=$OUT/$loc/iphone-6.9
      run $ID $lang 28 $p-1.png "" $LIVE
      run $ID $lang 30 $p-5.png "" $LIVE SIMCTL_CHILD_VOD_TAB_AFTER=dashboard SIMCTL_CHILD_VOD_TAB_AFTER_WAIT=12
      run $ID $lang 5 $p-2.png "" SIMCTL_CHILD_VOD_TAB=hosts
      run $ID $lang 5 $p-3.png "" SIMCTL_CHILD_VOD_TAB=tunnels
      run $ID $lang 5 $p-4.png "" SIMCTL_CHILD_VOD_TAB=settings
    else
      p=$OUT/$loc/ipad-13
      run $ID $lang 28 $p-1.png r $LIVE SIMCTL_CHILD_VOD_LANDSCAPE=1
      run $ID $lang 6 $p-2.png r SIMCTL_CHILD_VOD_TAB=hosts SIMCTL_CHILD_VOD_LANDSCAPE=1
      run $ID $lang 6 $p-3.png r SIMCTL_CHILD_VOD_TAB=tunnels SIMCTL_CHILD_VOD_LANDSCAPE=1
      run $ID $lang 6 $p-4.png r SIMCTL_CHILD_VOD_TAB=settings SIMCTL_CHILD_VOD_LANDSCAPE=1
    fi
    echo "$(date +%H:%M) $dev $loc done"
  done
  rm -f "$C/Documents/ssh/id_rsa"
  xcrun simctl status_bar $ID clear
done
echo ALL DONE
