import SwiftUI

struct SNProjectsPage: View {
    @EnvironmentObject var store: SNDesignStore
    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            VStack(alignment: .leading, spacing: 5) {
                Text(verbatim: "Projects").font(.largeTitle.bold())
                Text(verbatim: "Pick up where you left off.").font(.title3).foregroundStyle(.secondary)
            }
            VStack(spacing: 14) {
                if let project = store.current {
                    VStack(alignment: .leading, spacing: 17) {
                        HStack(alignment: .top) {
                            VStack(alignment: .leading, spacing: 8) {
                                Label {
                                    Text(verbatim: "Active project").foregroundStyle(.secondary)
                                } icon: {
                                    Image(systemName: "circle.fill").foregroundStyle(.green)
                                }.font(.subheadline)
                                Text(verbatim: project.name).font(.system(.title2, weight: .bold))
                                Text(verbatim: project.app).font(.subheadline).foregroundStyle(.secondary)
                            }
                            Spacer(minLength: 4)
                            SNProjectIcon(symbol: project.symbol, accent: true)
                        }
                        HStack(spacing: 20) {
                            Label("\(project.captures.count) captures", systemImage: "rectangle.on.rectangle")
                            Label("28 min", systemImage: "clock")
                        }.font(.subheadline).foregroundStyle(.secondary)
                        SNAction(title: "Continue testing", symbol: "play.fill", primary: true) { store.open(project) }
                        Button {
                            store.message = ""
                            store.sheet = .finish
                        } label: {
                            Label("Finish project", systemImage: "checkmark.circle").font(
                                .subheadline.weight(.semibold)
                            ).frame(maxWidth: .infinity, minHeight: 44).background(
                                .background, in: .rect(cornerRadius: 12)
                            ).overlay { RoundedRectangle(cornerRadius: 12).stroke(.primary.opacity(0.16)) }
                        }.buttonStyle(.plain)
                    }.padding(18).background(SNStyle.surface, in: .rect(cornerRadius: 20))
                } else {
                    VStack(alignment: .leading, spacing: 13) {
                        Text(verbatim: "Ready for your next test?").font(.title2.bold())
                        Text(verbatim: "Start a project, or use + to add your first capture.").foregroundStyle(
                            .secondary)
                        SNAction(title: "Start project", symbol: "play.fill", primary: true) { store.start() }
                    }.padding(20).background(SNStyle.surface, in: .rect(cornerRadius: 20))
                }
            }.overlay {
                if store.guideStep == 1 {
                    RoundedRectangle(cornerRadius: 20).stroke(SNStyle.yellow, lineWidth: 4).allowsHitTesting(false)
                }
            }
            VStack(spacing: 0) {
                HStack {
                    Text(verbatim: "Past projects").font(.title3.bold())
                    Spacer()
                    Label("Recent first", systemImage: "arrow.down").font(.caption).foregroundStyle(.secondary)
                }.padding(.bottom, 11)
                ForEach(store.past) { project in
                    Button {
                        store.open(project)
                    } label: {
                        HStack(spacing: 14) {
                            SNProjectIcon(symbol: project.symbol)
                            VStack(alignment: .leading, spacing: 6) {
                                Text(verbatim: project.name).font(.headline)
                                Text(verbatim: "\(project.date) · \(project.captures.count) captures").font(
                                    .subheadline
                                ).foregroundStyle(.secondary)
                            }
                            Spacer(minLength: 0)
                            Image(systemName: "chevron.right").font(.subheadline).foregroundStyle(.secondary)
                        }.padding(.vertical, 10).contentShape(.rect)
                    }.buttonStyle(.plain)
                    Divider().padding(.leading, 66)
                }
            }
        }
    }
}
struct SNCapturesPage: View {
    @EnvironmentObject var store: SNDesignStore
    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            Text(verbatim: "Captures").font(.largeTitle.bold())
            Text(verbatim: "Screenshots, recordings and your notes.").foregroundStyle(.secondary)
            SNProjectFilter(selection: $store.captureFilter)
            ForEach(store.projects.filter { store.captureFilter == nil || $0.id == store.captureFilter }) { project in
                ForEach(project.captures) { capture in
                    Button {
                        store.focusedProjectID = project.id
                        store.focusedCaptureID = capture.id
                        store.sheet = .capture
                    } label: {
                        SNCaptureRow(capture: capture, project: project.name)
                    }.buttonStyle(.plain)
                    Divider()
                }
            }
            if store.projects.filter({ store.captureFilter == nil || $0.id == store.captureFilter }).allSatisfy({
                $0.captures.isEmpty
            }) {
                Text(verbatim: "No captures yet. Use + to get started.").foregroundStyle(.secondary).padding(
                    .vertical, 24)
            }
        }
    }
}
struct SNProjectFilter: View {
    @EnvironmentObject var store: SNDesignStore
    @Binding var selection: UUID?
    var body: some View {
        Picker("Project filter", selection: $selection) {
            Text(verbatim: "All projects").tag(Optional<UUID>.none)
            ForEach(store.projects) { project in Text(verbatim: project.name).tag(Optional(project.id)) }
        }.pickerStyle(.menu).padding(9).background(SNStyle.surface, in: .rect(cornerRadius: 12)).accessibilityLabel(
            "Project filter")
    }
}
struct SNReportsPage: View {
    @EnvironmentObject var store: SNDesignStore
    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            Text(verbatim: "Reports").font(.largeTitle.bold())
            Text(verbatim: "Your saved report versions, across projects.").foregroundStyle(.secondary)
            SNProjectFilter(selection: $store.reportFilter)
            ForEach(store.reports.filter { store.reportFilter == nil || $0.projectID == store.reportFilter }) {
                report in
                Button {
                    store.exportProjectID = report.projectID
                    store.generatedReport = report
                    store.exportFinish = false
                    store.message = ""
                    store.sheet = .export
                } label: {
                    HStack(spacing: 13) {
                        SNProjectIcon(symbol: "doc.text")
                        VStack(alignment: .leading, spacing: 6) {
                            Text(verbatim: report.project).font(.headline)
                            Text(verbatim: "PDF preview · \(report.count) captures").font(.subheadline).foregroundStyle(
                                .secondary)
                            Text(verbatim: report.date).font(.caption).foregroundStyle(.secondary)
                            if let project = store.projects.first(where: { $0.id == report.projectID }),
                                project.revision != report.revision
                            {
                                Text(verbatim: "Updated captures available").font(.caption.weight(.semibold))
                            }
                        }
                        Spacer(minLength: 0)
                        Image(systemName: "chevron.right").foregroundStyle(.secondary)
                    }.padding(.vertical, 12).contentShape(.rect)
                }.buttonStyle(.plain)
                Divider()
            }
            Text(verbatim: "PDF includes video details, not playable video.").font(.footnote).foregroundStyle(
                .secondary
            ).padding(.top, 9)
        }
    }
}
struct SNSettingsPage: View {
    @EnvironmentObject var store: SNDesignStore
    var body: some View {
        VStack(alignment: .leading, spacing: 23) {
            Text(verbatim: "Settings").font(.largeTitle.bold())
            VStack(alignment: .leading, spacing: 10) {
                Text(verbatim: "Capture on your terms").font(.title3.bold())
                Text(
                    verbatim:
                        "Screen recording starts only after your confirmation. Microphone audio is off by default."
                ).foregroundStyle(.secondary)
                Divider()
                Text(verbatim: "Screenshot + voice note").font(.headline)
                Text(
                    verbatim:
                        "Import a screenshot, or use a verified Shortcut outside SnapNarrate. Adding a voice note is optional."
                ).foregroundStyle(.secondary)
            }
            SNAction(title: "Replay quick tour", symbol: "sparkles") { store.replayGuide() }
            Text(verbatim: "Two tips · 2 taps to finish · skip anytime").font(.footnote).foregroundStyle(.secondary)
            Text(verbatim: store.guideResult).font(.footnote).foregroundStyle(.secondary)
            Divider()
            Text(verbatim: "English").font(.headline)
            Text(verbatim: "Product language").font(.subheadline).foregroundStyle(.secondary)
            Divider()
            Text(verbatim: "Design preview only").font(.headline)
            Text(
                verbatim:
                    "All captures, reports, recording and sharing in this preview are simulations. Nothing is recorded or saved to your device."
            ).font(.subheadline).foregroundStyle(.secondary)
        }
    }
}
