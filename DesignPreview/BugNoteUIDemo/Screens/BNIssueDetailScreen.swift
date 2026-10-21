import SwiftUI

struct BNIssueDetailScreen: View {
    @EnvironmentObject private var store: BNDemoStore
    @Environment(\.dismiss) private var dismiss
    let historyID: UUID?
    let original: BNDemoIssue
    @State private var current: BNDemoIssue
    @State private var section = "Details"
    @State private var showAnnotation = true
    @State private var confirmingExit = false

    init(issue: BNDemoIssue, historyID: UUID? = nil) {
        _current = State(initialValue: issue)
        self.historyID = historyID
        self.original = issue
    }
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: BNSpace.xl) {
                HStack {
                    BNIconButton(systemName: "chevron.left", label: "Back", action: requestBack)
                    Text("Issue #\(current.issueNumber)").font(.subheadline).foregroundStyle(BNColor.secondary)
                    Spacer(minLength: 0)
                    Button(action: saveAndClose) {
                        Text("Save").font(.headline)
                            .padding(.horizontal, BNSpace.lg).frame(minHeight: 48)
                            .foregroundStyle(BNColor.primaryButtonText)
                            .background(BNColor.primary, in: Capsule())
                    }.buttonStyle(.plain).accessibilityLabel("Save example changes")
                }
                VStack(alignment: .leading, spacing: BNSpace.sm) {
                    Text("Issue title").font(.subheadline.bold()).foregroundStyle(BNColor.text)
                    TextField("Issue title", text: $current.title, axis: .vertical)
                        .font(.title2.bold()).foregroundStyle(BNColor.text).textFieldStyle(.plain)
                        .padding(BNSpace.sm)
                        .overlay(RoundedRectangle(cornerRadius: BNRadius.small).strokeBorder(BNColor.text, lineWidth: 1.5))
                        .accessibilityIdentifier("issue-title")
                    Text(current.summary).font(.subheadline).foregroundStyle(BNColor.secondary)
                    BNSeverityBadge(severity: current.severity)
                }
                HStack(spacing: BNSpace.xs) {
                    ForEach(["Details", "Original note", "Environment"], id: \.self) { item in
                        Button { section = item } label: {
                            VStack(spacing: BNSpace.xs) {
                                Text(LocalizedStringKey(item)).font(.subheadline.bold())
                                    .padding(.horizontal, BNSpace.sm).frame(minHeight: 48)
                                    .frame(maxWidth: .infinity)
                                    .background(section == item ? BNColor.text : BNColor.background,
                                                in: RoundedRectangle(cornerRadius: BNRadius.small))
                                    .overlay(RoundedRectangle(cornerRadius: BNRadius.small).strokeBorder(BNColor.text, lineWidth: 1.5))
                            }.foregroundStyle(section == item ? BNColor.background : BNColor.text)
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
                        BNSecondaryButton(title: showAnnotation ? "Hide annotation" : "Show annotation", symbol: "pencil.tip", action: toggleAnnotation)
                    }
                    VStack(alignment: .leading, spacing: BNSpace.sm) {
                        Label("Observation", systemImage: "square.and.pencil")
                            .font(.headline).foregroundStyle(BNColor.text)
                        TextField("Describe the observed behavior", text: $current.description, axis: .vertical)
                            .lineLimit(3...8).font(.body).foregroundStyle(BNColor.text).textFieldStyle(.plain)
                            .padding(BNSpace.sm)
                            .overlay(RoundedRectangle(cornerRadius: BNRadius.small).strokeBorder(BNColor.text, lineWidth: 1.5))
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
                        }.pickerStyle(.menu).labelsHidden().tint(BNColor.text).frame(minHeight: 48)
                            .padding(.horizontal, BNSpace.sm)
                            .overlay(RoundedRectangle(cornerRadius: BNRadius.small).strokeBorder(BNColor.text, lineWidth: 1.5))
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
        .alert("Unsaved changes", isPresented: $confirmingExit) {
            Button("Save and leave", action: saveAndClose)
            Button("Discard changes", role: .destructive) { dismiss() }
            Button("Keep editing", role: .cancel) { }
        } message: {
            Text("Save your changes before leaving this issue?")
        }
#if os(iOS)
        .toolbar(.hidden, for: .navigationBar)
        .toolbar(.hidden, for: .tabBar)
#endif
    }
    private func requestBack() {
        if current != original { confirmingExit = true } else { dismiss() }
    }
    private func toggleAnnotation() { showAnnotation.toggle() }
    private func saveAndClose() { store.updateIssue(current, in: historyID); dismiss() }
}
