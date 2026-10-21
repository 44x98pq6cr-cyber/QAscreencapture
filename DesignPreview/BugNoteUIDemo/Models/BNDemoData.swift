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

@MainActor
final class BNDemoStore: ObservableObject {
    @Published var projectName = "Aurora"
    @Published var activeSessionName = "Checkout flow"
    @Published var sessionIsActive = true
    @Published var issues: [BNDemoIssue] = [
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

    func updateIssue(_ updated: BNDemoIssue) {
        guard let index = issues.firstIndex(where: { $0.id == updated.id }) else { return }
        issues[index] = updated
    }

    func addSampleIssue() {
        let next = (issues.map(\.issueNumber).max() ?? 0) + 1
        issues.insert(.init(issueNumber: next,
                            title: "Untitled issue #\(next)", summary: "New issue — add your observations.",
                            description: "", transcript: "", severity: .unset), at: 0)
    }
}
