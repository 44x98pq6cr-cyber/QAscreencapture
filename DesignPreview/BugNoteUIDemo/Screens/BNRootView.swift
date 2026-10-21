import SwiftUI

struct BNRootView: View {
    @State private var openedIssue: BNDemoIssue?
    var body: some View {
        NavigationStack {
            BNHomeScreen(onIssueTap: { openedIssue = $0 }, onNewSession: {}, onSeeAll: {})
                .navigationDestination(item: $openedIssue) { issue in BNIssueDetailScreen(issue: issue) }
#if os(iOS)
                .toolbar(.hidden, for: .navigationBar)
#endif
        }.tint(BNColor.text)
    }
}

// Renderer compatibility only. The redesigned product has no tab bar.
enum BNTab: String, CaseIterable, Identifiable {
    case home = "Current test", issues = "Captures", reports = "Reports", settings = "Settings"
    var id: String { rawValue }
}

struct BNBottomNavigation: View {
    @Binding var selection: BNTab
    var body: some View { EmptyView() }
}
