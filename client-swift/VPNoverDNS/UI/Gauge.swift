import SwiftUI

/// Top of the gauge and of the sparkline, in kbit/s.
private let gaugeMax = 5000.0

/// Position (0…1) of a rate on the logarithmic scale.
private func scaleT(_ v: Double) -> Double {
    min(1, max(0, log10(1 + max(0, v)) / log10(gaugeMax + 1)))
}

/// Angle from the vertical, clockwise, in radians.
private func gaugeAngle(_ t: Double) -> Double { (-125 + 250 * t) * .pi / 180 }

/// Speedometer: logarithmic scale from 0 to 5 Mbit/s, orange needle and arc for the downstream rate, inner blue arc
/// for the upstream rate. Needle and arcs move with a spring; the digits roll.
struct SpeedGauge: View {
    var down: Double
    var up: Double

    var body: some View {
        ZStack {
            GaugeDial()
            GaugeHands(down: down, up: up)
                .animation(.spring(response: 0.7, dampingFraction: 0.78), value: down)
                .animation(.spring(response: 0.7, dampingFraction: 0.78), value: up)
            VStack(spacing: 2) {
                Text(fmtRate(down))
                    .font(.mono(40, .bold))
                    .foregroundStyle(C.bright)
                    .contentTransition(.numericText(value: down))
                    .animation(.snappy, value: fmtRate(down))
                    .padding(.horizontal, 6)
                    .background(Color(hex: 0x151A26).opacity(0.92), in: RoundedRectangle(cornerRadius: 8))
                Text("KBIT/S · RÉCEPTION").font(.system(size: 12)).tracking(latinScript ? 1.5 : 0).foregroundStyle(C.muted)
            }
            .offset(y: 86)
        }
        .frame(width: 320, height: 250)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Débit : \(fmtRate(down)) kbit/s en réception, \(fmtRate(up)) kbit/s en émission")
    }
}

private let center = CGPoint(x: 160, y: 150)
private let radius = 112.0

private func point(_ a: Double, _ r: Double) -> CGPoint {
    CGPoint(x: center.x + r * sin(a), y: center.y - r * cos(a))
}

/// The fixed part: track arcs, ticks and labels.
private struct GaugeDial: View {
    static let marks: [Double] = [0, 10, 50, 100, 250, 500, 1000, 2000, 5000]
    static let labels = ["0", "10", "50", "100", "250", "500", "1M", "2M", "5M"]

    var body: some View {
        Canvas { ctx, _ in
            func arc(_ r: Double, _ color: Color, _ width: Double) {
                var p = Path()
                p.addArc(center: center, radius: r, startAngle: .radians(gaugeAngle(0) - .pi / 2), endAngle: .radians(gaugeAngle(1) - .pi / 2),
                         clockwise: false)
                ctx.stroke(p, with: .color(color), style: StrokeStyle(lineWidth: width, lineCap: .round))
            }
            arc(radius + 8, Color(hex: 0x1F2635), 14)
            arc(62, Color(hex: 0x1A2130), 5)
            for i in 0...50 {
                let a = gaugeAngle(Double(i) / 50)
                var p = Path()
                p.move(to: point(a, radius - 12)); p.addLine(to: point(a, radius - 6))
                ctx.stroke(p, with: .color(C.tick), lineWidth: 1.5)
            }
            for (i, m) in Self.marks.enumerated() {
                let a = gaugeAngle(scaleT(m))
                var p = Path()
                p.move(to: point(a, radius - 16)); p.addLine(to: point(a, radius - 4))
                ctx.stroke(p, with: .color(Color(hex: 0xAEB8CC)), style: StrokeStyle(lineWidth: 2.5, lineCap: .round))
                ctx.draw(Text(Self.labels[i]).font(.mono(11)).foregroundStyle(C.muted), at: point(a, radius - 30))
            }
        }
    }
}

/// The moving part, redrawn at each animation frame with the interpolated rates.
private struct GaugeHands: View, Animatable {
    var down: Double
    var up: Double

    var animatableData: AnimatablePair<Double, Double> {
        get { AnimatablePair(scaleT(down), scaleT(up)) }
        set {
            // back from the scale to rates (only the positions are interpolated)
            down = pow(10, newValue.first * log10(gaugeMax + 1)) - 1
            up = pow(10, newValue.second * log10(gaugeMax + 1)) - 1
        }
    }

    var body: some View {
        Canvas { ctx, _ in
            func arc(_ r: Double, _ t: Double, _ color: Color, _ width: Double) {
                let a0 = gaugeAngle(0), a1 = gaugeAngle(t)
                guard a1 - a0 > 0.005 else { return }
                var p = Path()
                p.addArc(center: center, radius: r, startAngle: .radians(a0 - .pi / 2), endAngle: .radians(a1 - .pi / 2), clockwise: false)
                ctx.stroke(p, with: .color(color), style: StrokeStyle(lineWidth: width, lineCap: .round))
            }
            let td = scaleT(down), tu = scaleT(up)
            arc(radius + 8, td, C.accent, 14)
            arc(62, tu, C.blue, 5)
            // needle
            var n = ctx
            n.translateBy(x: center.x, y: center.y)
            n.rotate(by: .radians(gaugeAngle(td)))
            var body = Path()
            body.move(to: CGPoint(x: -4, y: 0)); body.addLine(to: CGPoint(x: 0, y: -110)); body.addLine(to: CGPoint(x: 4, y: 0)); body.closeSubpath()
            n.fill(body, with: .color(C.accent))
            var shine = Path()
            shine.move(to: CGPoint(x: -1.5, y: 0)); shine.addLine(to: CGPoint(x: 0, y: -78)); shine.addLine(to: CGPoint(x: 1.5, y: 0)); shine.closeSubpath()
            n.fill(shine, with: .color(Color(hex: 0xFFE3CF, alpha: 0.6)))
            let hub = Path(ellipseIn: CGRect(x: center.x - 13, y: center.y - 13, width: 26, height: 26))
            ctx.fill(hub, with: .color(Color(hex: 0x1B2230)))
            ctx.stroke(hub, with: .color(C.tick), lineWidth: 2)
            ctx.fill(Path(ellipseIn: CGRect(x: center.x - 5, y: center.y - 5, width: 10, height: 10)), with: .color(C.accent))
        }
    }
}

/// Downstream (orange) and upstream (blue) rates of a history window, logarithmic scale. Under the pointer or the
/// finger: a cursor, and in the header the time of that point with the rates of its slot.
struct Sparkline<Title: View>: View {
    var history: RateHistory
    @ViewBuilder var title: Title
    @State private var x: CGFloat?
    @State private var width: CGFloat = 1

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                title
                Spacer(minLength: 8)
                info.font(.mono(12)).foregroundStyle(C.muted).lineLimit(1).minimumScaleFactor(0.6)
            }
            GeometryReader { g in
                Canvas { ctx, size in draw(ctx, size) }
                    .contentShape(Rectangle())
                    .onAppear { width = g.size.width }
                    .onChange(of: g.size.width) { _, w in width = w }
                    #if os(macOS) || os(iOS)
                    .onContinuousHover { phase in
                        switch phase {
                        case let .active(p): x = p.x
                        case .ended: x = nil
                        }
                    }
                    #endif
                    .gesture(DragGesture(minimumDistance: 0).onChanged { x = $0.location.x }.onEnded { _ in x = nil })
            }
            .frame(height: 60)
        }
    }

    @ViewBuilder private var info: some View {
        let h = history
        if let x, !h.down.isEmpty {
            let n = h.down.count
            let i = n < 2 ? 0 : min(n - 1, max(0, Int((x / width * CGFloat(n - 1)).rounded())))
            let t = h.end.addingTimeInterval(-h.span * (1 - min(1, max(0, x / width))))
            let f = t.formatted(.dateTime.hour(.twoDigits(amPM: .omitted)).minute(.twoDigits).second(.twoDigits))
            if let d = h.down[i] {
                Text("\(f)  ").foregroundColor(C.text2) + Text("↓ \(fmtRate(d))").foregroundColor(C.accent)
                    + Text(" ↑ \(fmtRate(h.up[i] ?? 0))").foregroundColor(C.blueText) + Text(" kbit/s")
            } else {
                Text("\(f)  ").foregroundColor(C.text2) + Text("application arrêtée").foregroundColor(C.dim)
            }
        } else {
            Text("pic \(fmtRate(h.peakDown)) kbit/s")
        }
    }

    private func y(_ size: CGSize, _ v: Double) -> CGFloat {
        size.height - 2 - (size.height - 6) * log(1 + min(max(v, 0), gaugeMax)) / log(gaugeMax + 1)
    }

    private func sx(_ size: CGSize, _ i: Int, _ n: Int) -> CGFloat { n < 2 ? size.width : CGFloat(i) * size.width / CGFloat(n - 1) }

    private func draw(_ ctx: GraphicsContext, _ size: CGSize) {
        func line(_ v: [Double?], _ color: Color, _ w: CGFloat) {
            var p = Path()
            var pen = false
            for (i, value) in v.enumerated() {
                guard let value else { pen = false; continue }
                let pt = CGPoint(x: sx(size, i, v.count), y: y(size, value))
                pen ? p.addLine(to: pt) : p.move(to: pt)
                pen = true
            }
            ctx.stroke(p, with: .color(color), style: StrokeStyle(lineWidth: w, lineJoin: .round))
        }
        line(history.up, C.blue, 1.5)
        line(history.down, C.accent, 2)
        guard let hx = x, !history.down.isEmpty else { return }
        let n = history.down.count
        let cx = min(max(hx, 0), size.width)
        let i = n < 2 ? 0 : min(n - 1, max(0, Int((cx / size.width * CGFloat(n - 1)).rounded())))
        var c = Path()
        c.move(to: CGPoint(x: cx, y: 0)); c.addLine(to: CGPoint(x: cx, y: size.height))
        ctx.stroke(c, with: .color(Color(hex: 0xAEB8CC, alpha: 0.4)), lineWidth: 1)
        let px = sx(size, i, n)
        if let u = history.up[i] { ctx.fill(Path(ellipseIn: CGRect(x: px - 3, y: y(size, u) - 3, width: 6, height: 6)), with: .color(C.blue)) }
        if let d = history.down[i] { ctx.fill(Path(ellipseIn: CGRect(x: px - 3.5, y: y(size, d) - 3.5, width: 7, height: 7)), with: .color(C.accent)) }
    }
}
