import SwiftUI

/// The offscreen study uses this simple shell; iOS uses its native TabView.
struct BNDesktopRoot: View {
    @State private var selectedTab: BNTab = .home
    var body: some View {
        BNTabContent(tab: selectedTab, onShowCaptures: showCaptures)
            .safeAreaInset(edge: .bottom, spacing: 0) { BNBottomNavigation(selection: $selectedTab) }
    }
    private func showCaptures() { selectedTab = .issues }
}
