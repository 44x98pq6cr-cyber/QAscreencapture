import SwiftUI

/// A visible control boundary distinguishes navigation from explanatory copy.
struct BNUtilityLabel: View {
    let title: String
    let symbol: String
    var body: some View {
        Label(LocalizedStringKey(title), systemImage: symbol)
            .font(.subheadline.bold())
            .multilineTextAlignment(.center)
            .padding(.horizontal, BNSpace.sm)
            .padding(.vertical, BNSpace.xs)
            .frame(maxWidth: .infinity, minHeight: 48)
            .foregroundStyle(BNColor.text)
            .background(BNColor.background, in: RoundedRectangle(cornerRadius: BNRadius.small))
            .overlay(RoundedRectangle(cornerRadius: BNRadius.small).strokeBorder(BNColor.text, lineWidth: 1.5))
    }
}
