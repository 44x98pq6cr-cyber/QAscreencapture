import SwiftUI

@main
struct BugNoteUIDemoApp: App {
    @StateObject private var store = BNDemoStore()

    var body: some Scene {
        WindowGroup {
            BNRootView()
                .environmentObject(store)
                .tint(BNColor.text)
        }
    }
}
