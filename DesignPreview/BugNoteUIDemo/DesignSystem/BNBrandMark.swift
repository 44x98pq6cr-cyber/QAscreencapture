import SwiftUI

/// A clipped page, not a borrowed bank or bug symbol.
struct BNBrandMark: View {
    var width: CGFloat = 28
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: width * 0.23).fill(BNColor.primary)
            RoundedRectangle(cornerRadius: width * 0.05)
                .stroke(BNColor.primaryButtonText, lineWidth: max(1.2, width * 0.055))
                .frame(width: width * 0.43, height: width * 0.55)
                .offset(y: width * 0.03)
            Capsule().fill(BNColor.primaryButtonText)
                .frame(width: width * 0.22, height: width * 0.09).offset(y: -width * 0.23)
            Image(systemName: "checkmark").font(.system(size: width * 0.24, weight: .bold))
                .foregroundStyle(BNColor.primaryButtonText).offset(y: width * 0.04)
        }
        .frame(width: width, height: width)
        .accessibilityLabel("QAClipbook")
    }
}
