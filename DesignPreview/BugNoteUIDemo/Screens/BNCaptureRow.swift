import SwiftUI

struct BNCaptureRow: View {
    let issue: BNDemoIssue
    var body: some View {
        HStack(alignment: .top, spacing: BNSpace.sm) {
            Image(systemName: "photo").font(.title3).foregroundStyle(BNColor.text)
                .frame(width: 34, height: 44).accessibilityHidden(true)
            VStack(alignment: .leading, spacing: BNSpace.xs) {
                Text(issue.title).font(.headline).foregroundStyle(BNColor.text)
                    .multilineTextAlignment(.leading).fixedSize(horizontal: false, vertical: true)
                HStack(spacing: BNSpace.sm) {
                    Text("#\(issue.issueNumber)").foregroundStyle(BNColor.secondary)
                    BNSeverityBadge(severity: issue.severity)
                }.font(.footnote)
            }
            Spacer(minLength: 0)
            Image(systemName: "chevron.right").font(.footnote).foregroundStyle(BNColor.secondary)
                .padding(.top, BNSpace.xs).accessibilityHidden(true)
        }
        .padding(.vertical, BNSpace.sm)
        .frame(maxWidth: .infinity, alignment: .leading).contentShape(Rectangle())
        .accessibilityElement(children: .combine)
    }
}
