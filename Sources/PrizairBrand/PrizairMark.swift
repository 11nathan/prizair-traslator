// Copyright © 2026 Prizair. Licensed under Apache-2.0.
import CoreGraphics

public enum PrizairMark {
    private static func symbol() -> CGPath {
        let path = CGMutablePath()
        path.move(to: CGPoint(x: 18, y: 17))
        path.addLine(to: CGPoint(x: 37, y: 17))
        path.addCurve(to: CGPoint(x: 52, y: 31), control1: CGPoint(x: 46, y: 17), control2: CGPoint(x: 52, y: 23))
        path.addCurve(to: CGPoint(x: 37, y: 45), control1: CGPoint(x: 52, y: 39), control2: CGPoint(x: 46, y: 45))
        path.addLine(to: CGPoint(x: 29, y: 45))
        path.addLine(to: CGPoint(x: 18, y: 54))
        path.closeSubpath()

        path.move(to: CGPoint(x: 29, y: 27))
        path.addLine(to: CGPoint(x: 37, y: 27))
        path.addCurve(to: CGPoint(x: 42, y: 31), control1: CGPoint(x: 40, y: 27), control2: CGPoint(x: 42, y: 28))
        path.addCurve(to: CGPoint(x: 37, y: 36), control1: CGPoint(x: 42, y: 34), control2: CGPoint(x: 40, y: 36))
        path.addLine(to: CGPoint(x: 29, y: 36))
        path.closeSubpath()
        return path
    }

    public static func draw(in context: CGContext) {
        context.setFillColor(CGColor(srgbRed: 104/255, green: 80/255, blue: 216/255, alpha: 1))
        context.addPath(CGPath(roundedRect: CGRect(x: 0, y: 0, width: 64, height: 64),
                               cornerWidth: 20, cornerHeight: 20, transform: nil))
        context.fillPath()
        drawSymbol(in: context, color: CGColor(gray: 1, alpha: 1))
        context.setFillColor(CGColor(srgbRed: 185/255, green: 243/255, blue: 220/255, alpha: 1))
        context.fillEllipse(in: CGRect(x: 12, y: 12, width: 10, height: 10))
    }

    public static func drawSymbol(in context: CGContext, color: CGColor) {
        context.setFillColor(color)
        context.addPath(symbol())
        context.fillPath(using: .evenOdd)
    }
}
