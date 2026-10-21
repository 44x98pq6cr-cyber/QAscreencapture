import SwiftUI

struct BNTabContent: View {
    let tab: BNTab
    var onShowCaptures: (() -> Void)? = nil
    @EnvironmentObject private var store: BNDemoStore
    @State private var openedIssue: BNDemoIssue?
    @State private var showingNewSession = false
    var body: some View {
        NavigationStack {
            Group {
                switch tab {
                case .home:
                    BNHomeScreen(onIssueTap: openIssue, onNewSession: newSession, onSeeAll: showCaptures)
                case .issues: BNIssuesScreen(onIssueTap: openIssue)
                case .reports: BNReportsScreen()
                case .settings: BNSettingsScreen()
                }
            }
            .background(BNColor.background.ignoresSafeArea())
            .navigationDestination(item: $openedIssue) { issue in BNIssueDetailScreen(issue: issue) }
            .sheet(isPresented: $showingNewSession) {
                BNNewSessionSheet()
#if os(iOS)
                    .presentationDetents([.medium])
#endif
            }
#if os(iOS)
            .toolbar(.hidden, for: .navigationBar)
#endif
        }
    }
    private func openIssue(_ issue: BNDemoIssue) { openedIssue = issue }
    private func newSession() { showingNewSession = true }
    private func showCaptures() { onShowCaptures?() }
}
