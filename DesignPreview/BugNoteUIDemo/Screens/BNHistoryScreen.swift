import SwiftUI

struct BNHistoryScreen: View {
    @EnvironmentObject private var store: BNDemoStore
    @Environment(\.dismiss) private var dismiss
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: BNSpace.lg) {
                HStack {
                    BNIconButton(systemName: "chevron.left", label: "Back") { dismiss() }
                    Text("History").font(.largeTitle.bold()).foregroundStyle(BNColor.text)
                    Spacer(minLength: 0)
                }
                Text("Finished tests stay here. Review, edit, or export their captured issues.")
                    .font(.body).foregroundStyle(BNColor.secondary)
                if store.history.isEmpty {
                    ContentUnavailableView("No finished tests", systemImage: "archivebox",
                                           description: Text("Finish your current test to save it here."))
                } else {
                    ForEach(store.history) { test in
                        NavigationLink { BNHistoryTestScreen(testID: test.id) } label: {
                            VStack(alignment: .leading, spacing: BNSpace.sm) {
                                HStack {
                                    Text(test.name).font(.headline)
                                    Spacer(minLength: BNSpace.sm)
                                    Image(systemName: "chevron.right").accessibilityHidden(true)
                                }
                                Text("\(test.issues.count) captured issues").font(.subheadline)
                                Text(test.finishedAt, format: .dateTime.day().month().year())
                                    .font(.subheadline).foregroundStyle(BNColor.secondary)
                            }
                            .foregroundStyle(BNColor.text).padding(BNSpace.md)
                            .frame(maxWidth: .infinity, minHeight: 48, alignment: .leading)
                            .overlay(RoundedRectangle(cornerRadius: BNRadius.small).strokeBorder(BNColor.text, lineWidth: 1.5))
                        }.buttonStyle(.plain)
                    }
                }
                BNPreviewNotice()
            }.padding(BNSpace.xl).frame(maxWidth: 640).frame(maxWidth: .infinity)
        }.background(BNColor.background)
#if os(iOS)
        .toolbar(.hidden, for: .navigationBar)
#endif
    }
}
