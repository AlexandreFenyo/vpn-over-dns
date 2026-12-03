#!/bin/zsh
# The application icon (iOS single size, macOS sizes), from the Flutter application's 1024 px icon.
set -e
cd "$(dirname "$0")"
SRC=../client-flutter/assets/app_icon_1024.png
D=VPNoverDNS/Assets.xcassets/AppIcon.appiconset
mkdir -p $D
# iOS: opaque square (no alpha, the App Store refuses it; iOS rounds the corners itself), made from the Flutter icon with
# its transparent margin cut and corners filled with its background colour (icon-ios-1024.png, kept in git); macOS keeps
# the Flutter icon with its margin and rounded corners
cp icon-ios-1024.png $D/icon-1024.png
cp $SRC $D/mac-1024.png
for s in 16 32 64 128 256 512; do sips -z $s $s $SRC --out $D/mac-$s.png >/dev/null; done
cat > VPNoverDNS/Assets.xcassets/Contents.json <<'EOF'
{ "info" : { "author" : "xcode", "version" : 1 } }
EOF
cat > $D/Contents.json <<'EOF'
{
  "images" : [
    { "filename" : "icon-1024.png", "idiom" : "universal", "platform" : "ios", "size" : "1024x1024" },
    { "filename" : "mac-16.png", "idiom" : "mac", "scale" : "1x", "size" : "16x16" },
    { "filename" : "mac-32.png", "idiom" : "mac", "scale" : "2x", "size" : "16x16" },
    { "filename" : "mac-32.png", "idiom" : "mac", "scale" : "1x", "size" : "32x32" },
    { "filename" : "mac-64.png", "idiom" : "mac", "scale" : "2x", "size" : "32x32" },
    { "filename" : "mac-128.png", "idiom" : "mac", "scale" : "1x", "size" : "128x128" },
    { "filename" : "mac-256.png", "idiom" : "mac", "scale" : "2x", "size" : "128x128" },
    { "filename" : "mac-256.png", "idiom" : "mac", "scale" : "1x", "size" : "256x256" },
    { "filename" : "mac-512.png", "idiom" : "mac", "scale" : "2x", "size" : "256x256" },
    { "filename" : "mac-512.png", "idiom" : "mac", "scale" : "1x", "size" : "512x512" },
    { "filename" : "mac-1024.png", "idiom" : "mac", "scale" : "2x", "size" : "512x512" }
  ],
  "info" : { "author" : "xcode", "version" : 1 }
}
EOF
echo "icons ready"
