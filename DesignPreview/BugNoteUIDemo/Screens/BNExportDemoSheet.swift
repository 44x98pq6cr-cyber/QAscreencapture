import SwiftUI

/// Explicit simulation controls, never a fake PDF success or a system share-sheet imitation.
struct BNExportDemoSheet: View {
    @EnvironmentObject private var store: BNDemoStore
    @Environment(\.dismiss) private var dismiss
    let finishesTest: Bool
    let snapshot: BNDemoTest
    let revision: UUID
    var onFinished: () -> Void = {}
    @State private var notice: String?

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: BNSpace.lg) {
                Text("Export simulation").font(.title.bold()).foregroundStyle(BNColor.text)
                Text("No PDF is created or shared. Choose an outcome to test this flow.")
                    .font(.body).foregroundStyle(BNColor.secondary)
                Text(snapshot.name).font(.headline).foregroundStyle(BNColor.text)
                Text("\(snapshot.issues.count) captured issues").font(.subheadline).foregroundStyle(BNColor.secondary)
                if let notice {
                    Label(LocalizedStringKey(notice), systemImage: "exclamationmark.circle")
                        .font(.body).foregroundStyle(BNColor.danger)
                }
                BNPrimaryButton(title: "Simulate successful export", symbol: "checkmark") {
                    if finishesTest {
                        if store.finishTest(expectedRevision: revision) {
                            dismiss()
                            onFinished()
                        } else {
                            notice = "Your current test changed. Return and create a new export before finishing."
                        }
                    } else {
                        dismiss()
                    }
                }
                BNSecondaryButton(title: "Simulate export failure", symbol: "exclamationmark.triangle") {
                    notice = finishesTest
                        ? "Export failed. Your current test has not been finished. Return to retry or keep testing."
                        : "Export failed. Your saved test is unchanged. Try again or cancel."
                }
                BNSecondaryButton(title: "Cancel export", symbol: "xmark") { dismiss() }
                Text("Cancelling or failing an export never finishes the current test.")
                    .font(.subheadline).foregroundStyle(BNColor.secondary)
            }.padding(BNSpace.xl).frame(maxWidth: 640).frame(maxWidth: .infinity)
        }.background(BNColor.background)
    }
}
