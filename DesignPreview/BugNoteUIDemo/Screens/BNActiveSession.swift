import SwiftUI

/// Legacy preview entry point. Current-test actions now live directly on BNHomeScreen.
struct BNActiveSession: View {
    @EnvironmentObject private var store: BNDemoStore
    let onReview: () -> Void
    let onNewSession: () -> Void
    var body: some View {
        VStack(alignment: .leading, spacing: BNSpace.sm) {
            Text("Current test").font(.headline)
            Text(store.activeSessionName).font(.title2.bold())
            Text("\(store.issues.count) captured issues").font(.subheadline)
        }.foregroundStyle(BNColor.text)
    }
}
