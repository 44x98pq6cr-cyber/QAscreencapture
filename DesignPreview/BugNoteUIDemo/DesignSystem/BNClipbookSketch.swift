import SwiftUI

/// Original screenshot-and-note sketch. Decorative, drawn entirely with SwiftUI.
struct BNClipbookSketch: View {
    var body: some View {
        ZStack {
            Circle().fill(BNColor.primary).frame(width: 83, height: 83).offset(x: 10, y: 6)
            RoundedRectangle(cornerRadius: 5)
                .fill(BNColor.background)
                .overlay(RoundedRectangle(cornerRadius: 5).stroke(BNColor.text, lineWidth: 1.8))
                .frame(width: 54, height: 76).rotationEffect(.degrees(-10)).offset(x: -22, y: -1)
            VStack(alignment: .leading, spacing: 7) {
                RoundedRectangle(cornerRadius: 1).fill(BNColor.text).frame(width: 25, height: 2)
                RoundedRectangle(cornerRadius: 1).fill(BNColor.text).frame(width: 20, height: 2)
                Image(systemName: "checkmark").font(.title3).foregroundStyle(BNColor.text)
            }
            .rotationEffect(.degrees(-10)).offset(x: -22, y: 0)
            RoundedRectangle(cornerRadius: 8)
                .fill(BNColor.background)
                .overlay(RoundedRectangle(cornerRadius: 8).stroke(BNColor.text, lineWidth: 2))
                .frame(width: 43, height: 68).rotationEffect(.degrees(10)).offset(x: 24, y: 13)
            VStack(spacing: 7) {
                Capsule().fill(BNColor.text).frame(width: 13, height: 2)
                Image(systemName: "viewfinder").font(.title3).foregroundStyle(BNColor.text)
                Capsule().fill(BNColor.text).frame(width: 12, height: 2)
            }
            .rotationEffect(.degrees(10)).offset(x: 24, y: 13)
            Path { p in
                p.move(to: CGPoint(x: 91, y: 8)); p.addLine(to: CGPoint(x: 96, y: 0))
                p.move(to: CGPoint(x: 103, y: 18)); p.addLine(to: CGPoint(x: 113, y: 15))
                p.move(to: CGPoint(x: 12, y: 87)); p.addQuadCurve(to: CGPoint(x: 25, y: 99), control: CGPoint(x: 10, y: 101))
            }
            .stroke(BNColor.text, style: StrokeStyle(lineWidth: 2, lineCap: .round))
        }
        .frame(width: 124, height: 110)
        .accessibilityHidden(true)
    }
}
