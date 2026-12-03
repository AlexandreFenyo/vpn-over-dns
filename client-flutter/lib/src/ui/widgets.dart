import 'package:flutter/material.dart';

import '../l10n.dart';
import 'theme.dart';

class Panel extends StatelessWidget {
  const Panel({super.key, required this.child, this.padding = const EdgeInsets.all(14), this.color = C.card, this.radius = 14});
  final Widget child;
  final EdgeInsets padding;
  final Color color;
  final double radius;

  @override
  Widget build(BuildContext context) => Container(
        padding: padding,
        decoration: BoxDecoration(color: color, border: Border.all(color: C.border), borderRadius: BorderRadius.circular(radius)),
        child: child,
      );
}

class Dot extends StatelessWidget {
  const Dot(this.color, {super.key, this.size = 8});
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) =>
      Container(width: size, height: size, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(size / 2)));
}

class FieldLabel extends StatelessWidget {
  const FieldLabel(this.text, {super.key});
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: Text(text, style: const TextStyle(fontSize: 12, color: C.muted)),
      );
}

/// A labelled text field.
/// Decoration of a text field; [missing] (required and not validly filled): red border, tinted background, red
/// cross with [problem] as its tooltip.
InputDecoration fieldDecoration({String? hint, bool missing = false, String? problem}) => missing
    ? InputDecoration(
        hintText: hint,
        fillColor: C.warnBg,
        suffixIcon: Tooltip(message: problem ?? tr.requiredField, child: const Icon(Icons.cancel, size: 17, color: C.red)),
        suffixIconConstraints: const BoxConstraints(minWidth: 30, minHeight: 20),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: C.red, width: 1.4)),
      )
    : InputDecoration(hintText: hint);

class LabeledField extends StatelessWidget {
  const LabeledField({
    super.key,
    required this.label,
    required this.controller,
    this.monospace = false,
    this.obscure = false,
    this.hint,
    this.onChanged,
    this.keyboardType,
    this.suffix,
    this.missing = false,
  });
  final String label;
  final TextEditingController controller;
  final bool monospace;
  final bool obscure;
  final String? hint;
  final ValueChanged<String>? onChanged;
  final TextInputType? keyboardType;
  final Widget? suffix;

  /// Required and not (validly) filled yet: red border, tinted background and a red cross.
  final bool missing;

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          FieldLabel(label),
          Row(children: [
            Expanded(
              child: TextField(
                controller: controller,
                obscureText: obscure,
                onChanged: onChanged,
                keyboardType: keyboardType,
                style: monospace ? mono(size: 13) : const TextStyle(fontSize: 14, color: C.text),
                decoration: fieldDecoration(hint: hint, missing: missing),
              ),
            ),
            if (suffix != null) ...[const SizedBox(width: 6), suffix!],
          ]),
        ],
      );
}

class PrimaryButton extends StatelessWidget {
  const PrimaryButton(this.label, {super.key, required this.onPressed, this.icon});
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;

  @override
  Widget build(BuildContext context) => FilledButton.icon(
        onPressed: onPressed,
        icon: icon == null ? const SizedBox.shrink() : Icon(icon, size: 18),
        label: Text(label, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
        style: FilledButton.styleFrom(
          backgroundColor: C.accent,
          foregroundColor: C.onAccent,
          minimumSize: const Size(0, 40),
          padding: EdgeInsets.symmetric(horizontal: icon == null ? 16 : 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );
}

class SecondaryButton extends StatelessWidget {
  const SecondaryButton(this.label, {super.key, required this.onPressed, this.danger = false, this.small = false});
  final String label;
  final VoidCallback? onPressed;
  final bool danger;
  final bool small;

  @override
  Widget build(BuildContext context) => OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: danger ? const Color(0xFFFFB585) : C.text2,
          backgroundColor: danger ? C.warnBg : C.card2,
          side: BorderSide(color: danger ? C.warnBorder : C.border2),
          minimumSize: Size(0, small ? 32 : 40),
          padding: EdgeInsets.symmetric(horizontal: small ? 10 : 14),
          textStyle: TextStyle(fontSize: small ? 12.5 : 13.5, fontWeight: danger ? FontWeight.w600 : FontWeight.w500),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(small ? 8 : 10)),
        ),
        child: Text(label),
      );
}

class Banner2 extends StatelessWidget {
  const Banner2({super.key, required this.text, this.action});
  final String text;
  final Widget? action;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(color: C.warnBg, border: Border.all(color: C.warnBorder), borderRadius: BorderRadius.circular(12)),
        child: Row(children: [
          const Icon(Icons.info_outline, size: 18, color: Color(0xFFFFB585)),
          const SizedBox(width: 12),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 13, color: C.warnText))),
          ?action,
        ]),
      );
}

Future<bool> confirm(BuildContext context, String title, String message, {String? ok}) async {
  final r = await showDialog<bool>(
    context: context,
    builder: (c) => AlertDialog(
      title: Text(title, style: const TextStyle(fontSize: 17)),
      content: Text(message, style: const TextStyle(color: C.text2)),
      actions: [
        TextButton(onPressed: () => Navigator.pop(c, false), child: Text(tr.cancel)),
        FilledButton(onPressed: () => Navigator.pop(c, true), child: Text(ok ?? tr.ok)),
      ],
    ),
  );
  return r ?? false;
}

void toast(BuildContext context, String message) =>
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message), duration: const Duration(seconds: 3)));
