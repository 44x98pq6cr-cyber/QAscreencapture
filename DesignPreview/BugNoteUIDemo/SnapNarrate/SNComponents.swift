import SwiftUI

enum SNStyle {
    static let yellow = Color(red: 1, green: 0.85, blue: 0.08)
    static let surface = Color.primary.opacity(0.045)
}
struct SNAction: View {
    var title: String
    var symbol: String = ""
    var primary = false
    var action: () -> Void
    var body: some View {
        Button(action: action) {
            HStack(spacing: 10) {
                if !symbol.isEmpty { Image(systemName: symbol) }
                Text(verbatim: title).fontWeight(.semibold)
                Spacer(minLength: 0)
                if primary { Image(systemName: "arrow.right") }
            }.padding(.horizontal, 17).padding(.vertical, 16).frame(maxWidth: .infinity, minHeight: 50).background(
                primary ? SNStyle.yellow : SNStyle.surface, in: .rect(cornerRadius: 14)
            ).overlay {
                RoundedRectangle(cornerRadius: 14).stroke(Color.primary.opacity(primary ? 0 : 0.16), lineWidth: 1)
            }.foregroundStyle(primary ? Color.black : Color.primary)
        }.buttonStyle(.plain)
    }
}
struct SNBrand: View {
    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: "waveform").font(.system(size: 20, weight: .bold)).foregroundStyle(.black).frame(
                width: 36, height: 36
            ).background(SNStyle.yellow, in: .rect(cornerRadius: 10))
            Text(verbatim: "SnapNarrate").font(.system(.headline, design: .default, weight: .semibold))
            Spacer()
            Text(verbatim: "Preview").font(.caption).foregroundStyle(.secondary).padding(7).background(
                SNStyle.surface, in: .capsule)
        }
    }
}
struct SNProjectIcon: View {
    var symbol: String
    var accent = false
    var body: some View {
        Image(systemName: symbol).font(.system(size: 25, weight: .regular)).frame(width: 52, height: 56).background(
            accent ? SNStyle.yellow.opacity(0.12) : SNStyle.surface, in: .rect(cornerRadius: 14)
        ).accessibilityHidden(true)
    }
}
struct SNTabBar: View {
    @EnvironmentObject var store: SNDesignStore
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    var body: some View {
        HStack(spacing: 0) {
            tab(.projects)
            tab(.captures)
            Button {
                withAnimation(reduceMotion ? nil : .spring(response: 0.32, dampingFraction: 0.8)) {
                    store.chooser.toggle()
                }
            } label: {
                Image(systemName: store.chooser ? "xmark" : "plus").font(.system(size: 27, weight: .medium))
                    .foregroundStyle(.black).frame(width: 60, height: 60).background(SNStyle.yellow, in: .circle)
                    .overlay { Circle().stroke(.black.opacity(0.04)) }
            }.buttonStyle(.plain).accessibilityLabel(store.chooser ? "Close capture menu" : "Add capture").padding(
                .horizontal, 4)
            tab(.reports)
            tab(.settings)
        }.padding(.horizontal, 8).padding(.vertical, 8).background(.ultraThinMaterial, in: .rect(cornerRadius: 29))
            .overlay { RoundedRectangle(cornerRadius: 29).stroke(.primary.opacity(0.06), lineWidth: 0.5) }.shadow(
                color: .black.opacity(0.08), radius: 18, y: 5
            ).overlay {
                if store.guideStep == 0 {
                    Circle().stroke(SNStyle.yellow, lineWidth: 4).frame(width: 72, height: 72).allowsHitTesting(false)
                }
            }
    }
    private func tab(_ item: SNTab) -> some View {
        Button {
            store.tab = item
            store.chooser = false
            if item == .captures { store.captureFilter = nil }
            if item == .reports { store.reportFilter = nil }
        } label: {
            VStack(spacing: 4) {
                Image(systemName: store.tab == item && item == .projects ? "folder.fill" : item.symbol).font(
                    .system(size: 21, weight: store.tab == item ? .semibold : .regular))
                Text(verbatim: item.rawValue).font(.caption).fontWeight(store.tab == item ? .semibold : .regular)
                Capsule().fill(store.tab == item ? SNStyle.yellow : .clear).frame(width: 12, height: 3)
            }.foregroundStyle(store.tab == item ? Color.primary : Color.secondary).frame(
                maxWidth: .infinity, minHeight: 55
            ).contentShape(.rect)
        }.buttonStyle(.plain).accessibilityAddTraits(store.tab == item ? .isSelected : [])
    }
}
struct SNCaptureRow: View {
    var capture: SNCapture
    var project: String
    var body: some View {
        HStack(spacing: 13) {
            SNProjectIcon(symbol: capture.kind.hasPrefix("Recording") ? "video" : "photo")
            VStack(alignment: .leading, spacing: 5) {
                Text(verbatim: capture.title).font(.headline)
                Text(verbatim: project).font(.subheadline).foregroundStyle(.secondary)
                Text(verbatim: "\(capture.kind) · \(capture.time)").font(.caption).foregroundStyle(.secondary)
            }
            Spacer(minLength: 0)
            Image(systemName: "chevron.right").font(.caption).foregroundStyle(.secondary)
        }.padding(.vertical, 10).contentShape(.rect)
    }
}
