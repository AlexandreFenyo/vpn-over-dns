import 'package:flutter/material.dart';

import '../l10n.dart';

/// Colors of the design (dark instrument panel).
class C {
  static const bg = Color(0xFF0B0E13);
  static const panel = Color(0xFF0E1219);
  static const card = Color(0xFF10141C);
  static const card2 = Color(0xFF121722);
  static const field = Color(0xFF10141C);
  static const selected = Color(0xFF161C28);
  static const border = Color(0xFF1E2533);
  static const border2 = Color(0xFF2A3346);
  static const text = Color(0xFFE6EAF2);
  static const bright = Color(0xFFF2F5FA);
  static const text2 = Color(0xFFC3CADA);
  static const muted = Color(0xFF8B95A8);
  static const dim = Color(0xFF5D677B);
  static const tick = Color(0xFF3A4458);
  static const accent = Color(0xFFFF8A3D);
  static const onAccent = Color(0xFF1A0E05);
  static const blue = Color(0xFF5AA9FF);
  static const blueText = Color(0xFF8CC4FF);
  static const green = Color(0xFF3DD68C);
  static const greenText = Color(0xFF7BE8B2);
  static const greenBg = Color(0xFF10261C);
  static const greenBorder = Color(0xFF1F4A35);
  static const red = Color(0xFFFF6B6B);
  static const redText = Color(0xFFFF9B9B);
  static const warnBg = Color(0xFF1C1410);
  static const warnBorder = Color(0xFF3A2A22);
  static const warnText = Color(0xFFFFC9A3);
  static const terminal = Color(0xFF07090D);
}

const monoFamily = 'Menlo';
const monoFallback = ['JetBrains Mono', 'SF Mono', 'Consolas', 'DejaVu Sans Mono', 'monospace'];

// Languages written in Latin, Greek or Cyrillic letters, the only ones of the monospaced fonts
const _latinLanguages = {'ca', 'cs', 'da', 'de', 'el', 'en', 'es', 'fi', 'fr', 'hr', 'hu', 'id', 'it', 'ms', 'nb', 'nl', 'pl',
  'pt', 'ro', 'ru', 'sk', 'sl', 'sv', 'tr', 'uk', 'vi'};

/// The language in use is written in Latin, Greek or Cyrillic letters. Otherwise (Arabic, Hebrew, Indic, Thai, CJK...)
/// monospaced fonts and letter spacing space the words out.
bool get latinScript => _latinLanguages.contains(tr.localeName.split('_').first);

/// Monospaced text (numbers, addresses, keys); the system font with fixed-width digits in the other scripts.
TextStyle mono({double size = 13, Color color = C.text, FontWeight weight = FontWeight.w400}) =>
    latinScript
        ? TextStyle(fontFamily: monoFamily, fontFamilyFallback: monoFallback, fontSize: size, color: color, fontWeight: weight)
        : TextStyle(fontSize: size, color: color, fontWeight: weight, fontFeatures: const [FontFeature.tabularFigures()]);

ThemeData appTheme() {
  final base = ThemeData(brightness: Brightness.dark, useMaterial3: true);
  return base.copyWith(
    scaffoldBackgroundColor: C.bg,
    colorScheme: const ColorScheme.dark(
      primary: C.accent,
      onPrimary: C.onAccent,
      secondary: C.blue,
      surface: C.card2,
      onSurface: C.text,
      error: C.red,
    ),
    textTheme: base.textTheme.apply(bodyColor: C.text, displayColor: C.text),
    dividerColor: C.border,
    inputDecorationTheme: InputDecorationTheme(
      isDense: true,
      filled: true,
      fillColor: C.field,
      contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 11),
      hintStyle: const TextStyle(color: C.dim),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: C.border2)),
      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: C.accent)),
      errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: C.red)),
      focusedErrorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: C.red)),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.all(C.bright),
      trackColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.selected) ? C.accent : C.border2),
      trackOutlineColor: WidgetStateProperty.all(Colors.transparent),
    ),
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.selected) ? C.accent : Colors.transparent),
      checkColor: WidgetStateProperty.all(C.onAccent),
      side: const BorderSide(color: C.muted),
    ),
    radioTheme: RadioThemeData(fillColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.selected) ? C.accent : C.muted)),
    dialogTheme: const DialogThemeData(backgroundColor: C.card2),
    segmentedButtonTheme: SegmentedButtonThemeData(
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.selected) ? const Color(0xFF232B3B) : C.card),
        foregroundColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.selected) ? C.bright : C.muted),
        side: WidgetStateProperty.all(const BorderSide(color: C.border)),
        textStyle: WidgetStateProperty.all(const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
        shape: WidgetStateProperty.all(RoundedRectangleBorder(borderRadius: BorderRadius.circular(9))),
      ),
    ),
    dropdownMenuTheme: const DropdownMenuThemeData(textStyle: TextStyle(fontSize: 14, color: C.text)),
    tooltipTheme: const TooltipThemeData(
      decoration: BoxDecoration(color: C.border2, borderRadius: BorderRadius.all(Radius.circular(6))),
      textStyle: TextStyle(color: C.text, fontSize: 12),
    ),
    snackBarTheme: const SnackBarThemeData(backgroundColor: C.border2, contentTextStyle: TextStyle(color: C.text)),
    // always shown (not only on hover) when a pane is longer than the window: it tells that there is more below
    scrollbarTheme: ScrollbarThemeData(
      thumbVisibility: WidgetStateProperty.all(true),
      trackVisibility: WidgetStateProperty.all(true),
      thickness: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.hovered) || s.contains(WidgetState.dragged) ? 10 : 7),
      radius: const Radius.circular(4),
      thumbColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.dragged)
          ? C.accent
          : (s.contains(WidgetState.hovered) ? C.muted : C.dim)),
      trackColor: WidgetStateProperty.all(C.card),
      trackBorderColor: WidgetStateProperty.all(C.border),
      crossAxisMargin: 1,
    ),
  );
}

/// Sizes with the units and the decimal separator of the language: "1,2 Mo", "640 Ko".
String fmtBytes(num bytes) {
  final b = bytes.toDouble();
  if (b < 1000) return tr.bytesB(b.toStringAsFixed(0));
  if (b < 1e6) return tr.bytesK(_dec(b / 1e3, b < 1e4 ? 1 : 0));
  if (b < 1e9) return tr.bytesM(_dec(b / 1e6, b < 1e7 ? 1 : 0));
  return tr.bytesG(_dec(b / 1e9, 1));
}

String _dec(double v, int digits) => v.toStringAsFixed(digits).replaceAll('.', decimalSeparator);

/// A rate in kbit/s: "4,2", "180", "1 760" (non-breaking space between thousands).
String fmtRate(double kbits) {
  if (kbits < 10) return _dec(kbits, 1);
  final s = kbits.round().toString();
  return s.length <= 3 ? s : '${s.substring(0, s.length - 3)} ${s.substring(s.length - 3)}';
}

String fmtDuration(Duration d) {
  if (d.inHours > 0) return tr.durHM(d.inHours, d.inMinutes % 60);
  if (d.inMinutes > 0) return tr.durM(d.inMinutes);
  return tr.durS(d.inSeconds);
}
