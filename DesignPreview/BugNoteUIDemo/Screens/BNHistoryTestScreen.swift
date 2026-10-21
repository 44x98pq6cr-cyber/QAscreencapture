import SwiftUI

struct BNHistoryTestScreen: View {
    @EnvironmentObject private var store: BNDemoStore
    @Environment(\.dismiss) private var dismiss
    let testID: UUID
    private var test: BNDemoTest? { store.history.first { $0.id == testID } }
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: BNSpace.lg) {
                HStack {
                    BNIconButton(systemName: "chevron.left", label: "Back") { dismiss() }
                    Text("Finished test").font(.headline).foregroundStyle(BNColor.text)
                    Spacer(minLength: 0)
                }
                if let test {
                    Text(test.name).font(.largeTitle.bold()).foregroundStyle(BNColor.text)
                    Text("\(test.issues.count) captured issues").font(.subheadline).foregroundStyle(BNColor.secondary)
                    NavigationLink { BNReportsScreen(test: test) } label: {
                        BNUtilityLabel(title: "Export report", symbol: "square.and.arrow.up")
                    }.buttonStyle(.plain)
                    ForEach(test.issues) { issue in
                        NavigationLink { BNIssueDetailScreen(issue: issue, historyID: testID) } label: { BNCaptureRow(issue: issue) }
                            .buttonStyle(.plain).padding(.horizontal, BNSpace.sm)
                            .overlay(RoundedRectangle(cornerRadius: BNRadius.small).strokeBorder(BNColor.border, lineWidth: 1))
                    }
                    Text("Editing this history does not start or change your current test.")
                        .font(.subheadline).foregroundStyle(BNColor.secondary)
                } else {
                    ContentUnavailableView("Test unavailable", systemImage: "archivebox")
                }
                BNPreviewNotice()
            }.padding(BNSpace.xl).frame(maxWidth: 640).frame(maxWidth: .infinity)
        }.background(BNColor.background)
#if os(iOS)
        .toolbar(.hidden, for: .navigationBar)
#endif
    }
}
