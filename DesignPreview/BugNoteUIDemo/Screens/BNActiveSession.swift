import SwiftUI

struct BNActiveSession: View {
    @EnvironmentObject private var store: BNDemoStore
    let onReview: () -> Void
    let onNewSession: () -> Void
    var body: some View {
        VStack(alignment: .leading, spacing: BNSpace.md) {
            HStack(spacing: BNSpace.xs) {
                Image(systemName: store.sessionIsActive ? "checkmark.circle" : "pause.circle")
                    .foregroundStyle(store.sessionIsActive ? BNColor.success : BNColor.secondary)
                Text(LocalizedStringKey(store.sessionIsActive ? "Active sample session" : "Paused sample session"))
                    .foregroundStyle(BNColor.secondary)
                Spacer(minLength: 0)
            }.font(.subheadline)
            VStack(alignment: .leading, spacing: BNSpace.xs) {
                Text(store.activeSessionName).font(.title2.bold()).foregroundStyle(BNColor.text)
                Text("\(store.projectName) · v2.3.0 (452)")
                    .font(.subheadline).foregroundStyle(BNColor.secondary)
            }
            HStack(spacing: BNSpace.xl) {
                Label("\(store.issues.count) captures", systemImage: "rectangle.on.rectangle")
                Label("28 min", systemImage: "clock")
            }.font(.subheadline).foregroundStyle(BNColor.text)
            BNPrimaryButton(title: "Review captured issues", symbol: "arrow.right", action: onReview)
            ViewThatFits(in: .horizontal) {
                HStack { sessionToggle; Spacer(); newSession }
                VStack(alignment: .leading, spacing: BNSpace.xs) { sessionToggle; newSession }
            }
        }
    }

    private var sessionToggle: some View {
        Button(action: toggleSession) {
            Label(LocalizedStringKey(store.sessionIsActive ? "Pause sample session" : "Resume sample session"),
                  systemImage: store.sessionIsActive ? "pause" : "play")
                .font(.subheadline).foregroundStyle(BNColor.text).bnTapTarget()
        }.buttonStyle(.plain).accessibilityIdentifier("toggle-session")
    }
    private var newSession: some View {
        Button(action: onNewSession) {
            Label("New session", systemImage: "plus").font(.subheadline)
                .foregroundStyle(BNColor.text).bnTapTarget()
        }.buttonStyle(.plain)
    }
    private func toggleSession() { store.sessionIsActive.toggle() }
}
