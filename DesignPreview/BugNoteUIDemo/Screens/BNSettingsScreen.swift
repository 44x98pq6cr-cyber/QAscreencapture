import SwiftUI

struct BNSettingsScreen: View {
    @Environment(\.dismiss) private var dismiss
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: BNSpace.xxl) {
                HStack {
                    BNIconButton(systemName: "chevron.left", label: "Back") { dismiss() }
                    Text("Settings").font(.largeTitle.bold()).foregroundStyle(BNColor.text)
                        .accessibilityAddTraits(.isHeader)
                    Spacer(minLength: 0)
                }
                HStack(spacing: BNSpace.md) {
                    BNBrandMark(width: 52)
                    VStack(alignment: .leading, spacing: BNSpace.xs) {
                        Text("QAClipbook").font(.title2.bold()).foregroundStyle(BNColor.text)
                        Text("Your local testing notebook").font(.subheadline).foregroundStyle(BNColor.secondary)
                    }
                }
                VStack(alignment: .leading, spacing: BNSpace.sm) {
                    Text("Capture").font(.headline)
                    BNSettingRow(title: "Efficient Mode", value: "Default", symbol: "bolt")
                    BNDivider()
                    BNSettingRow(title: "Capture control", value: "On demand", symbol: "camera")
                    Text("This design preview does not capture screenshots, record audio, or run in the background.")
                        .font(.footnote).foregroundStyle(BNColor.secondary)
                }.foregroundStyle(BNColor.text)
                VStack(alignment: .leading, spacing: BNSpace.sm) {
                    Text("Workspace").font(.headline)
                    BNSettingRow(title: "Sample data", value: "In memory", symbol: "externaldrive")
                    BNDivider()
                    BNSettingRow(title: "Accounts", value: "Not required", symbol: "person.crop.circle")
                    Text("Example edits reset when this demo closes. No user screenshots are loaded.")
                        .font(.footnote).foregroundStyle(BNColor.secondary)
                }.foregroundStyle(BNColor.text)
                VStack(alignment: .leading, spacing: BNSpace.sm) {
                    BNDivider()
                    Label("Private by default", systemImage: "lock")
                        .font(.subheadline.bold()).foregroundStyle(BNColor.text)
                    Text("Sample content stays in this preview. No network service is connected.")
                        .font(.footnote).foregroundStyle(BNColor.secondary)
                    Text("iOS 27 · Design preview").font(.footnote).foregroundStyle(BNColor.secondary)
                }
            }
            .padding(BNSpace.xl).frame(maxWidth: 640).frame(maxWidth: .infinity)
        }.background(BNColor.background)
#if os(iOS)
        .toolbar(.hidden, for: .navigationBar)
#endif
    }
}
