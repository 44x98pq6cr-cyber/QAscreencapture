import SwiftUI

struct BNReportsScreen: View {
    @EnvironmentObject private var store: BNDemoStore
    @Environment(\.dismiss) private var dismiss
    var test: BNDemoTest? = nil
    @State private var includeTranscripts = true
    @State private var includeEnvironment = true
    @State private var showingExport = false
    private var content: BNDemoTest { test ?? store.snapshot() }
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: BNSpace.lg) {
                HStack {
                    BNIconButton(systemName: "chevron.left", label: "Back") { dismiss() }
                    Text("Report").font(.largeTitle.bold()).foregroundStyle(BNColor.text)
                    Spacer(minLength: 0)
                }
                VStack(alignment: .leading, spacing: BNSpace.xs) {
                    Text(content.name).font(.headline).foregroundStyle(BNColor.text)
                    Text("\(content.issues.count) captured issues").font(.subheadline).foregroundStyle(BNColor.secondary)
                }
                BNPrimaryButton(title: "Try export flow", symbol: "square.and.arrow.up") { showingExport = true }
                    .disabled(content.issues.isEmpty).opacity(content.issues.isEmpty ? 0.45 : 1)
                Text("Layout sample only. No PDF is generated or shared.")
                    .font(.footnote).foregroundStyle(BNColor.secondary)
                BNReportPaper(includeTranscripts: includeTranscripts, includeEnvironment: includeEnvironment, test: content)
                VStack(alignment: .leading, spacing: BNSpace.xs) {
                    Text("Include in preview").font(.headline)
                    Toggle("Original notes", isOn: $includeTranscripts).tint(BNColor.text).frame(minHeight: 48)
                    BNDivider()
                    Toggle("Device & environment", isOn: $includeEnvironment).tint(BNColor.text).frame(minHeight: 48)
                }.font(.subheadline).foregroundStyle(BNColor.text)
            }.padding(BNSpace.xl).frame(maxWidth: 640).frame(maxWidth: .infinity)
        }
        .background(BNColor.background)
        .sheet(isPresented: $showingExport) {
            BNExportDemoSheet(finishesTest: false, snapshot: content, revision: store.revision)
        }
#if os(iOS)
        .toolbar(.hidden, for: .navigationBar)
#endif
    }
}
