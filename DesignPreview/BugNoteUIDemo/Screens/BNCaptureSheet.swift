import SwiftUI

struct BNCaptureSheet: View {
    @EnvironmentObject private var store: BNDemoStore
    @Environment(\.dismiss) private var dismiss
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: BNSpace.lg) {
                Text("Add screenshot").font(.title.bold()).foregroundStyle(BNColor.text)
                Text("Design demo. Save an example or cancel to return to your current test.")
                    .font(.body).foregroundStyle(BNColor.secondary)
                BNSampleScreenshot(showAnnotation: false)
                BNPrimaryButton(title: "Save sample capture", symbol: "checkmark") {
                    store.addSampleIssue()
                    dismiss()
                }
                BNSecondaryButton(title: "Cancel screenshot", symbol: "xmark") { dismiss() }
            }.padding(BNSpace.xl).frame(maxWidth: 640).frame(maxWidth: .infinity)
        }.background(BNColor.background)
    }
}
