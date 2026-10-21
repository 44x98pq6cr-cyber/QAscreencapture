import SwiftUI

struct BNIssuesScreen: View {
    @EnvironmentObject private var store: BNDemoStore
    let onIssueTap: (BNDemoIssue) -> Void
    @State private var filter = "All"
    private var visible: [BNDemoIssue] {
        filter == "All" ? store.issues : store.issues.filter { $0.severity.rawValue == filter }
    }
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: BNSpace.xl) {
                HStack {
                    Text("Captured issues").font(.largeTitle.bold()).foregroundStyle(BNColor.text)
                        .accessibilityAddTraits(.isHeader)
                    Spacer(minLength: 0)
                }
                VStack(alignment: .leading, spacing: BNSpace.xs) {
                    Text(store.activeSessionName).font(.headline).foregroundStyle(BNColor.text)
                    Text("\(store.projectName) · \(store.issues.count) sample captures")
                        .font(.subheadline).foregroundStyle(BNColor.secondary)
                }
                ScrollView(.horizontal) {
                    HStack(spacing: BNSpace.sm) {
                        ForEach(["All", "High", "Medium", "Low", "Unset", "Critical"], id: \.self) { option in
                            Button { filter = option } label: {
                                Text(LocalizedStringKey(option)).font(.subheadline)
                                    .padding(.horizontal, BNSpace.md).frame(minHeight: 44)
                                    .foregroundStyle(filter == option ? BNColor.background : BNColor.text)
                                    .background(filter == option ? BNColor.text : Color.clear)
                                    .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
                            }
                            .buttonStyle(.plain).accessibilityAddTraits(filter == option ? [.isSelected] : [])
                        }
                    }
                }.scrollIndicators(.hidden)
                VStack(spacing: 0) {
                    if visible.isEmpty {
                        ContentUnavailableView("No matching issues", systemImage: "line.3.horizontal.decrease",
                                               description: Text("Choose another severity to see more examples."))
                    } else {
                        ForEach(Array(visible.enumerated()), id: \.element.id) { index, issue in
                            Button { onIssueTap(issue) } label: {
                                VStack(alignment: .leading, spacing: BNSpace.xs) {
                                    BNCaptureRow(issue: issue)
                                    Text(issue.summary).font(.subheadline).foregroundStyle(BNColor.secondary)
                                        .multilineTextAlignment(.leading).padding(.leading, 46)
                                }.padding(.bottom, BNSpace.md).contentShape(Rectangle())
                            }.buttonStyle(.plain)
                            if index < visible.count - 1 { BNDivider() }
                        }
                    }
                }
                BNPrimaryButton(title: "Add example issue", symbol: "plus", action: store.addSampleIssue)
                BNPreviewNotice()
            }
            .padding(BNSpace.xl).frame(maxWidth: 640).frame(maxWidth: .infinity)
        }.background(BNColor.background)
    }
}
