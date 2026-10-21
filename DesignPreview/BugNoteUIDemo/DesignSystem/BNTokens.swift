import SwiftUI
#if os(macOS)
import AppKit
#endif

// iOS uses named assets; the matching macOS palette supports offscreen inspection.
enum BNColor {
#if os(macOS)
    static let background = adaptive(0xFFFFFF, 0x121210)
    static let surface = adaptive(0xFFFFFF, 0x1C1C18)
    static let surfaceMuted = adaptive(0xFAFAF7, 0x24241F)
    static let text = adaptive(0x171713, 0xF7F7F0)
    static let secondary = adaptive(0x62625A, 0xBEBEB2)
    static let primary = adaptive(0xFFD928, 0xFFD928)
    static let accent = adaptive(0x655100, 0xFFE15C)
    static let border = adaptive(0xE5E5DD, 0x414139)
    static let accentSubtle = adaptive(0xFFF6CC, 0x383219)
    static let success = adaptive(0x28744D, 0x8FD5A6)
    static let successSubtle = adaptive(0xEDF6ED, 0x24392A)
    static let danger = adaptive(0xAA3027, 0xFFABA0)
    static let dangerSubtle = adaptive(0xFFF0EB, 0x422722)
    static let warning = adaptive(0x775A00, 0xFFE15C)
    static let warningSubtle = adaptive(0xFFF6CC, 0x383219)
    static let primaryButtonText = adaptive(0x171713, 0x171713)

    private static func adaptive(_ light: UInt32, _ dark: UInt32) -> Color {
        Color(nsColor: NSColor(name: nil) { appearance in
            let value = appearance.bestMatch(from: [.darkAqua, .aqua]) == .darkAqua ? dark : light
            return NSColor(srgbRed: Double((value >> 16) & 0xFF) / 255,
                           green: Double((value >> 8) & 0xFF) / 255,
                           blue: Double(value & 0xFF) / 255, alpha: 1)
        })
    }
#else
    static let background = Color("BNBackground")
    static let surface = Color("BNSurface")
    static let surfaceMuted = Color("BNSurfaceMuted")
    static let text = Color("BNText")
    static let secondary = Color("BNTextSecondary")
    static let primary = Color("BNPrimary")
    static let accent = Color("BNAccent")
    static let border = Color("BNBorder")
    static let accentSubtle = Color("BNAccentSubtle")
    static let success = Color("BNSuccess")
    static let successSubtle = Color("BNSuccessSubtle")
    static let danger = Color("BNDanger")
    static let dangerSubtle = Color("BNDangerSubtle")
    static let warning = Color("BNWarning")
    static let warningSubtle = Color("BNWarningSubtle")
    static let primaryButtonText = Color("BNPrimaryButtonText")
#endif
}

enum BNSpace {
    static let xxs: CGFloat = 4
    static let xs: CGFloat = 8
    static let sm: CGFloat = 12
    static let md: CGFloat = 16
    static let lg: CGFloat = 20
    static let xl: CGFloat = 24
    static let xxl: CGFloat = 32
}

enum BNRadius {
    static let small: CGFloat = 8
    static let button: CGFloat = 16
    static let card: CGFloat = 20
    static let sheet: CGFloat = 24
}

enum BNType {
    // Semantic styles scale with Dynamic Type; the poster is not a pixel layout.
    static let largeTitle: Font = .system(.largeTitle, weight: .bold)
    static let editorial: Font = .system(.largeTitle, weight: .bold)
    static let title: Font = .system(.title2, weight: .bold)
    static let section: Font = .system(.headline, weight: .semibold)
    static let metric: Font = .system(.title2, weight: .bold)
    static let eyebrow: Font = .system(.caption, weight: .semibold)
    static let body: Font = .system(.body)
    static let callout: Font = .system(.callout)
    static let subhead: Font = .system(.subheadline)
    static let caption: Font = .system(.caption)
    static let caption2: Font = .system(.caption2)
}

struct BNTapTarget: ViewModifier {
    func body(content: Content) -> some View {
        content.frame(minWidth: 44, minHeight: 44).contentShape(Rectangle())
    }
}

extension View {
    func bnTapTarget() -> some View { modifier(BNTapTarget()) }
}
