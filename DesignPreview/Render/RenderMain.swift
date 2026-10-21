#if os(macOS)
import AppKit
import SwiftUI

/// This renders design views offscreen on macOS. It is not an iOS screenshot or device validation.
@main
struct BugNoteDesignRenderer {
    @MainActor
    static func main() throws {
        guard CommandLine.arguments.count > 1 else { return }
        let output = URL(fileURLWithPath: CommandLine.arguments[1], isDirectory: true)
        try FileManager.default.createDirectory(at: output, withIntermediateDirectories: true)
        _ = NSApplication.shared
        NSApplication.shared.setActivationPolicy(.prohibited)
        let store = BNDemoStore()
        for variant in ["Light", "Dark", "Tinted"] {
            let icon = ZStack {
                BNColor.primary
                BNBrandMark(width: 720)
            }
            .frame(width: 1024, height: 1024)
            .environment(\.colorScheme, .light)
            .saturation(variant == "Tinted" ? 0 : 1)
            let renderer = ImageRenderer(content: icon)
            renderer.scale = 1
            guard let cgImage = renderer.cgImage,
                  let png = NSBitmapImageRep(cgImage: cgImage).representation(using: .png, properties: [:]) else {
                throw CocoaError(.fileWriteUnknown)
            }
            try png.write(to: output.appendingPathComponent("QAClipbook-Icon-\(variant).png"))
        }
        for dark in [false, true] {
            NSApplication.shared.appearance = NSAppearance(named: dark ? .darkAqua : .aqua)
            let theme = dark ? "dark" : "light"
            for screen in ["home", "finish", "history", "detail", "report", "settings"] {
                let view = DesignCanvas(screen: screen)
                    .environmentObject(store)
                    .environment(\.colorScheme, dark ? .dark : .light)
                    .frame(width: 393, height: 852)
                let path = output.appendingPathComponent("\(screen)-\(theme).png")
                try render(view, width: 393, height: 852, to: path)
                print(path.lastPathComponent)
            }
            try makeBoard(output: output, dark: dark)
        }
        NSApplication.shared.appearance = NSAppearance(named: .aqua)
        try render(DesignCanvas(screen: "home").environmentObject(store).environment(\.colorScheme, .light)
            .frame(width: 320, height: 740), width: 320, height: 740,
            to: output.appendingPathComponent("home-compact.png"))
        let finishedStore = BNDemoStore()
        _ = finishedStore.finishTest()
        try render(DesignCanvas(screen: "home").environmentObject(finishedStore).environment(\.colorScheme, .light)
            .frame(width: 393, height: 852), width: 393, height: 852,
            to: output.appendingPathComponent("home-finished-light.png"))
    }

    @MainActor
    private static func render<V: View>(_ view: V, width: CGFloat, height: CGFloat, to path: URL) throws {
        // NSHostingView also draws native ScrollView/TextField content,
        // which ImageRenderer intentionally omits on macOS.
        let frame = NSRect(x: 0, y: 0, width: width, height: height)
        let hosting = NSHostingView(rootView: view)
        hosting.frame = frame
        let window = NSWindow(contentRect: frame, styleMask: .borderless, backing: .buffered, defer: false)
        window.isReleasedWhenClosed = false
        window.contentView = hosting
        hosting.layoutSubtreeIfNeeded()
        window.displayIfNeeded()
        RunLoop.main.run(until: Date(timeIntervalSinceNow: 0.4))
        hosting.layoutSubtreeIfNeeded()
        guard let bitmap = hosting.bitmapImageRepForCachingDisplay(in: hosting.bounds) else {
            throw CocoaError(.fileWriteUnknown)
        }
        // Prime AppKit/SwiftUI drawing before taking the final cache snapshot.
        // A hidden hosting window can otherwise omit lazily drawn descendants.
        hosting.display()
        hosting.cacheDisplay(in: hosting.bounds, to: bitmap)
        RunLoop.main.run(until: Date(timeIntervalSinceNow: 0.2))
        hosting.needsDisplay = true
        hosting.display()
        hosting.cacheDisplay(in: hosting.bounds, to: bitmap)
        guard let png = bitmap.representation(using: .png, properties: [:]) else {
            throw CocoaError(.fileWriteUnknown)
        }
        try png.write(to: path)
        window.close()
    }

    @MainActor
    private static func makeBoard(output: URL, dark: Bool) throws {
        let theme = dark ? "dark" : "light"
        let board = NSImage(size: NSSize(width: 1299, height: 1030))
        board.lockFocus()
        let bg = dark ? NSColor(srgbRed: 0.06, green: 0.06, blue: 0.055, alpha: 1) : .white
        let text = dark ? NSColor.white : NSColor(srgbRed: 0.09, green: 0.09, blue: 0.075, alpha: 1)
        bg.setFill()
        NSRect(x: 0, y: 0, width: 1299, height: 1030).fill()
        ("QAClipbook / One current test" as NSString).draw(at: NSPoint(x: 36, y: 962),
            withAttributes: [.font: NSFont.systemFont(ofSize: 28, weight: .bold), .foregroundColor: text])
        ("macOS SwiftUI offscreen study · Sample data · Not iOS device screenshots" as NSString)
            .draw(at: NSPoint(x: 36, y: 932), withAttributes: [.font: NSFont.systemFont(ofSize: 13),
                .foregroundColor: text.withAlphaComponent(0.7)])
        for (index, entry) in [("home", "01 / HOME"), ("finish", "02 / FINISH"), ("history", "03 / HISTORY")].enumerated() {
            let x = CGFloat(36 + index * 417)
            (entry.1 as NSString).draw(at: NSPoint(x: x, y: 896),
                withAttributes: [.font: NSFont.systemFont(ofSize: 11, weight: .semibold),
                    .foregroundColor: text.withAlphaComponent(0.65)])
            guard let image = NSImage(contentsOf: output.appendingPathComponent("\(entry.0)-\(theme).png")) else {
                throw CocoaError(.fileReadCorruptFile)
            }
            image.draw(in: NSRect(x: x, y: 28, width: 393, height: 852))
        }
        board.unlockFocus()
        guard let tiff = board.tiffRepresentation,
              let bitmap = NSBitmapImageRep(data: tiff),
              let png = bitmap.representation(using: .png, properties: [:]) else {
            throw CocoaError(.fileWriteUnknown)
        }
        try png.write(to: output.appendingPathComponent("QAClipbook-v3-\(theme).png"))
    }
}

private struct DesignCanvas: View {
    let screen: String
    @EnvironmentObject private var store: BNDemoStore

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Text("9:41").font(.system(.subheadline, weight: .semibold))
                Spacer()
                Image(systemName: "cellularbars")
                Image(systemName: "wifi")
                Image(systemName: "battery.100percent")
            }
            .font(.system(.caption, weight: .semibold))
            .foregroundStyle(BNColor.text)
            .padding(.horizontal, 28)
            .frame(height: 44)
            .fixedSize(horizontal: false, vertical: true)
            .background(BNColor.background)
            .zIndex(2)
            NavigationStack {
              Group {
                switch screen {
                case "finish": BNFinishTestSheet()
                case "history": BNHistoryScreen()
                case "detail": BNIssueDetailScreen(issue: store.issues[0])
                case "report": BNReportsScreen()
                case "settings": BNSettingsScreen()
                default: BNHomeScreen(onIssueTap: { _ in }, onNewSession: {}, onSeeAll: {})
                }
              }
              .toolbar(.hidden)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .clipped()
            Capsule()
                .fill(BNColor.text)
                .frame(width: 128, height: 5)
                .padding(.top, 8)
                .padding(.bottom, 9)
                .frame(maxWidth: .infinity)
                .background(screen == "detail" ? BNColor.background : BNColor.surface)
        }
        .background(BNColor.background)
        .environment(\.locale, Locale(identifier: "en_AU"))
    }
}
#endif
