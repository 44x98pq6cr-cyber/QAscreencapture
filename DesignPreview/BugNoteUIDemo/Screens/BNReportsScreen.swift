import SwiftUI

struct BNReportsScreen: View {
    @EnvironmentObject private var store: BNDemoStore
    @State private var includeTranscripts = true
    @State private var includeEnvironment = true
    @State private var showExportNotice = false
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: BNSpace.xl) {
                Text("Session report").font(.largeTitle.bold()).foregroundStyle(BNColor.text)
                    .accessibilityAddTraits(.isHeader)
                VStack(alignment: .leading, spacing: BNSpace.xs) {
                    Text(store.activeSessionName).font(.headline).foregroundStyle(BNColor.text)
                    Text("\(store.issues.count) issues · \(store.projectName)")
                        .font(.subheadline).foregroundStyle(BNColor.secondary)
                }
                BNPrimaryButton(title: "Preview export action", symbol: "square.and.arrow.up", action: showNotice)
                Text("Layout sample only. No PDF is generated or shared.")
                    .font(.footnote).foregroundStyle(BNColor.secondary)
                BNReportPaper(includeTranscripts: includeTranscripts, includeEnvironment: includeEnvironment)
                VStack(alignment: .leading, spacing: BNSpace.xs) {
                    Text("Include in preview").font(.headline)
                    Toggle("Original notes", isOn: $includeTranscripts).tint(BNColor.text).frame(minHeight: 44)
                    BNDivider()
                    Toggle("Device & environment", isOn: $includeEnvironment).tint(BNColor.text).frame(minHeight: 44)
                }.font(.subheadline).foregroundStyle(BNColor.text)
            }
            .padding(BNSpace.xl).frame(maxWidth: 640).frame(maxWidth: .infinity)
        }
        .background(BNColor.background)
        .alert("Report design preview", isPresented: $showExportNotice) {
            Button("OK", role: .cancel) { }
        } message: {
            Text("This screen demonstrates the report layout with in-memory examples. PDF generation and system sharing are not connected.")
        }
    }
    private func showNotice() { showExportNotice = true }
}
