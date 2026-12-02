import 'dart:math' as math;

import 'package:xterm/xterm.dart';

/// The screen of a terminal as text with ANSI attributes (colours, bold, inverse...), so that it can be saved and
/// written back into a new terminal: the screen shown (the alternate one of tmux, screen, vim...), or the normal
/// screen with up to [maxLines] lines of history.
String snapshotAnsi(Terminal term, {int maxLines = 2000}) {
  final b = term.buffer;
  final n = b.lines.length;
  var last = n - 1;
  while (last >= 0 && b.lines[last].getTrimmedLength() == 0) {
    last--;
  }
  final first = math.max(0, last + 1 - maxLines);
  final out = StringBuffer();
  for (var i = first; i <= last; i++) {
    final line = b.lines[i];
    final len = line.getTrimmedLength();
    var fg = 0, bg = 0, at = 0;
    for (var x = 0; x < len; x++) {
      if (line.getWidth(x) == 0) continue; // second half of a wide character
      final f = line.getForeground(x), g = line.getBackground(x), a = line.getAttributes(x);
      if (f != fg || g != bg || a != at) {
        out.write(_sgr(f, g, a));
        fg = f;
        bg = g;
        at = a;
      }
      final cp = line.getCodePoint(x);
      out.writeCharCode(cp == 0 ? 0x20 : cp);
    }
    if (fg != 0 || bg != 0 || at != 0) out.write('\x1b[0m');
    if (i < last) out.write('\r\n');
  }
  return out.toString();
}

/// A saved screen made to fit [height] lines: blank lines go first (the lowest ones above the last line, so that a
/// status bar at the bottom stays), then the top lines.
String fitSnapshot(String ansi, int height) {
  final lines = ansi.split('\r\n');
  final blank = RegExp(r'^(\x1b\[[0-9;]*m|\s)*$');
  while (lines.length > height && height > 0) {
    var i = lines.length - 2;
    while (i >= 0 && !blank.hasMatch(lines[i])) {
      i--;
    }
    lines.removeAt(i >= 0 ? i : 0);
  }
  return lines.join('\r\n');
}

String _sgr(int fg, int bg, int at) {
  final p = <String>['0'];
  const flags = [
    (CellAttr.bold, '1'),
    (CellAttr.faint, '2'),
    (CellAttr.italic, '3'),
    (CellAttr.underline, '4'),
    (CellAttr.blink, '5'),
    (CellAttr.inverse, '7'),
    (CellAttr.invisible, '8'),
    (CellAttr.strikethrough, '9'),
  ];
  for (final (f, code) in flags) {
    if (at & f != 0) p.add(code);
  }
  final f = _color(fg, 30, 90, 38);
  if (f != null) p.add(f);
  final g = _color(bg, 40, 100, 48);
  if (g != null) p.add(g);
  return '\x1b[${p.join(';')}m';
}

String? _color(int c, int base, int bright, int ext) {
  final v = c & CellColor.valueMask;
  switch (c & CellColor.typeMask) {
    case CellColor.named:
      return v < 8 ? '${base + v}' : '${bright + v - 8}';
    case CellColor.palette:
      return '$ext;5;$v';
    case CellColor.rgb:
      return '$ext;2;${(v >> 16) & 0xFF};${(v >> 8) & 0xFF};${v & 0xFF}';
    default:
      return null;
  }
}
