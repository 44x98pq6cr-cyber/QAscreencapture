#if os(macOS)
    import AppKit
    import SwiftUI

    /// macOS offscreen design study; no iOS simulator or capture APIs are used.
    @main
    struct SnapNarrateDesignRenderer {
        @MainActor
        static func main() throws {
            guard CommandLine.arguments.count > 1 else { return }
            let output = URL(fileURLWithPath: CommandLine.arguments[1], isDirectory: true)
            try FileManager.default.createDirectory(at: output, withIntermediateDirectories: true)
            _ = NSApplication.shared
            NSApplication.shared.setActivationPolicy(.prohibited)
            for variant in ["Light", "Dark", "Tinted"] {
                let icon = ZStack {
                    Color(red: 1, green: 0.85, blue: 0.15)
                    Image(systemName: "waveform").font(.system(size: 520, weight: .semibold)).foregroundStyle(
                        Color.black)
                }.frame(width: 1024, height: 1024).environment(\.colorScheme, .light)
                    .saturation(variant == "Tinted" ? 0 : 1)
                let renderer = ImageRenderer(content: icon)
                renderer.scale = 1
                guard let cg = renderer.cgImage,
                    let png = NSBitmapImageRep(cgImage: cg).representation(using: .png, properties: [:])
                else {
                    throw CocoaError(.fileWriteUnknown)
                }
                try png.write(to: output.appendingPathComponent("SnapNarrate-Icon-\(variant).png"))
            }
            for dark in [false, true] {
                NSApplication.shared.appearance = NSAppearance(named: dark ? .darkAqua : .aqua)
                let theme = dark ? "dark" : "light"
                for page in ["projects", "captures", "reports", "settings", "chooser", "guide"] {
                    let store = SNDesignStore()
                    switch page {
                    case "captures": store.tab = .captures
                    case "reports": store.tab = .reports
                    case "settings": store.tab = .settings
                    case "chooser": store.chooser = true
                    case "guide": store.guideStep = 0
                    default: break
                    }
                    try render(
                        SNDesignCanvas().environmentObject(store).environment(\.colorScheme, dark ? .dark : .light)
                            .frame(width: 393, height: 852), width: 393, height: 852,
                        to: output.appendingPathComponent("\(page)-\(theme).png"))
                    print("\(page)-\(theme).png")
                }
                try makeBoard(output: output, dark: dark)
            }
            NSApplication.shared.appearance = NSAppearance(named: .aqua)
            let compact = SNDesignStore()
            try render(
                SNDesignCanvas().environmentObject(compact).environment(\.colorScheme, .light)
                    .frame(width: 320, height: 740), width: 320, height: 740,
                to: output.appendingPathComponent("projects-compact.png"))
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
            let board = NSImage(size: NSSize(width: 1696, height: 1030))
            board.lockFocus()
            let bg = dark ? NSColor.black : .white
            let ink = dark ? NSColor.white : .black
            bg.setFill()
            NSRect(x: 0, y: 0, width: 1696, height: 1030).fill()
            ("SnapNarrate / Project First" as NSString).draw(
                at: NSPoint(x: 36, y: 962),
                withAttributes: [.font: NSFont.systemFont(ofSize: 28, weight: .bold), .foregroundColor: ink])
            ("macOS SwiftUI offscreen design study · Sample data · Not iOS device screenshots" as NSString).draw(
                at: NSPoint(x: 36, y: 932),
                withAttributes: [.font: NSFont.systemFont(ofSize: 13), .foregroundColor: ink.withAlphaComponent(0.65)])
            for (index, page) in ["projects", "captures", "chooser", "reports"].enumerated() {
                let x = CGFloat(36 + index * 411)
                (page.capitalized as NSString).draw(
                    at: NSPoint(x: x, y: 895),
                    withAttributes: [
                        .font: NSFont.systemFont(ofSize: 12, weight: .semibold),
                        .foregroundColor: ink.withAlphaComponent(0.7),
                    ])
                guard let image = NSImage(contentsOf: output.appendingPathComponent("\(page)-\(theme).png")) else {
                    throw CocoaError(.fileReadCorruptFile)
                }
                image.draw(in: NSRect(x: x, y: 28, width: 393, height: 852))
            }
            board.unlockFocus()
            guard let tiff = board.tiffRepresentation, let bitmap = NSBitmapImageRep(data: tiff),
                let png = bitmap.representation(using: .png, properties: [:])
            else { throw CocoaError(.fileWriteUnknown) }
            try png.write(to: output.appendingPathComponent("SnapNarrate-v1-\(theme).png"))
        }
    }

    private struct SNDesignCanvas: View {
        @Environment(\.colorScheme) private var scheme
        var body: some View {
            VStack(spacing: 0) {
                HStack {
                    Text("9:41").font(.system(.subheadline, weight: .semibold))
                    Spacer()
                    Image(systemName: "cellularbars")
                    Image(systemName: "wifi")
                    Image(systemName: "battery.100percent")
                }.font(.caption).padding(.horizontal, 28).frame(height: 44)
                SNRootView().frame(maxWidth: .infinity, maxHeight: .infinity).clipped()
                Capsule().frame(width: 128, height: 5).padding(.vertical, 9).frame(maxWidth: .infinity)
            }.background(scheme == .dark ? Color.black : Color.white)
                .foregroundStyle(scheme == .dark ? Color.white : Color.black)
                .environment(\.locale, Locale(identifier: "en_AU"))
        }
    }
#endif
