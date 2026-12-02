// Generates the Swift bindings (sources, C header, module map) from the built library:
//   cargo run --features bindgen --bin uniffi-bindgen-swift -- --swift-sources --headers --modulemap LIB OUT_DIR
fn main() {
    uniffi::uniffi_bindgen_swift();
}
