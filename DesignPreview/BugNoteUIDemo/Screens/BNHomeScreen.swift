import SwiftUI

struct BNHomeScreen: View {
    @EnvironmentObject private var store: BNDemoStore
    let onIssueTap: (BNDemoIssue) -> Void
    let onNewSession: () -> Void
    let onSeeAll: () -> Void

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: BNSpace.xl) {
                HStack(spacing: BNSpace.xs) {
                    BNBrandMark(width: 28)
                    Text("QAClipbook").font(.headline).foregroundStyle(BNColor.text)
                    Spacer(minLength: 0)
                }
                HStack(alignment: .center, spacing: BNSpace.xs) {
                    VStack(alignment: .leading, spacing: BNSpace.xs) {
                        Text("Sessions").font(.largeTitle.bold()).tracking(-0.8)
                            .foregroundStyle(BNColor.text).fixedSize(horizontal: false, vertical: true)
                        Text("Review captures, then keep testing.")
                            .font(.subheadline).foregroundStyle(BNColor.secondary)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    Spacer(minLength: 0)
                    BNClipbookSketch()
                }
                BNActiveSession(onReview: onSeeAll, onNewSession: onNewSession)
                BNDivider()
                VStack(alignment: .leading, spacing: BNSpace.xs) {
                    BNSectionHeading(title: "Latest captures", actionTitle: "View all", action: onSeeAll)
                    ForEach(Array(store.issues.prefix(2).enumerated()), id: \.element.id) { index, issue in
                        Button { onIssueTap(issue) } label: {
                            BNCaptureRow(issue: issue)
                        }.buttonStyle(.plain)
                        if index == 0 { BNDivider() }
                    }
                }
                BNPreviewNotice()
            }
            .padding(BNSpace.xl)
            .frame(maxWidth: 640).frame(maxWidth: .infinity)
        }.background(BNColor.background)
    }
}
