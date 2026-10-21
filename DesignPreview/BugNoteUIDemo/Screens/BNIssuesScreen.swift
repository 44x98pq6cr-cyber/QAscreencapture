import SwiftUI

/// Standalone render compatibility. The live demo displays this list directly on Home.
struct BNIssuesScreen: View {
    @EnvironmentObject private var store: BNDemoStore
    let onIssueTap: (BNDemoIssue) -> Void
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: BNSpace.lg) {
                Text("Captured issues").font(.largeTitle.bold()).foregroundStyle(BNColor.text)
                Text("\(store.issues.count) captured issues").font(.subheadline).foregroundStyle(BNColor.secondary)
                if store.issues.isEmpty {
                    ContentUnavailableView("No captured issues", systemImage: "photo",
                                           description: Text("Add a screenshot from your current test."))
                } else {
                    ForEach(store.issues) { issue in
                        Button { onIssueTap(issue) } label: { BNCaptureRow(issue: issue) }
                            .buttonStyle(.plain).padding(.horizontal, BNSpace.sm)
                            .overlay(RoundedRectangle(cornerRadius: BNRadius.small).strokeBorder(BNColor.border, lineWidth: 1))
                    }
                }
                BNPreviewNotice()
            }.padding(BNSpace.xl).frame(maxWidth: 640).frame(maxWidth: .infinity)
        }.background(BNColor.background)
    }
}
