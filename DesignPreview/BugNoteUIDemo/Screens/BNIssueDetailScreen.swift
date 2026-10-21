import SwiftUI

struct BNIssueDetailScreen: View {
    @EnvironmentObject private var store: BNDemoStore
    @Environment(\.dismiss) private var dismiss
    @State private var current: BNDemoIssue
    @State private var section = "Details"
    @State private var showAnnotation = true

    init(issue: BNDemoIssue) { _current = State(initialValue: issue) }
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: BNSpace.xl) {
                HStack {
                    BNIconButton(systemName: "chevron.left", label: "Back") { dismiss() }
                    Text("Issue #\(current.issueNumber)").font(.subheadline).foregroundStyle(BNColor.secondary)
                    Spacer(minLength: 0)
                    Button(action: saveAndClose) {
                        Text("Save").font(.headline)
                            .padding(.horizontal, BNSpace.lg).frame(minHeight: 44)
                            .foregroundStyle(BNColor.primaryButtonText)
                            .background(BNColor.primary, in: Capsule())
                    }.buttonStyle(.plain).accessibilityLabel("Save example changes")
                }
                VStack(alignment: .leading, spacing: BNSpace.sm) {
                    TextField("Issue title", text: $current.title, axis: .vertical)
                        .font(.title.bold()).foregroundStyle(BNColor.text).textFieldStyle(.plain)
                        .accessibilityIdentifier("issue-title")
                    Text(current.summary).font(.subheadline).foregroundStyle(BNColor.secondary)
                    BNSeverityBadge(severity: current.severity)
                }
                HStack(spacing: BNSpace.xl) {
                    ForEach(["Details", "Original note", "Environment"], id: \.self) { item in
                        Button { section = item } label: {
                            VStack(spacing: BNSpace.xs) {
                                Text(LocalizedStringKey(item)).font(.subheadline)
                                    .bold(section == item).frame(minHeight: 44)
                                Rectangle().fill(section == item ? BNColor.text : .clear).frame(height: 2)
                            }.foregroundStyle(section == item ? BNColor.text : BNColor.secondary)
                        }.buttonStyle(.plain).accessibilityAddTraits(section == item ? [.isSelected] : [])
                    }
                }.frame(maxWidth: .infinity, alignment: .leading)
                if section == "Details" {
                    VStack(alignment: .leading, spacing: BNSpace.sm) {
                        HStack {
                            Text("Screenshot").font(.headline).foregroundStyle(BNColor.text)
                            Spacer(minLength: 0)
                            Text("Illustrative sample").font(.footnote).foregroundStyle(BNColor.secondary)
                        }
                        BNSampleScreenshot(showAnnotation: showAnnotation)
                        Button(action: toggleAnnotation) {
                            Label(showAnnotation ? "Hide annotation" : "Show annotation", systemImage: "pencil.tip")
                                .font(.subheadline).foregroundStyle(BNColor.text).bnTapTarget()
                        }.buttonStyle(.plain)
                    }
                    VStack(alignment: .leading, spacing: BNSpace.sm) {
                        Label("Observation", systemImage: "square.and.pencil")
                            .font(.headline).foregroundStyle(BNColor.text)
                        TextField("Describe the observed behavior", text: $current.description, axis: .vertical)
                            .lineLimit(3...8).font(.body).foregroundStyle(BNColor.text).textFieldStyle(.plain)
                            .accessibilityIdentifier("issue-description")
                        BNDivider()
                    }
                    HStack {
                        Text("Severity").font(.headline)
                        Spacer(minLength: 0)
                        Picker("Severity", selection: $current.severity) {
                            ForEach(BNSeverity.allCases) { severity in
                                Text(LocalizedStringKey(severity.rawValue)).tag(severity)
                            }
                        }.pickerStyle(.menu).labelsHidden().tint(BNColor.text).frame(minHeight: 44)
                    }.foregroundStyle(BNColor.text)
                } else if section == "Original note" {
                    VStack(alignment: .leading, spacing: BNSpace.md) {
                        Label("Original note", systemImage: "waveform").font(.headline)
                        Text(current.transcript.isEmpty ? "No original note." : current.transcript)
                            .font(.body).textSelection(.enabled)
                        BNDivider()
                        Text("Original notes are kept separately from edited observations. This is sample text.")
                            .font(.footnote).foregroundStyle(BNColor.secondary)
                    }.foregroundStyle(BNColor.text)
                } else {
                    VStack(alignment: .leading, spacing: BNSpace.md) {
                        Text("Sample environment").font(.headline)
                        LabeledContent("Device", value: "iPhone · Example")
                        BNDivider()
                        LabeledContent("System", value: "iOS 27")
                        BNDivider()
                        LabeledContent("App build", value: "2.3.0 (452)")
                        Text("Illustrative values; no device telemetry was captured.")
                            .font(.footnote).foregroundStyle(BNColor.secondary)
                    }.font(.subheadline).foregroundStyle(BNColor.text)
                }
                BNPreviewNotice()
            }
            .padding(BNSpace.xl).frame(maxWidth: 640).frame(maxWidth: .infinity)
        }
        .background(BNColor.background.ignoresSafeArea())
#if os(iOS)
        .toolbar(.hidden, for: .navigationBar)
        .toolbar(.hidden, for: .tabBar)
#endif
    }
    private func toggleAnnotation() { showAnnotation.toggle() }
    private func saveAndClose() { store.updateIssue(current); dismiss() }
}
