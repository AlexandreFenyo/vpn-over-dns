#!/bin/zsh -l
# Builds the Rust library (core + SSH) for iOS, the iOS simulator and macOS, as VpnOverDnsFFI.xcframework, and
# generates its Swift bindings in VPNoverDNS/Generated (run on the Mac before building the Xcode project).
#   ./build-rust.sh            release
#   ./build-rust.sh debug      faster, unoptimized
set -e
cd "$(dirname "$0")"
ROOT=$PWD
PROFILE=${1:-release}
FLAG=$([ "$PROFILE" = release ] && echo --release || echo)
TARGETS=(aarch64-apple-ios aarch64-apple-ios-sim aarch64-apple-darwin)
export IPHONEOS_DEPLOYMENT_TARGET=17.0
export MACOSX_DEPLOYMENT_TARGET=14.0

cd rust
for t in $TARGETS; do
  cargo build $FLAG --lib --target $t
done
# bindings, from the library's metadata
cargo build $FLAG --lib
cargo run -q --features bindgen --bin uniffi-bindgen-swift -- --swift-sources --headers --modulemap \
  --modulemap-filename module.modulemap \
  target/$PROFILE/libvpnoverdns_ffi.dylib "$ROOT/build/bindings"

cd "$ROOT"
mkdir -p VPNoverDNS/Generated build/headers
cp build/bindings/*.swift VPNoverDNS/Generated/
cp build/bindings/*.h build/headers/
# the Swift sources import the C part as vpnoverdns_ffiFFI
sed '1s/^module [A-Za-z0-9_]* {/module vpnoverdns_ffiFFI {/' build/bindings/module.modulemap > build/headers/module.modulemap
rm -rf VpnOverDnsFFI.xcframework
xcodebuild -create-xcframework \
  -library rust/target/aarch64-apple-ios/$PROFILE/libvpnoverdns_ffi.a -headers build/headers \
  -library rust/target/aarch64-apple-ios-sim/$PROFILE/libvpnoverdns_ffi.a -headers build/headers \
  -library rust/target/aarch64-apple-darwin/$PROFILE/libvpnoverdns_ffi.a -headers build/headers \
  -output VpnOverDnsFFI.xcframework >/dev/null
echo "VpnOverDnsFFI.xcframework and VPNoverDNS/Generated ready ($PROFILE)"
