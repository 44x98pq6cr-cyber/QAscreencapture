import SwiftUI

struct BNSettingRow: View {
    let title: String
    let value: String
    let symbol: String
    var body: some View {
        ViewThatFits(in: .horizontal) {
            HStack(spacing: BNSpace.sm) {
                Label(LocalizedStringKey(title), systemImage: symbol)
                Spacer(minLength: BNSpace.sm)
                Text(LocalizedStringKey(value)).foregroundStyle(BNColor.secondary)
            }
            VStack(alignment: .leading, spacing: BNSpace.xs) {
                Label(LocalizedStringKey(title), systemImage: symbol)
                Text(LocalizedStringKey(value)).foregroundStyle(BNColor.secondary)
            }
        }
        .font(.subheadline).frame(maxWidth: .infinity, minHeight: 48, alignment: .leading).foregroundStyle(BNColor.text)
        .accessibilityElement(children: .combine)
    }
}
