import SwiftUI

struct SNRootView: View {
    @EnvironmentObject var store: SNDesignStore
    var body: some View {
        ZStack(alignment: .bottom) {
            ScrollView {
                VStack(alignment: .leading, spacing: 27) {
                    SNBrand()
                    if !store.message.isEmpty && store.sheet == nil {
                        Text(verbatim: store.message).font(.subheadline).padding(12).frame(
                            maxWidth: .infinity, alignment: .leading
                        ).background(SNStyle.yellow.opacity(0.13), in: .rect(cornerRadius: 12))
                    }
                    switch store.tab {
                    case .projects: SNProjectsPage()
                    case .captures: SNCapturesPage()
                    case .reports: SNReportsPage()
                    case .settings: SNSettingsPage()
                    }
                }.padding(.horizontal, 23).padding(.top, 16).padding(.bottom, 24)
            }.scrollIndicators(.hidden).safeAreaInset(edge: .bottom, spacing: 0) {
                SNTabBar().padding(.horizontal, 15).padding(.bottom, 8).padding(.top, 10)
            }.accessibilityHidden(store.guideStep != nil || store.chooser).allowsHitTesting(
                store.guideStep == nil && !store.chooser)
            if store.chooser {
                Button {
                    store.chooser = false
                } label: {
                    Color.black.opacity(0.12).contentShape(.rect)
                }.buttonStyle(.plain).ignoresSafeArea().accessibilityLabel("Dismiss capture menu")
                VStack(alignment: .leading, spacing: 11) {
                    Text(verbatim: store.targetLabel).font(.caption).foregroundStyle(.secondary)
                    SNAction(title: "Screen recording", symbol: "record.circle") {
                        store.chooser = false
                        store.message = ""
                        store.sheet = .recording
                    }
                    SNAction(title: "Screenshot + voice note", symbol: "photo.badge.plus") {
                        store.chooser = false
                        store.sampleSelected = false
                        store.note = ""
                        store.message = ""
                        store.sheet = .screenshot
                    }
                    Text(verbatim: "Choose a capture type. Nothing starts yet.").font(.caption).foregroundStyle(
                        .secondary)
                }.padding(18).background(.regularMaterial, in: .rect(cornerRadius: 25)).shadow(
                    color: .black.opacity(0.12), radius: 20, y: 5
                ).padding(.horizontal, 20).padding(.bottom, 102).transition(
                    .opacity.combined(with: .move(edge: .bottom)))
            }
            if let step = store.guideStep {
                VStack {
                    Spacer()
                    VStack(alignment: .leading, spacing: 13) {
                        Text(verbatim: "\(step + 1) of 2 · Quick tour").font(.caption).foregroundStyle(.secondary)
                        Text(verbatim: step == 0 ? "Add a capture" : "One current project").font(.title2.bold())
                        Text(
                            verbatim: step == 0
                                ? "Choose a recording or a screenshot with a voice note."
                                : "Keep finished work here in Past projects.")
                        HStack {
                            Button("Skip") { store.advanceGuide(skip: true) }.buttonStyle(.bordered).controlSize(.large)
                            Spacer()
                            Button(step == 0 ? "Next" : "Done") { store.advanceGuide() }.buttonStyle(.borderedProminent)
                                .tint(SNStyle.yellow).foregroundStyle(.black).controlSize(.large)
                        }
                    }.padding(22).background(.regularMaterial, in: .rect(cornerRadius: 22)).shadow(
                        color: .black.opacity(0.15), radius: 20
                    ).padding(20).padding(.bottom, 96)
                }.background { Color.black.opacity(0.07).ignoresSafeArea().allowsHitTesting(true) }
                    .accessibilityElement(children: .contain)
            }
        }.background(.background).environment(\.locale, Locale(identifier: "en")).sheet(item: $store.sheet) { _ in
            SNSheetContent().environmentObject(store).environment(\.locale, Locale(identifier: "en"))
        }.snExit { if store.guideStep != nil { store.advanceGuide(skip: true) } else { store.chooser = false } }
    }
}
struct SNSheetContent: View {
    @EnvironmentObject var store: SNDesignStore
    @Environment(\.dismiss) private var dismiss
    @State private var confirmDiscard = false
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                HStack {
                    Text(verbatim: title).font(.title2.bold())
                    Spacer()
                    Button("Close", systemImage: "xmark") { requestClose() }.labelStyle(.iconOnly).frame(
                        minWidth: 44, minHeight: 44
                    ).buttonStyle(.bordered).disabled(store.isRecording)
                }
                Text(verbatim: "Simulation · no real media or files").font(.caption).foregroundStyle(.secondary)
                if !store.message.isEmpty {
                    Text(verbatim: store.message).font(.subheadline).padding(12).background(
                        SNStyle.yellow.opacity(0.15), in: .rect(cornerRadius: 12))
                }
                switch store.sheet {
                case .project: project
                case .capture: capture
                case .recording: recording
                case .screenshot: screenshot
                case .finish: finish
                case .export: export
                case nil: EmptyView()
                }
            }.padding(24)
        }.frame(minWidth: 280, idealWidth: 393, maxWidth: .infinity, minHeight: 400).presentationDetents([.large])
            .interactiveDismissDisabled(store.isRecording || store.sampleSelected).confirmationDialog(
                "Discard this unsaved sample?", isPresented: $confirmDiscard, titleVisibility: .visible
            ) {
                Button("Discard sample", role: .destructive) {
                    store.sampleSelected = false
                    store.note = ""
                    store.sheet = nil
                }
                Button("Keep editing", role: .cancel) {}
            } message: {
                Text(verbatim: "This sample has not been saved to your project.")
            }
    }
    private func requestClose() { if store.sampleSelected { confirmDiscard = true } else { dismiss() } }
    private var title: String {
        switch store.sheet {
        case .project: store.focusedProject?.name ?? "Project"
        case .capture: "Capture details"
        case .recording: "Screen recording"
        case .screenshot: "Screenshot + voice note"
        case .finish: "Finish this project?"
        case .export: "Report preview"
        case nil: "SnapNarrate"
        }
    }
    private var project: some View {
        VStack(alignment: .leading, spacing: 15) {
            if let project = store.focusedProject {
                Text(verbatim: project.id == store.current?.id ? "Active project" : "Finished project").font(
                    .subheadline
                ).foregroundStyle(.secondary)
                Text(verbatim: project.app)
                ForEach(project.captures) { capture in
                    Button {
                        store.focusedCaptureID = capture.id
                        store.sheet = .capture
                    } label: {
                        SNCaptureRow(capture: capture, project: project.name)
                    }.buttonStyle(.plain)
                    Divider()
                }
                if !project.captures.isEmpty {
                    SNAction(title: "Export report", symbol: "square.and.arrow.up") { store.beginExport(project) }
                }
                if project.id == store.current?.id {
                    SNAction(title: "Add capture", symbol: "plus", primary: true) {
                        store.sheet = nil
                        store.chooser = true
                    }
                    SNAction(title: "Finish project", symbol: "checkmark.circle") { store.sheet = .finish }
                }
            }
        }
    }
    private var capture: some View {
        VStack(alignment: .leading, spacing: 18) {
            if let capture = store.focusedProject?.captures.first(where: { $0.id == store.focusedCaptureID }) {
                Image(systemName: capture.kind.hasPrefix("Recording") ? "video" : "photo").font(
                    .system(size: 54, weight: .ultraLight)
                ).frame(maxWidth: .infinity, minHeight: 170).background(SNStyle.surface, in: .rect(cornerRadius: 18))
                Text(verbatim: capture.title).font(.title3.bold())
                Text(verbatim: capture.kind).foregroundStyle(.secondary)
                Text(verbatim: capture.note)
                Text(verbatim: "Sample media. Original file sharing and editing are not connected in this design demo.")
                    .font(.footnote).foregroundStyle(.secondary)
                SNAction(title: "Back to project", symbol: "arrow.left") { store.sheet = .project }
            }
        }
    }
    private var recording: some View {
        VStack(alignment: .leading, spacing: 18) {
            Text(verbatim: store.targetLabel).foregroundStyle(.secondary)
            Text(
                verbatim:
                    "Confirm before recording. Sensitive content may appear in a recording. Actual system consent and cross-app behavior need device validation."
            )
            Toggle("Microphone audio", isOn: $store.microphone).disabled(store.isRecording)
            if store.isRecording {
                Label("Recording preview · no actual recording", systemImage: "record.circle.fill").font(.headline)
                    .foregroundStyle(.red)
                SNAction(title: "Stop simulated recording", symbol: "stop.fill", primary: true) {
                    store.add(kind: "Recording · sample")
                }
                Text(verbatim: "Stopping saves a sample clip. It does not finish your project.").font(.footnote)
                    .foregroundStyle(.secondary)
            } else {
                SNAction(title: "Simulate recording", symbol: "record.circle", primary: true) {
                    store.isRecording = true
                }
                Text(verbatim: "This preview does not request permissions or capture your screen.").font(.footnote)
                    .foregroundStyle(.secondary)
            }
        }
    }
    private var screenshot: some View {
        VStack(alignment: .leading, spacing: 18) {
            Text(verbatim: store.targetLabel).foregroundStyle(.secondary)
            Text(
                verbatim:
                    "Import a screenshot you already took. To capture another app, use the verified Shortcut or share flow outside SnapNarrate."
            )
            if store.sampleSelected {
                Image(systemName: "photo").font(.system(size: 45, weight: .light)).frame(
                    maxWidth: .infinity, minHeight: 130
                ).background(SNStyle.surface, in: .rect(cornerRadius: 15))
                TextField("Optional note · voice input is not connected", text: $store.note, axis: .vertical)
                    .textFieldStyle(.roundedBorder).lineLimit(3...6)
                SNAction(
                    title: store.note.isEmpty ? "Save sample screenshot" : "Save sample screenshot and note",
                    symbol: "checkmark", primary: true
                ) { store.add(kind: "Screenshot") }
            } else {
                SNAction(title: "Choose sample screenshot", symbol: "photo", primary: true) {
                    store.sampleSelected = true
                }
            }
            SNAction(title: "Cancel capture", symbol: "xmark") { requestClose() }
        }
    }
    private var finish: some View {
        VStack(alignment: .leading, spacing: 15) {
            Text(verbatim: "All captures and notes will stay in Past projects.")
            if store.isRecording {
                Text(verbatim: "Stop and save the recording first.")
                SNAction(title: "Return to recording", primary: true) { store.sheet = .recording }
            } else {
                if let project = store.current, !project.captures.isEmpty {
                    SNAction(title: "Export and finish", symbol: "square.and.arrow.up", primary: true) {
                        store.beginExport(project, finish: true)
                    }
                }
                SNAction(title: "Finish and keep records", symbol: "checkmark.circle") { store.finish() }
                SNAction(title: "Continue testing", symbol: "arrow.uturn.backward") { store.sheet = nil }
            }
        }
    }
    private var export: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(verbatim: store.projects.first(where: { $0.id == store.exportProjectID })?.name ?? "Project").font(
                .title3.bold())
            Text(
                verbatim:
                    "PDF includes video details, not playable video. Original recording sharing is a separate action."
            ).font(.subheadline).foregroundStyle(.secondary)
            if store.exportFinish {
                Text(verbatim: "Only a completed share finishes this project. Cancel to keep testing.").font(
                    .subheadline)
            }
            if let report = store.generatedReport {
                Label("\(report.count) captures · version \(report.revision + 1)", systemImage: "doc.text").padding(18)
                    .frame(maxWidth: .infinity, alignment: .leading).background(
                        SNStyle.surface, in: .rect(cornerRadius: 14))
                SNAction(title: "Simulate share completed", symbol: "square.and.arrow.up", primary: true) {
                    store.shareCompleted()
                }
                SNAction(title: "Cancel sharing", symbol: "xmark") {
                    store.message = "Sharing cancelled. Project and report retained."
                    store.sheet = nil
                }
                SNAction(title: "Simulate sharing failure", symbol: "exclamationmark.triangle") {
                    store.message = "Sharing failed. Your project and report are retained. Retry or cancel."
                }
                SNAction(title: "Generate updated preview", symbol: "arrow.clockwise") { store.generate() }
            } else {
                SNAction(title: "Generate sample report", symbol: "doc.text", primary: true) { store.generate() }
            }
        }
    }
}

extension View {
    @ViewBuilder fileprivate func snExit(perform action: @escaping () -> Void) -> some View {
        #if os(macOS)
            self.onExitCommand(perform: action)
        #else
            self
        #endif
    }
}
