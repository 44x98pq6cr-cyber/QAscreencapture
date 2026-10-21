import SwiftUI

@main
struct BugNoteUIDemoApp: App {
    @StateObject private var store = SNDesignStore()
    @AppStorage("SnapNarrate.Design.QuickTourSeen") private var quickTourSeen = false

    var body: some Scene {
        WindowGroup {
            SNRootView()
                .environmentObject(store)
                .tint(.primary)
                .onAppear {
                    if !quickTourSeen && store.guideStep == nil { store.replayGuide() }
                }
                .onChange(of: store.guideStep) { previous, next in
                    if previous != nil && next == nil { quickTourSeen = true }
                }
        }
    }
}
