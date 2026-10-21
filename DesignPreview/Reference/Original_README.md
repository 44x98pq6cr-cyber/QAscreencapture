# BugNote — iOS 27 Minimal UI Kit

**Approved visual direction:** last-round **Concept 01** — cool blue-grey, slate-navy text, matte blocks, no shiny gradients or Liquid Glass effects.

**This is a real SwiftUI UI source package and a standalone Xcode demo project, NOT a complete BugNote app.** It includes navigable sample screens but does not implement cross-app capture, dictation, real OCR/AI, durable persistence, screenshot annotation rendering or export generation. Those belong to the previously approved `Reference/BugNote_iOS27_Codex_Scope_UX.md`.

## Contents

| Path | Purpose |
|---|---|
| `BugNoteUIDemo.xcodeproj` | Native SwiftUI demo Xcode project, iPhone-only, iOS 27 deployment target |
| `BugNoteUIDemo/DesignSystem/BNTokens.swift` | Semantic adaptive color tokens, typography, 8-point spacing and sizes |
| `BugNoteUIDemo/DesignSystem/BNComponents.swift` | Reusable cards, buttons, badges, labels, logo and screenshot fixture |
| `BugNoteUIDemo/Screens/` | Home, Issues, Issue Detail, Report, Settings screens + navigation |
| `BugNoteUIDemo/Models/BNDemoData.swift` | **In-memory demo data only**, not production storage |
| `BugNoteUIDemo/Assets.xcassets/` | Dynamic colors and flat 1024px icons (Light / Dark / Tinted) |
| `Design/BugMark_*.svg` | Vector artwork, no gradients |
| `Design/tokens.json` | Codable design-token reference for Codex / designers |
| `Design/Palette_Board.png` | Human-readable approved colors |
| `Reference/Approved_Concept_01.png` | User-selected visual *inspiration* — NOT a shipping UI asset |
| `Reference/BugNote_iOS27_Codex_Scope_UX.md` | Previously agreed product scope (source of truth for product behavior) |
| `CODEX_HANDOFF.md` | Exact integration prompt and safety rails |
| `DESIGN_RULES.md` | HIG alignment and color/design usage |
| `Tools/validate_assets.py` | Offline asset / contrast / syntax checks |

## Open on macOS

1. Unzip `BugNote_UI_Kit_iOS27.zip`.
2. Open `BugNoteUIDemo.xcodeproj` with an Xcode version that **actually includes the iOS 27 SDK**.
3. Select scheme **BugNoteUIDemo** and an iPhone simulator running iOS 27.
4. Press **Run**. If prompted, change `PRODUCT_BUNDLE_IDENTIFIER` / development team for physical-device signing.
5. The demo should show Home, Issues, Reports and Settings. Tap an issue to edit sample title, description and severity, then Save to update the in-memory store.

**Build verification status:** Source syntax and asset structure checked in this environment; **Xcode compilation, iOS 27 Simulator, screenshot pixel comparison, VoiceOver, and real-device testing NOT RUN** because Xcode and iOS SDK are unavailable here. Codex must perform and report them on macOS. Do not treat this UI kit as TestFlight-ready.

## Merge into your real BugNote app

- Keep the original milestone order in the scope document: first validate real-device Shortcut screenshot → dictation → save flow.
- Reuse `DesignSystem/` and `Assets.xcassets` assets in the production target, plus screen layout and view components.
- Replace `BNDemoStore` with actual SwiftData repositories and capture inbox state. Never let sample data ship.
- Do not ship the demo-only alert behind the Export button: connect production PDF generation.
- Implement the annotation editor against the original screenshot and a separate editable annotation layer.
- Implement Apple Intelligence only at review time and only when supported/available.
- Do not add continuous recording just because an active session badge appears on screen.

## Flat design requirements

- No gradients, blur/glass, glossy shine, bevels, drop shadows that simulate raised hardware, parallax or decorative 3D iconography.
- SF Symbols for operations. The supplied beetle mark is the only custom identity glyph.
- Dynamic Type, VoiceOver, system Reduce Motion, Color Scheme; at least 44×44 pt hit targets.
- Colors are semantic named asset catalog values with light/dark appearances; do not paste hex strings around views.
- App icon uses full-bleed square artwork; **Apple applies the rounded-square mask**.

## Known issues / scope edges

- The visual reference illustration includes some gradient sample app tiles: this **does not authorize gradients in shipping UI**. All shipped kit icons and project placeholders are flat.
- Report charts are visual/illustrative; the preview card is not an actual PDF render.
- Sample stopwatch timestamp and device info are fixtures, not real measurements.
- Color choices are design estimates rather than exact instrumented pixel samples from the AI-generated image; the supplied token palette is now the implementation authority.
- This is an iPhone-first UI. Smaller devices and accessibility text sizes need Xcode testing and iterative adjustment.
