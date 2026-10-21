import SwiftUI

struct BNReportPaper: View {
    @EnvironmentObject private var store: BNDemoStore
    let includeTranscripts: Bool
    let includeEnvironment: Bool
    var body: some View {
        VStack(alignment: .leading, spacing: BNSpace.lg) {
            HStack(spacing: BNSpace.xs) {
                BNBrandMark(width: 24)
                Text("QAClipbook").font(.subheadline.bold())
                Spacer(minLength: 0)
                Text("Sample report").font(.footnote).foregroundStyle(BNColor.secondary)
            }
            BNDivider()
            VStack(alignment: .leading, spacing: BNSpace.xs) {
                Text(store.projectName).font(.title.bold())
                Text(store.activeSessionName).font(.subheadline)
                Text("\(store.issues.count) captured issues").font(.footnote).foregroundStyle(BNColor.secondary)
            }
            if includeEnvironment {
                Text("v2.3.0 (452) · iOS 27 · Example iPhone")
                    .font(.footnote).foregroundStyle(BNColor.secondary)
            }
            BNDivider()
            if let first = store.issues.first {
                VStack(alignment: .leading, spacing: BNSpace.sm) {
                    BNSeverityBadge(severity: first.severity)
                    Text(first.title).font(.headline)
                    BNSampleScreenshot()
                    Text(first.description.isEmpty ? first.summary : first.description)
                        .font(.subheadline).fixedSize(horizontal: false, vertical: true)
                    if includeTranscripts && !first.transcript.isEmpty {
                        VStack(alignment: .leading, spacing: BNSpace.xs) {
                            Text("Original note").font(.subheadline.bold())
                            Text(first.transcript).font(.subheadline).foregroundStyle(BNColor.secondary)
                        }
                    }
                }
            } else {
                Text("Add an example issue to populate this sample page.").font(.subheadline)
            }
            BNDivider()
            Text("Illustrative first page · Not an exported file")
                .font(.footnote).foregroundStyle(BNColor.secondary)
        }
        .foregroundStyle(BNColor.text)
        .padding(BNSpace.lg)
        .background(BNColor.surface)
        .overlay(Rectangle().strokeBorder(BNColor.border, lineWidth: 1))
        .accessibilityLabel("Illustrative first page of a QAClipbook report")
    }
}
