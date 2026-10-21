import SwiftUI

/// Legible fictional checkout, drawn in SwiftUI. Never presented as an actual capture.
struct BNSampleScreenshot: View {
    var showAnnotation: Bool = true
    var body: some View {
        VStack(alignment: .leading, spacing: BNSpace.md) {
            HStack {
                Image(systemName: "chevron.left")
                Spacer()
                Text("Checkout").bold()
                Spacer()
                Image(systemName: "bag")
            }.font(.subheadline)
            HStack(spacing: BNSpace.md) {
                ZStack {
                    RoundedRectangle(cornerRadius: 12).fill(Color(red: 0.97, green: 0.94, blue: 0.84))
                    Image(systemName: "bag").font(.largeTitle).foregroundStyle(Color(red: 0.35, green: 0.32, blue: 0.23))
                }.frame(width: 62, height: 66)
                VStack(alignment: .leading, spacing: 5) {
                    Text("Everyday tote").font(.subheadline.bold())
                    Text("Natural · Qty 1").font(.footnote).foregroundStyle(Color(white: 0.4))
                    Text("$24.00").font(.subheadline.bold())
                }
                Spacer(minLength: 0)
            }
            Rectangle().fill(Color(white: 0.88)).frame(height: 1)
            HStack { Text("Delivery"); Spacer(); Text("Free") }.font(.footnote)
            HStack { Text("Total"); Spacer(); Text("$24.00") }.font(.headline)
            HStack {
                Text("Pay $24.00").font(.subheadline.bold())
                Spacer()
                Image(systemName: "arrow.right")
            }
            .padding(.horizontal, BNSpace.md).frame(minHeight: 44)
            .foregroundStyle(.white).background(Color(red: 0.09, green: 0.09, blue: 0.075), in: RoundedRectangle(cornerRadius: 10))
            .overlay(alignment: .topTrailing) {
                if showAnnotation {
                    Label("No response", systemImage: "arrow.down.left")
                        .font(.footnote.bold()).foregroundStyle(Color(red: 0.09, green: 0.09, blue: 0.075))
                        .padding(.horizontal, 9).padding(.vertical, 7)
                        .background(BNColor.primary, in: Capsule()).offset(x: 5, y: -10)
                }
            }
        }
        .padding(BNSpace.md).foregroundStyle(Color(red: 0.09, green: 0.09, blue: 0.075))
        .background(.white, in: RoundedRectangle(cornerRadius: 16))
        .overlay(RoundedRectangle(cornerRadius: 16).strokeBorder(BNColor.border, lineWidth: 1))
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(showAnnotation ? "Illustrative checkout with a note pointing to an unresponsive payment button" : "Illustrative checkout with an everyday tote costing 24 dollars")
    }
}
