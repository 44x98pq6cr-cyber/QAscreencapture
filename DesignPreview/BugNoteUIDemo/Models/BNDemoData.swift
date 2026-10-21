import Foundation
import Combine

enum BNSeverity: String, CaseIterable, Identifiable, Codable {
    case unset = "Unset"
    case low = "Low"
    case medium = "Medium"
    case high = "High"
    case critical = "Critical"
    var id: String { rawValue }
}

struct BNDemoIssue: Identifiable, Hashable {
    let id: UUID
    var title: String
    var summary: String
    var description: String
    var transcript: String
    var severity: BNSeverity
    var timestamp: Date
    var issueNumber: Int

    init(issueNumber: Int, title: String, summary: String, description: String,
         transcript: String, severity: BNSeverity, timestamp: Date = .now) {
        self.id = UUID()
        self.issueNumber = issueNumber
        self.title = title
        self.summary = summary
        self.description = description
        self.transcript = transcript
        self.severity = severity
        self.timestamp = timestamp
    }
}

struct BNDemoTest: Identifiable, Hashable {
    let id: UUID
    let name: String
    let finishedAt: Date
    var issues: [BNDemoIssue]
}

@MainActor
final class BNDemoStore: ObservableObject {
    @Published var projectName = "Aurora"
    @Published var activeSessionName = "Checkout flow"
    @Published private(set) var sessionIsActive = true
    @Published private(set) var revision = UUID()
    @Published private(set) var history: [BNDemoTest] = []
    @Published var issues: [BNDemoIssue] = BNDemoStore.sampleIssues()

    init() {
        history = [.init(id: UUID(), name: "Sign-in check", finishedAt: .now.addingTimeInterval(-86400),
                         issues: [.init(issueNumber: 1, title: "Validation message is missing",
                                        summary: "The form does not show a helpful message.",
                                        description: "Submitting an empty form does not show the required-field warning.",
                                        transcript: "When I submit an empty form there is no warning.", severity: .low)])]
    }

    func updateIssue(_ updated: BNDemoIssue, in historyID: UUID? = nil) {
        if let historyID {
            guard let test = history.firstIndex(where: { $0.id == historyID }),
                  let issue = history[test].issues.firstIndex(where: { $0.id == updated.id }) else { return }
            history[test].issues[issue] = updated
            return
        }
        guard sessionIsActive, let index = issues.firstIndex(where: { $0.id == updated.id }) else { return }
        issues[index] = updated
        revision = UUID()
    }

    func startTest() {
        guard !sessionIsActive else { return }
        activeSessionName = "Untitled test"
        issues = []
        sessionIsActive = true
        revision = UUID()
    }

    func addSampleIssue() {
        // The picker can be cancelled without creating a test. This demo creates it only on save.
        if !sessionIsActive { startTest() }
        let next = (issues.map(\.issueNumber).max() ?? 0) + 1
        issues.insert(.init(issueNumber: next,
                            title: "Checkout button does nothing", summary: "Tapping Pay leaves the checkout unchanged.",
                            description: "Tapped Pay. Checkout stays on the same screen.",
                            transcript: "I tapped Pay and nothing happened.", severity: .unset), at: 0)
        revision = UUID()
    }

    /// A value snapshot makes the demonstrated export boundary explicit.
    func snapshot() -> BNDemoTest {
        .init(id: UUID(), name: activeSessionName, finishedAt: .now, issues: issues)
    }

    @discardableResult
    func finishTest(expectedRevision: UUID? = nil) -> Bool {
        guard sessionIsActive else { return false }
        if let expectedRevision, expectedRevision != revision { return false }
        history.insert(snapshot(), at: 0)
        issues = []
        sessionIsActive = false
        revision = UUID()
        return true
    }

    private static func sampleIssues() -> [BNDemoIssue] {
        [
            .init(issueNumber: 1, title: "Checkout button does nothing", summary: "Tapping Pay leaves the checkout unchanged.",
                  description: "Tapped Pay after checking the order. The button shows a pressed state, but checkout stays on the same screen.",
                  transcript: "I tapped Pay on the checkout page. Nothing happened, and I could not finish the order.", severity: .high),
            .init(issueNumber: 2, title: "Delivery label overlaps", summary: "The delivery option covers its description.",
                  description: "The delivery label overlaps the description on a narrow screen.",
                  transcript: "The delivery label is covering the description.", severity: .medium),
            .init(issueNumber: 3, title: "Validation message is missing", summary: "The form does not show a helpful message.",
                  description: "Submitting an empty form does not show the required-field warning.",
                  transcript: "When I submit an empty form there is no warning.", severity: .low)
        ]
    }
}
