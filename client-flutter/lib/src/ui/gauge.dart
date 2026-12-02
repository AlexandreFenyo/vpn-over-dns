import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../app_state.dart';
import 'theme.dart';

/// Speedometer: logarithmic scale from 0 to 5 Mbit/s (readable from 40 kbit/s to 2,5 Mbit/s), orange needle and arc for
/// the downstream rate, inner blue arc for the upstream rate. The needle moves smoothly.
/// Top of the gauge and of the sparkline, in kbit/s.
const double _max = 5000;

/// Background of the dial under the digits (the radial gradient of the left panel's card, near its centre).
const _dial = Color(0xFF151A26);

class SpeedGauge extends StatelessWidget {
  const SpeedGauge({super.key, required this.down, required this.up});
  final double down;
  final double up;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<Offset>(
        tween: Tween(end: Offset(down, up)),
        duration: const Duration(milliseconds: 700),
        curve: Curves.easeOutCubic,
        builder: (context, v, _) => Semantics(
          label: 'Débit : ${fmtRate(down)} kbit/s en réception, ${fmtRate(up)} kbit/s en émission',
          child: SizedBox(
            width: 320,
            height: 250,
            child: CustomPaint(
              painter: _GaugePainter(v.dx, v.dy),
              child: Align(
                alignment: const Alignment(0, 0.72),
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  // a thin border of the dial's colour around the digits, so that the needle stops short of them
                  Stack(children: [
                    Text(fmtRate(down),
                        style: mono(size: 40, weight: FontWeight.w700).copyWith(
                            foreground: Paint()
                              ..style = PaintingStyle.stroke
                              ..strokeWidth = 7
                              ..strokeJoin = StrokeJoin.round
                              ..color = _dial)),
                    Text(fmtRate(down), style: mono(size: 40, color: C.bright, weight: FontWeight.w700)),
                  ]),
                  const Text('KBIT/S · RÉCEPTION', style: TextStyle(fontSize: 12, color: C.muted, letterSpacing: 1.5)),
                ]),
              ),
            ),
          ),
        ),
      );
}

class _GaugePainter extends CustomPainter {
  _GaugePainter(this.down, this.up);
  final double down, up;

  static const marks = [0, 10, 50, 100, 250, 500, 1000, 2000, 5000];
  static const labels = ['0', '10', '50', '100', '250', '500', '1M', '2M', '5M'];

  static double _t(double v) => (math.log(1 + math.max(0, v)) / math.ln10 / (math.log(_max + 1) / math.ln10)).clamp(0.0, 1.0);
  static double _angle(double t) => (-125 + 250 * t) * math.pi / 180; // from the vertical, clockwise

  @override
  void paint(Canvas canvas, Size size) {
    const c = Offset(160, 150);
    const r = 112.0;
    Offset pt(double a, double rr) => Offset(c.dx + rr * math.sin(a), c.dy - rr * math.cos(a));
    // canvas arcs start at 3 o'clock: convert "from vertical, clockwise" to that
    double start(double a) => a - math.pi / 2;

    void arc(double rr, double t, Color color, double width) {
      final a0 = _angle(0), a1 = _angle(t);
      if (a1 - a0 < 0.005) return;
      canvas.drawArc(Rect.fromCircle(center: c, radius: rr), start(a0), a1 - a0, false,
          Paint()
            ..color = color
            ..style = PaintingStyle.stroke
            ..strokeWidth = width
            ..strokeCap = StrokeCap.round);
    }

    arc(r + 8, 1, const Color(0xFF1F2635), 14);
    arc(r + 8, _t(down), C.accent, 14);
    arc(62, 1, const Color(0xFF1A2130), 5);
    arc(62, _t(up), C.blue, 5);

    final minor = Paint()
      ..color = C.tick
      ..strokeWidth = 1.5;
    for (var i = 0; i <= 50; i++) {
      final a = _angle(i / 50);
      canvas.drawLine(pt(a, r - 12), pt(a, r - 6), minor);
    }
    final major = Paint()
      ..color = const Color(0xFFAEB8CC)
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;
    for (var i = 0; i < marks.length; i++) {
      final a = _angle(_t(marks[i].toDouble()));
      canvas.drawLine(pt(a, r - 16), pt(a, r - 4), major);
      final tp = TextPainter(
        text: TextSpan(text: labels[i], style: mono(size: 11, color: C.muted)),
        textDirection: TextDirection.ltr,
      )..layout();
      final p = pt(a, r - 30);
      tp.paint(canvas, Offset(p.dx - tp.width / 2, p.dy - tp.height / 2));
    }

    // needle
    final a = _angle(_t(down));
    canvas.save();
    canvas.translate(c.dx, c.dy);
    canvas.rotate(a);
    canvas.drawPath(
        Path()
          ..moveTo(-4, 0)
          ..lineTo(0, -110)
          ..lineTo(4, 0)
          ..close(),
        Paint()..color = C.accent);
    canvas.drawPath(
        Path()
          ..moveTo(-1.5, 0)
          ..lineTo(0, -78)
          ..lineTo(1.5, 0)
          ..close(),
        Paint()..color = const Color(0x99FFE3CF));
    canvas.restore();
    canvas.drawCircle(c, 13, Paint()..color = const Color(0xFF1B2230));
    canvas.drawCircle(
        c,
        13,
        Paint()
          ..color = C.tick
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2);
    canvas.drawCircle(c, 5, Paint()..color = C.accent);
  }

  @override
  bool shouldRepaint(_GaugePainter old) => old.down != down || old.up != up;
}

/// Downstream (orange) and upstream (blue) rates of a history window, logarithmic scale, under a header row
/// ([title] on the left, the peak on the right). Under the mouse: a cursor on the graph, and in the header the time of
/// that point (hh:mm:ss) with the rates of its slot.
class Sparkline extends StatefulWidget {
  const Sparkline({super.key, required this.history, required this.title});
  final RateHistory history;
  final Widget title;

  @override
  State<Sparkline> createState() => _SparklineState();
}

class _SparklineState extends State<Sparkline> {
  double? _x;

  double _width = 1;

  @override
  Widget build(BuildContext context) {
    final h = widget.history;
    final x = _x;
    final List<InlineSpan> info;
    if (x == null || h.down.isEmpty) {
      info = [TextSpan(text: 'pic ${fmtRate(h.peakDown)} kbit/s')];
    } else {
      final n = h.down.length;
      final i = n < 2 ? 0 : (x / _width * (n - 1)).round().clamp(0, n - 1);
      final t = h.end.subtract(h.span * (1 - (x / _width).clamp(0.0, 1.0)));
      String two(int v) => v.toString().padLeft(2, '0');
      final d = h.down[i], u = h.up[i];
      info = [
        TextSpan(text: '${two(t.hour)}:${two(t.minute)}:${two(t.second)}  ', style: mono(size: 12, color: C.text2)),
        if (d == null)
          TextSpan(text: 'application arrêtée', style: mono(size: 12, color: C.dim))
        else ...[
          TextSpan(text: '↓ ${fmtRate(d)}', style: mono(size: 12, color: C.accent)),
          TextSpan(text: ' ↑ ${fmtRate(u ?? 0)}', style: mono(size: 12, color: C.blueText)),
          const TextSpan(text: ' kbit/s'),
        ],
      ];
    }
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Row(children: [
        widget.title,
        const SizedBox(width: 8),
        Expanded(
          child: Align(
            alignment: Alignment.centerRight,
            child: FittedBox(fit: BoxFit.scaleDown, child: Text.rich(TextSpan(style: mono(size: 12, color: C.muted), children: info))),
          ),
        ),
      ]),
      const SizedBox(height: 6),
      LayoutBuilder(builder: (context, c) {
        _width = c.maxWidth;
        return MouseRegion(
          cursor: SystemMouseCursors.precise,
          onHover: (e) => setState(() => _x = e.localPosition.dx),
          onExit: (_) => setState(() => _x = null),
          child: SizedBox(height: 60, width: double.infinity, child: CustomPaint(painter: _SparkPainter(h, x))),
        );
      }),
    ]);
  }
}

class _SparkPainter extends CustomPainter {
  _SparkPainter(this.h, this.hoverX);
  final RateHistory h;
  final double? hoverX;

  static const _top = 4.0, _bottom = 2.0;

  double _y(Size size, double v) =>
      size.height - _bottom - (size.height - _top - _bottom) * math.log(1 + math.min(math.max(v, 0), _max)) / math.log(_max + 1);

  /// Centre of slot i (slots of equal width, the first at the left edge, the last at the right edge).
  double _x(Size size, int i, int n) => n < 2 ? size.width : i * size.width / (n - 1);

  @override
  void paint(Canvas canvas, Size size) {
    void line(List<double?> v, Color color, double width) {
      final p = Path();
      var pen = false;
      for (var i = 0; i < v.length; i++) {
        final value = v[i];
        if (value == null) {
          pen = false;
          continue;
        }
        final x = _x(size, i, v.length), y = _y(size, value);
        pen ? p.lineTo(x, y) : p.moveTo(x, y);
        pen = true;
      }
      canvas.drawPath(
          p,
          Paint()
            ..color = color
            ..style = PaintingStyle.stroke
            ..strokeWidth = width
            ..strokeJoin = StrokeJoin.round);
    }

    line(h.up, C.blue, 1.5);
    line(h.down, C.accent, 2);

    final hx = hoverX;
    final n = h.down.length;
    if (hx == null || n == 0) return;
    final x = hx.clamp(0.0, size.width);
    final i = n < 2 ? 0 : (x / size.width * (n - 1)).round().clamp(0, n - 1);
    canvas.drawLine(Offset(x, 0), Offset(x, size.height), Paint()..color = const Color(0x66AEB8CC)..strokeWidth = 1);
    final d = h.down[i], u = h.up[i];
    final sx = _x(size, i, n);
    if (u != null) canvas.drawCircle(Offset(sx, _y(size, u)), 3, Paint()..color = C.blue);
    if (d != null) canvas.drawCircle(Offset(sx, _y(size, d)), 3.5, Paint()..color = C.accent);
  }

  @override
  bool shouldRepaint(_SparkPainter old) => true;
}
