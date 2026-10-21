import SwiftUI

struct BNPanel<Content: View>: View {
    let content: Content
    init(@ViewBuilder content: () -> Content) { self.content = content() }
    var body: some View {
        content.padding(BNSpace.lg)
            .background(BNColor.surface, in: RoundedRectangle(cornerRadius: BNRadius.card))
            .overlay(RoundedRectangle(cornerRadius: BNRadius.card).strokeBorder(BNColor.border, lineWidth: 1))
    }
}

struct BNPrimaryButton: View {
    let title: String
    var symbol: String = "plus"
    let action: () -> Void
    var body: some View {
        Button(action: action) {
            Label(LocalizedStringKey(title), systemImage: symbol)
                .font(.headline)
                .multilineTextAlignment(.center)
                .padding(.horizontal, BNSpace.md).padding(.vertical, BNSpace.sm)
                .frame(maxWidth: .infinity, minHeight: 54)
                .foregroundStyle(BNColor.primaryButtonText)
                .background(BNColor.primary, in: RoundedRectangle(cornerRadius: BNRadius.button))
        }
        .buttonStyle(.plain)
        .accessibilityIdentifier("bn-primary-\(title.replacingOccurrences(of: " ", with: "-"))")
    }
}

struct BNSecondaryButton: View {
    let title: String
    var symbol: String = "square.and.arrow.up"
    let action: () -> Void
    var body: some View {
        Button(action: action) {
            Label(LocalizedStringKey(title), systemImage: symbol).font(.headline)
                .multilineTextAlignment(.center)
                .padding(.horizontal, BNSpace.md).padding(.vertical, BNSpace.sm)
                .frame(maxWidth: .infinity, minHeight: 48)
                .foregroundStyle(BNColor.text)
                .background(BNColor.background, in: RoundedRectangle(cornerRadius: BNRadius.button))
                .overlay(RoundedRectangle(cornerRadius: BNRadius.button).strokeBorder(BNColor.text, lineWidth: 1.5))
        }.buttonStyle(.plain)
    }
}

struct BNIconButton: View {
    let systemName: String
    let label: String
    let action: () -> Void
    var body: some View {
        Button(action: action) {
            Label(LocalizedStringKey(label), systemImage: systemName).labelStyle(.iconOnly)
                .font(.title3).foregroundStyle(BNColor.text)
                .frame(width: 48, height: 48)
                .background(BNColor.background, in: RoundedRectangle(cornerRadius: BNRadius.small))
                .overlay(RoundedRectangle(cornerRadius: BNRadius.small).strokeBorder(BNColor.text, lineWidth: 1.5))
                .contentShape(Rectangle())
        }.buttonStyle(.plain)
    }
}

struct BNSectionHeading: View {
    let title: String
    var actionTitle: String? = nil
    var action: (() -> Void)? = nil
    var body: some View {
        HStack(alignment: .firstTextBaseline, spacing: BNSpace.sm) {
            Text(LocalizedStringKey(title)).font(.headline).foregroundStyle(BNColor.text)
                .accessibilityAddTraits(.isHeader)
            Spacer(minLength: 8)
            if let actionTitle, let action {
                Button(action: action) {
                    Text(LocalizedStringKey(actionTitle)).font(.subheadline.bold())
                        .foregroundStyle(BNColor.text).padding(.horizontal, BNSpace.sm)
                        .frame(minHeight: 48)
                        .overlay(RoundedRectangle(cornerRadius: BNRadius.small).strokeBorder(BNColor.text, lineWidth: 1.5))
                }.buttonStyle(.plain)
            }
        }
    }
}

struct BNDivider: View {
    var body: some View { Rectangle().fill(BNColor.border).frame(height: 1).accessibilityHidden(true) }
}

struct BNPreviewNotice: View {
    var body: some View {
        Label("Design preview · Sample data", systemImage: "info.circle")
            .font(.footnote).foregroundStyle(BNColor.secondary)
            .frame(maxWidth: .infinity, alignment: .leading)
    }
}

struct BNSeverityBadge: View {
    let severity: BNSeverity
    var body: some View {
        Label(LocalizedStringKey(severity.rawValue), systemImage: symbol)
            .font(.footnote.bold())
            .foregroundStyle(foreground)
            .accessibilityElement(children: .combine)
    }
    private var symbol: String {
        switch severity {
        case .critical: "exclamationmark.octagon.fill"
        case .high: "exclamationmark.circle.fill"
        case .medium: "equal.circle"
        case .low: "arrow.down.circle"
        case .unset: "circle.dashed"
        }
    }
    private var foreground: Color {
        switch severity {
        case .unset, .low: BNColor.secondary
        case .medium: BNColor.warning
        case .high, .critical: BNColor.danger
        }
    }
}

struct BNProjectIcon: View {
    let symbol: String
    var body: some View {
        Image(systemName: symbol).font(.title3).foregroundStyle(BNColor.text)
            .frame(width: 40, height: 44).accessibilityHidden(true)
    }
}

struct BNMetric: View {
    let value: String
    let label: String
    var body: some View {
        HStack(spacing: BNSpace.xs) {
            Text(value).font(.headline).monospacedDigit()
            Text(LocalizedStringKey(label)).font(.subheadline)
        }.foregroundStyle(BNColor.text).accessibilityElement(children: .combine)
    }
}
