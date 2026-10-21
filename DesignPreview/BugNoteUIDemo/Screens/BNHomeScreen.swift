import SwiftUI

struct BNHomeScreen: View {
    @EnvironmentObject private var store: BNDemoStore
    let onIssueTap: (BNDemoIssue) -> Void
    // Kept for the existing offscreen renderer; new tests start only when there is no current test.
    let onNewSession: () -> Void
    let onSeeAll: () -> Void
    @State private var showingCapture = false
    @State private var showingFinish = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: BNSpace.lg) {
                HStack(spacing: BNSpace.xs) {
                    BNBrandMark(width: 28)
                    Text("QAClipbook").font(.headline).foregroundStyle(BNColor.text)
                    Spacer(minLength: 0)
                }
                HStack(spacing: BNSpace.sm) {
                    NavigationLink { BNHistoryScreen() } label: {
                        BNUtilityLabel(title: "History", symbol: "clock.arrow.circlepath")
                    }
                    NavigationLink { BNSettingsScreen() } label: {
                        BNUtilityLabel(title: "Settings", symbol: "gearshape")
                    }
                }.buttonStyle(.plain)
                if store.sessionIsActive {
                    HStack(alignment: .center, spacing: BNSpace.sm) {
                        VStack(alignment: .leading, spacing: BNSpace.xs) {
                            Text("Current test").font(.largeTitle.bold()).tracking(-0.8)
                                .fixedSize(horizontal: false, vertical: true)
                            Text(store.activeSessionName).font(.subheadline).foregroundStyle(BNColor.secondary)
                        }
                        Spacer(minLength: 0)
                        BNClipbookSketch().scaleEffect(0.72).frame(width: 90, height: 80)
                    }.foregroundStyle(BNColor.text)
                    BNDivider()
                    VStack(alignment: .leading, spacing: BNSpace.sm) {
                        HStack(spacing: BNSpace.sm) {
                            Text("Captured issues (\(store.issues.count))").font(.headline).foregroundStyle(BNColor.text)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .accessibilityAddTraits(.isHeader)
                            NavigationLink { BNReportsScreen() } label: {
                                BNUtilityLabel(title: "Export report", symbol: "square.and.arrow.up")
                            }.buttonStyle(.plain).frame(maxWidth: 160)
                        }
                        Text("Exporting keeps this test active.")
                            .font(.subheadline).foregroundStyle(BNColor.secondary)
                        if store.issues.isEmpty {
                            Text("No screenshots yet. Add one when you find an issue.")
                                .font(.body).foregroundStyle(BNColor.secondary)
                        } else {
                            ForEach(store.issues) { issue in
                                Button { onIssueTap(issue) } label: { BNCaptureRow(issue: issue) }
                                    .buttonStyle(.plain)
                                    .padding(.horizontal, BNSpace.sm)
                                    .overlay(RoundedRectangle(cornerRadius: BNRadius.small)
                                        .strokeBorder(BNColor.border, lineWidth: 1))
                            }
                        }
                    }
                } else {
                    VStack(alignment: .leading, spacing: BNSpace.md) {
                        BNClipbookSketch()
                        Text("No current test").font(.largeTitle.bold()).foregroundStyle(BNColor.text)
                            .fixedSize(horizontal: false, vertical: true)
                        Text(LocalizedStringKey(store.history.isEmpty
                             ? "Start a test now, or add a screenshot to begin when it saves."
                             : "Finished tests stay in History. Start a test or add your next screenshot."))
                            .font(.body).foregroundStyle(BNColor.secondary)
                    }
                }
                BNPreviewNotice()
            }
            .padding(BNSpace.xl).frame(maxWidth: 640).frame(maxWidth: .infinity)
        }
        .background(BNColor.background)
        .safeAreaInset(edge: .bottom, spacing: 0) { homeActions }
        .sheet(isPresented: $showingCapture) { BNCaptureSheet() }
        .sheet(isPresented: $showingFinish) { BNFinishTestSheet() }
    }

    private var homeActions: some View {
        VStack(spacing: BNSpace.sm) {
            if store.sessionIsActive {
                BNPrimaryButton(title: "Add screenshot", symbol: "plus.viewfinder") { showingCapture = true }
                BNSecondaryButton(title: "Finish test", symbol: "checkmark.circle") { showingFinish = true }
            } else {
                BNPrimaryButton(title: "Start test", symbol: "plus", action: store.startTest)
                BNSecondaryButton(title: "Add screenshot", symbol: "plus.viewfinder") { showingCapture = true }
            }
        }
        .padding(.horizontal, BNSpace.xl).padding(.vertical, BNSpace.sm)
        .frame(maxWidth: 640).frame(maxWidth: .infinity)
        .background(BNColor.background)
        .overlay(alignment: .top) { BNDivider() }
    }
}
