import SwiftUI

/// Compatibility wrapper for old preview callers; it does not create a tab hierarchy.
struct BNTabContent: View {
    let tab: BNTab
    var onShowCaptures: (() -> Void)? = nil
    var body: some View { BNRootView() }
}
