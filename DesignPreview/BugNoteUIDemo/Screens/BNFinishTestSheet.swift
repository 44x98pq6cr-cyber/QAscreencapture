import SwiftUI

struct BNFinishTestSheet: View {
    @EnvironmentObject private var store: BNDemoStore
    @Environment(\.dismiss) private var dismiss
    @State private var showingExport = false
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: BNSpace.lg) {
                Text("Finish this test?").font(.title.bold()).foregroundStyle(BNColor.text)
                Text("All captured issues stay in History. Finishing clears the home screen; it does not delete your test.")
                    .font(.body).foregroundStyle(BNColor.secondary)
                Text("\(store.issues.count) captured issues").font(.headline).foregroundStyle(BNColor.text)
                BNPrimaryButton(title: "Export and finish", symbol: "square.and.arrow.up") { showingExport = true }
                    .disabled(store.issues.isEmpty)
                    .opacity(store.issues.isEmpty ? 0.45 : 1)
                if store.issues.isEmpty {
                    Text("There are no issues to export. You can still save this empty test to History.")
                        .font(.subheadline).foregroundStyle(BNColor.secondary)
                }
                BNSecondaryButton(title: "Finish and save to History", symbol: "archivebox") {
                    if store.finishTest() { dismiss() }
                }
                BNSecondaryButton(title: "Keep testing", symbol: "arrow.uturn.backward") { dismiss() }
                BNPreviewNotice()
            }.padding(BNSpace.xl).frame(maxWidth: 640).frame(maxWidth: .infinity)
        }
        .background(BNColor.background)
        .sheet(isPresented: $showingExport) {
            BNExportDemoSheet(finishesTest: true, snapshot: store.snapshot(), revision: store.revision) { dismiss() }
        }
    }
}
