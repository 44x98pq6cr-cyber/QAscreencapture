import Combine
import SwiftUI

// Design-only sample model. No camera, microphone, recording, persistence or sharing APIs.
enum SNTab: String, CaseIterable {
    case projects = "Projects"
    case captures = "Captures"
    case reports = "Reports"
    case settings = "Settings"
    var symbol: String {
        switch self {
        case .projects: "folder"
        case .captures: "square.3.layers.3d"
        case .reports: "doc.text"
        case .settings: "gearshape"
        }
    }
}
enum SNSheet: String, Identifiable {
    case project, capture, recording, screenshot, finish, export
    var id: String { rawValue }
}
struct SNCapture: Identifiable {
    let id = UUID()
    var title: String
    var kind: String
    var note: String
    var time: String
}
struct SNProject: Identifiable {
    let id = UUID()
    var name: String
    var app: String
    var date: String
    var symbol: String
    var captures: [SNCapture]
    var revision = 0
}
struct SNReport: Identifiable {
    let id = UUID()
    var projectID: UUID
    var project: String
    var revision: Int
    var count: Int
    var date: String
}
@MainActor final class SNDesignStore: ObservableObject {
    @Published var tab: SNTab = .projects
    @Published var chooser = false
    @Published var guideStep: Int?
    @Published var sheet: SNSheet?
    @Published var current: SNProject? = SNProject(
        name: "Checkout flow", app: "Aurora · v2.3.0", date: "22 Oct 2026", symbol: "bag",
        captures: SNDesignStore.samples())
    @Published var past: [SNProject] = [
        SNProject(
            name: "Onboarding review", app: "Aurora", date: "20 Oct 2026", symbol: "doc.text",
            captures: SNDesignStore.samples()),
        SNProject(
            name: "Settings QA", app: "Aurora", date: "18 Oct 2026", symbol: "gearshape",
            captures: Array(SNDesignStore.samples().prefix(2))),
        SNProject(
            name: "Payment regression", app: "Aurora", date: "16 Oct 2026", symbol: "creditcard",
            captures: SNDesignStore.samples()),
        SNProject(
            name: "Analytics screen", app: "Aurora", date: "14 Oct 2026", symbol: "chart.pie",
            captures: Array(SNDesignStore.samples().prefix(1))),
    ]
    @Published var reports: [SNReport] = []
    @Published var captureFilter: UUID?
    @Published var reportFilter: UUID?
    @Published var focusedProjectID: UUID?
    @Published var focusedCaptureID: UUID?
    @Published var exportProjectID: UUID?
    @Published var exportFinish = false
    @Published var generatedReport: SNReport?
    @Published var message = ""
    @Published var isRecording = false
    @Published var microphone = false
    @Published var sampleSelected = false
    @Published var note = ""
    @Published var guideResult = "Not measured yet"
    private var guideStarted: Date?
    private var guideClicks = 0
    var projects: [SNProject] { (current.map { [$0] } ?? []) + past }
    var focusedProject: SNProject? { projects.first { $0.id == focusedProjectID } }
    var targetLabel: String { current.map { "Saving to: \($0.name)" } ?? "A new project will start when you save." }
    init() {
        if let project = past.first {
            reports = [
                SNReport(
                    projectID: project.id, project: project.name, revision: project.revision,
                    count: project.captures.count, date: "20 Oct 2026 · 4:32 PM")
            ]
        }
    }
    static func samples() -> [SNCapture] {
        [
            SNCapture(
                title: "Checkout button overlaps", kind: "Screenshot",
                note: "The checkout button overlaps the total on a small display.", time: "10:42 AM"),
            SNCapture(
                title: "Payment retry", kind: "Recording · 0:24",
                note: "The payment screen does not explain the retry state.", time: "10:39 AM"),
            SNCapture(
                title: "Delivery options", kind: "Screenshot",
                note: "The selected delivery option is hard to distinguish.", time: "10:35 AM"),
        ]
    }
    private static var today: String {
        Date.now.formatted(.dateTime.day().month(.abbreviated).year().locale(Locale(identifier: "en_AU")))
    }
    func start() {
        guard current == nil else { return }
        current = SNProject(
            name: "Test · \(SNDesignStore.today)", app: "New project", date: SNDesignStore.today, symbol: "folder",
            captures: [])
    }
    func open(_ project: SNProject) {
        focusedProjectID = project.id
        sheet = .project
    }
    func add(kind: String) {
        if current == nil { start() }
        current?.captures.insert(
            SNCapture(
                title: kind == "Screenshot" ? "Screenshot with note" : "Screen recording", kind: kind,
                note: note.isEmpty ? "No note added." : note, time: "Just now"), at: 0)
        current?.revision += 1
        sampleSelected = false
        note = ""
        isRecording = false
        sheet = nil
        tab = .projects
        message = "Sample capture saved to the current project."
    }
    func finish() {
        guard !isRecording, var project = current else {
            message = "Stop and save the recording before finishing."
            return
        }
        project.date = SNDesignStore.today
        past.insert(project, at: 0)
        current = nil
        sheet = nil
        message = "Project finished. All records are in Past projects."
    }
    func beginExport(_ project: SNProject, finish: Bool = false) {
        exportProjectID = project.id
        exportFinish = finish
        generatedReport = nil
        message = ""
        sheet = .export
    }
    func generate() {
        guard let project = projects.first(where: { $0.id == exportProjectID }), !project.captures.isEmpty else {
            return
        }
        let report = SNReport(
            projectID: project.id, project: project.name, revision: project.revision, count: project.captures.count,
            date: "\(SNDesignStore.today) · Just now")
        reports.insert(report, at: 0)
        generatedReport = report
    }
    func shareCompleted() {
        guard let report = generatedReport else { return }
        guard let source = projects.first(where: { $0.id == report.projectID }), source.revision == report.revision
        else {
            message = "Project changed. Generate an updated report before sharing."
            return
        }
        if exportFinish {
            guard let project = current, project.id == report.projectID, project.revision == report.revision,
                !isRecording
            else {
                message = "Project changed. Generate an updated report before finishing."
                return
            }
            finish()
        } else {
            sheet = nil
            message = "Simulated share completed. Project remains unchanged."
        }
    }
    func replayGuide() {
        tab = .projects
        chooser = false
        guideStep = 0
        guideStarted = .now
        guideClicks = 0
    }
    func advanceGuide(skip: Bool = false) {
        if guideStarted == nil { guideStarted = .now }
        guideClicks += 1
        if skip || guideStep == 1 {
            let seconds = Date.now.timeIntervalSince(guideStarted ?? .now)
            guideResult =
                "\(skip ? "Skipped" : "Completed") · \(guideClicks) taps · \(String(format: "%.1f", seconds)) s"
            guideStep = nil
        } else {
            guideStep = 1
        }
    }
}
