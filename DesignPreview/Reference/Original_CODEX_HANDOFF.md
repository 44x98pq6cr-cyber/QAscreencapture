# For Codex — Integration instructions (paste into your task)

Read these in order:
1. `Reference/BugNote_iOS27_Codex_Scope_UX.md` — product functionality and milestone order
2. `DESIGN_RULES.md` and `Design/tokens.json` — approved visual design, semantic tokens
3. `Reference/Approved_Concept_01.png` — preferred layout/hierarchy *only*
4. `BugNoteUIDemo/DesignSystem/` and `BugNoteUIDemo/Screens/` — native UI source

## Required work

- The user has finally approved **concept 01 cool blue-grey**. Do not redesign it or return to Liquid Glass. No glossy gradients even for sample project icons.
- Open `BugNoteUIDemo.xcodeproj` using an Xcode version with iOS 27 SDK. First fix and document any build problems. This UI kit has NOT been compiled in Xcode yet; do not claim it has.
- Audit asset names and `ASSETCATALOG_COMPILER_APPICON_NAME`. Test light/dark app icons and tinted icon behavior.
- Verify UI in iPhone simulators using screenshots, with Dynamic Type and VoiceOver. Fix clipping and layout regressions. Record the actual devices and settings tested.
- Do not mistake `BNDemoStore` and mock screenshots for implemented persistence, capture, transcription, or PDF. They are UI-only fixtures.
- Follow **Milestone 0** of the functional scope before implementing capture-intensive features. Preserve Efficient Mode: no continuous capture or background AI while another app is under test.
- Replace sample actions with real behavior only as the corresponding functional milestones are implemented; original screenshots, notes, and metadata must be durably saved before derived processing.
- Build incrementally and keep performance costs low; zero dynamic background shader animations and no third-party design libraries.
- Use semantic `BNColor` assets, 44-point touch regions, native SwiftUI system text styles, SF Symbols, light/dark variants, 8-point spacing.
- Report actual Xcode build results and any unresolved OS/API issues. No fake confirmations.

## Starter prompt

> This is the approved BugNote iOS 27 minimal UI kit. Treat `DESIGN_RULES.md` and `Design/tokens.json` as the source of truth for appearance, and `Reference/BugNote_iOS27_Codex_Scope_UX.md` as the source of truth for functionality. Keep the flat blue-grey Concept 01 look, use only solid-color icons, avoid glass/gradients/glow. First compile and visually QA `BugNoteUIDemo.xcodeproj` on an iOS 27 iPhone simulator, repair any compilation/layout issues, then reuse these SwiftUI components in the main BugNote application. Preserve the original milestone ordering, data safety, and Efficient Mode performance requirements. Identify tasks requiring an actual iPhone; do not mark them complete without testing.
