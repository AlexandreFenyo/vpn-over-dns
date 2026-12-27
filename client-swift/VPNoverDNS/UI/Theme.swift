import SwiftUI

/// Colors of the design (dark instrument panel), the same as the Flutter application.
enum C {
    static let bg = Color(hex: 0x0B0E13)
    static let panel = Color(hex: 0x0E1219)
    static let card = Color(hex: 0x10141C)
    static let card2 = Color(hex: 0x121722)
    static let selected = Color(hex: 0x161C28)
    static let border = Color(hex: 0x1E2533)
    static let border2 = Color(hex: 0x2A3346)
    static let text = Color(hex: 0xE6EAF2)
    static let bright = Color(hex: 0xF2F5FA)
    static let text2 = Color(hex: 0xC3CADA)
    static let muted = Color(hex: 0x8B95A8)
    static let dim = Color(hex: 0x748097)
    static let tick = Color(hex: 0x3A4458)
    static let accent = Color(hex: 0xFF8A3D)
    static let onAccent = Color(hex: 0x1A0E05)
    /// Disabled accent button: light text on dark brown, still readable (never dim it again with .opacity).
    static let accentOff = Color(hex: 0x3A271C)
    static let onAccentOff = Color(hex: 0xD9A882)
    static let disabledOpacity = 0.65
    static let blue = Color(hex: 0x5AA9FF)
    static let blueText = Color(hex: 0x8CC4FF)
    static let green = Color(hex: 0x3DD68C)
    static let greenText = Color(hex: 0x7BE8B2)
    static let greenBg = Color(hex: 0x10261C)
    static let greenBorder = Color(hex: 0x1F4A35)
    static let red = Color(hex: 0xFF6B6B)
    static let redText = Color(hex: 0xFF9B9B)
    static let warnBg = Color(hex: 0x1C1410)
    static let warnBorder = Color(hex: 0x3A2A22)
    static let warnText = Color(hex: 0xFFC9A3)
    static let terminal = Color(hex: 0x07090D)
}

extension Color {
    init(hex: UInt32, alpha: Double = 1) {
        self.init(.sRGB, red: Double((hex >> 16) & 0xFF) / 255, green: Double((hex >> 8) & 0xFF) / 255,
                  blue: Double(hex & 0xFF) / 255, opacity: alpha)
    }
}

/// The language in use is written in Latin, Greek or Cyrillic letters. Otherwise (Arabic, Hebrew, Indic, Thai, CJK...)
/// monospaced fonts (SF Mono has none of these letters) and letter spacing (tracking) space the words out.
let latinScript: Bool = {
    let lang = (Bundle.main.preferredLocalizations.first ?? "en").split(separator: "-").first.map(String.init) ?? "en"
    return ["ca", "cs", "da", "de", "el", "en", "es", "fi", "fr", "hr", "hu", "id", "it", "ms", "nb", "nl", "pl", "pt",
            "ro", "ru", "sk", "sl", "sv", "tr", "uk", "vi"].contains(lang)
}()

extension Font {
    /// Monospaced text (numbers, addresses, keys); the system font with fixed-width digits in the other scripts.
    static func mono(_ size: CGFloat, _ weight: Font.Weight = .regular) -> Font {
        latinScript ? .system(size: size, weight: weight, design: .monospaced) : .system(size: size, weight: weight).monospacedDigit()
    }
}

/// The web portal: sign-in with Google, account creation, API tokens and their activity.
let portalURL = URL(string: "https://www.vpnoverdns.com/account/")!

/// A localized String, for text built in code (outside of `Text("literal")`, which localizes by itself): the key is the
/// French text, translated by Localizable.xcstrings.
func L(_ key: LocalizedStringResource) -> String { String(localized: key) }

/// Sizes with the units and the decimal separator of the language: "1,2 Mo", "640 Ko".
func fmtBytes<T: BinaryInteger>(_ bytes: T) -> String {
    let b = Double(bytes)
    if b < 1000 { return L("\(String(Int(b))) o") }
    if b < 1e6 { return L("\(dec(b / 1e3, b < 1e4 ? 1 : 0)) Ko") }
    if b < 1e9 { return L("\(dec(b / 1e6, b < 1e7 ? 1 : 0)) Mo") }
    return L("\(dec(b / 1e9, 1)) Go")
}

func dec(_ v: Double, _ digits: Int) -> String {
    String(format: "%.\(digits)f", v).replacingOccurrences(of: ".", with: Locale.current.decimalSeparator ?? ".")
}

/// A rate in kbit/s: "4,2", "180", "1 760" (non-breaking space between thousands).
func fmtRate(_ kbits: Double) -> String {
    if kbits < 10 { return dec(max(0, kbits), 1) }
    let s = String(Int(kbits.rounded()))
    return s.count <= 3 ? s : "\(s.dropLast(3))\u{00A0}\(s.suffix(3))"
}

func fmtDuration(_ seconds: TimeInterval) -> String {
    let s = Int(seconds)
    if s >= 3600 { return L("\(s / 3600) h \((s / 60) % 60) min") }
    if s >= 60 { return L("\(s / 60) min") }
    return L("\(s) s")
}

func mmss(_ s: Int) -> String { "\(s / 60):" + String(format: "%02d", s % 60) }

// MARK: - Shared views

struct Panel<Content: View>: View {
    var padding: CGFloat = 14
    var color: Color = C.card
    var radius: CGFloat = 14
    @ViewBuilder var content: Content

    var body: some View {
        content
            .padding(padding)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(color, in: RoundedRectangle(cornerRadius: radius, style: .continuous))
            .overlay(RoundedRectangle(cornerRadius: radius, style: .continuous).strokeBorder(C.border))
    }
}

struct Dot: View {
    var color: Color
    var size: CGFloat = 8
    var body: some View {
        Circle().fill(color).frame(width: size, height: size)
    }
}

/// The label as it is: `.plain` dims disabled buttons once more, which made their text unreadable.
struct AsIsButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label.opacity(configuration.isPressed ? 0.75 : 1)
    }
}

/// Orange filled button of the design.
struct AccentButtonStyle: ButtonStyle {
    @Environment(\.isEnabled) private var enabled
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 14, weight: .semibold))
            .padding(.horizontal, 16)
            .frame(minHeight: 38)
            .foregroundStyle(enabled ? C.onAccent : C.onAccentOff)
            .background(enabled ? C.accent.opacity(configuration.isPressed ? 0.8 : 1) : C.accentOff,
                        in: RoundedRectangle(cornerRadius: 10, style: .continuous))
            .scaleEffect(configuration.isPressed ? 0.97 : 1)
            .animation(.snappy(duration: 0.15), value: configuration.isPressed)
    }
}

/// Outlined button of the design (danger: orange-tinted).
struct OutlineButtonStyle: ButtonStyle {
    var danger = false
    var small = false
    @Environment(\.isEnabled) private var enabled
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: small ? 12.5 : 13.5, weight: danger ? .semibold : .medium))
            .padding(.horizontal, small ? 10 : 14)
            .frame(minHeight: small ? 30 : 38)
            .foregroundStyle(danger ? Color(hex: 0xFFB585) : C.text2)
            .background(danger ? C.warnBg : C.card2, in: RoundedRectangle(cornerRadius: small ? 8 : 10, style: .continuous))
            .overlay(RoundedRectangle(cornerRadius: small ? 8 : 10, style: .continuous).strokeBorder(danger ? C.warnBorder : C.border2))
            .opacity(enabled ? (configuration.isPressed ? 0.75 : 1) : C.disabledOpacity)
            .scaleEffect(configuration.isPressed ? 0.97 : 1)
            .animation(.snappy(duration: 0.15), value: configuration.isPressed)
    }
}

/// A labelled text field of the design; `missing`: red border and cross.
struct LabeledField: View {
    var label: LocalizedStringKey
    @Binding var text: String
    var hint: LocalizedStringKey = ""
    var mono = false
    var secure = false
    var missing = false
    var problem: LocalizedStringKey = "Obligatoire"

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(label).font(.system(size: 12)).foregroundStyle(C.muted)
            FieldBox(text: $text, hint: hint, mono: mono, secure: secure, missing: missing, problem: problem)
        }
    }
}

struct FieldBox: View {
    @Binding var text: String
    var hint: LocalizedStringKey = ""
    var mono = false
    var secure = false
    var missing = false
    var problem: LocalizedStringKey = "Obligatoire"

    var body: some View {
        HStack(spacing: 6) {
            Group {
                if secure {
                    SecureField(hint, text: $text)
                } else {
                    TextField(hint, text: $text)
                }
            }
            .textFieldStyle(.plain)
            .font(mono ? .mono(13) : .system(size: 14))
            .autocorrectionDisabled()
            #if os(iOS)
            .textInputAutocapitalization(.never)
            #endif
            if missing {
                Image(systemName: "xmark.circle.fill").foregroundStyle(C.red).help(problem)
                    .transition(.scale.combined(with: .opacity))
            }
        }
        .padding(.horizontal, 10)
        .frame(minHeight: 36)
        .background(missing ? C.warnBg : C.card, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: 8, style: .continuous).strokeBorder(missing ? C.red : C.border2, lineWidth: missing ? 1.4 : 1))
        .animation(.smooth(duration: 0.25), value: missing)
    }
}

struct Banner: View {
    var text: LocalizedStringKey
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: "info.circle").foregroundStyle(Color(hex: 0xFFB585))
            Text(text).font(.system(size: 13)).foregroundStyle(C.warnText)
            Spacer(minLength: 0)
        }
        .padding(.horizontal, 16).padding(.vertical, 12)
        .background(C.warnBg, in: RoundedRectangle(cornerRadius: 12, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: 12, style: .continuous).strokeBorder(C.warnBorder))
    }
}

func copyToClipboard(_ s: String) {
    #if os(macOS)
    NSPasteboard.general.clearContents()
    NSPasteboard.general.setString(s, forType: .string)
    #else
    UIPasteboard.general.string = s
    #endif
}

func clipboardText() -> String? {
    #if os(macOS)
    NSPasteboard.general.string(forType: .string)
    #else
    UIPasteboard.general.string
    #endif
}
