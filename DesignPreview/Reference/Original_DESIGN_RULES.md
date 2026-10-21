# BugNote UI specification — Approved Concept 01

## Design philosophy

**Flat / calm / editorial / information-first.** The approved screenshot is a visual layout reference, not a bitmap template. Use matte, neutral section backgrounds and discreet borders. Hierarchy comes from typography, spacing and contrast rather than elevation. Icons must be monochrome/semantic. No liquid-glass optics, animated backgrounds, or generic blue-purple app icon gradients.

## Palette

Source of truth: `Design/tokens.json`, mirrored as Xcode named color assets in `BugNoteUIDemo/Assets.xcassets`.

| Token | Light | Dark | Use |
|---|---|---|---|
| `BNBackground` | `#F4F7FA` | `#0D1521` | Window/background |
| `BNSurface` | `#FFFFFF` | `#162233` | Card/sheet base |
| `BNSurfaceMuted` | `#EBF0F5` | `#202F41` | Nested neutral blocks |
| `BNText` | `#14253D` | `#F1F5FB` | Main text / logo |
| `BNTextSecondary` | `#62738A` | `#B5C3D2` | Captions; contrast designed for AA |
| `BNPrimary` | `#243A55` | `#385676` | Primary flat action backgrounds |
| `BNAccent` | `#2F66D9` | `#8CADFA` | Selection, active link/icon only |
| `BNBorder` | `#DDE4EC` | `#324155` | Dividers & separators |
| `BNAccentSubtle` | `#E8EFFF` | `#203653` | Light selection backgrounds |
| `BNSuccess` | `#247A58` | `#6ED1A8` | Session active indicator |
| `BNDanger` | `#B83D46` | `#F08F91` | Destructive/high severity |

Colors are deliberately low-saturation except for functional accent and severity states. Dark mode is not just inverted light mode; each semantic asset includes a deliberately chosen dark value.

## Typography and legibility

- Use system SF Pro via `Font.system` and Dynamic Type semantic styles. Do **not** embed/share Apple system font files.
- Large title: `.largeTitle.bold`; section: `.headline.semibold`; body: `.body`; metadata: `.subheadline` / `.caption`.
- Do not use fixed 9–10 pt captions from the concept poster. Allow text wrapping and Dynamic Type scaling.
- Accessibility text contrast target: **4.5:1** for normal text; **3:1** for large or bold text, in all themes (Apple HIG). Small caption colors were selected above that minimum on the surfaces where they're intended.

## Spacing / geometry

- Spacing scale: `4 / 8 / 12 / 16 / 20 / 24 / 32 pt`, based on an 8-pt grid with 4-pt exceptions.
- Screen margins: 20 pt horizontally (scale/reflow for narrow devices).
- Cards: 18 pt corner radius; buttons: 14 pt; small controls: 10 pt; sheets: 24 pt.
- Tap region: at least **44×44 pt**; visual glyph can be smaller.
- Prefer one main action per section; reduce competing bright buttons.
- Use thin 0.5–1 pt dividers rather than multiple shadows.

## Screens and content priority

1. **Home / Active Session**: status, project/session identity, counts, pause/resume, recent sessions, new-session CTA.
2. **Issues**: severity filter, overview, issue cards; title/summary visible before extra metadata.
3. **Issue Detail**: original screenshot, optional overlays/annotation tools, transcript, editable fields, AI improve as optional subordinate action.
4. **Report**: report preview and include toggles, export CTA; any content in the demo preview must be labeled as example content.
5. **Settings**: efficiency mode visible; no silent continuous screen recording.

## Icons and app identity

- Main icon vector is supplied as `Design/BugMark_*.svg`; Xcode asset includes 1024px Light, Dark, Tinted versions.
- Square artboard, no baked rounded-corner mask; icon artwork is crisp flat navy/off-white.
- UI controls use SF Symbols. Never use emojis, 3D-gloss symbols, per-item gradient imagery or platform-inconsistent third-party glyphs.
- Sample project icons should be simple tinted solid surfaces + SF Symbols; use actual app icons only when the customer has an app icon to show.

## Native iOS expectations and accessibility

- UI implemented in SwiftUI, not a webview; keep standard scrolling behavior and proper safe area respect.
- When integrating with the production application, prefer native system sheets/share sheets for content/pick actions.
- User-requested flat UI applies to the app content. If iOS applies its own OS chrome to a system-owned dialog, do not counterfeit the platform chrome.
- VoiceOver: semantic labels for icon-only controls and issue severities; logical reading order; do not rely on colored dots alone.
- Content Size Category: test default, large, accessibility XXXL; avoid forced one-line headings.
- Test Portrait on a compact iPhone, standard iPhone and a large iPhone, in Light/Dark and Increase Contrast.
- Respect Reduce Motion (UI kit uses no background animation).

## Source references

Apple official guidance:
- [Human Interface Guidelines: Accessibility](https://developer.apple.com/design/human-interface-guidelines/accessibility)
- [Managing Assets With Asset Catalogs](https://developer.apple.com/documentation/Xcode/managing-assets-with-asset-catalogs)
- [Configuring Your App Icon](https://developer.apple.com/documentation/xcode/configuring-your-app-icon)
- [Supporting Dark Mode](https://developer.apple.com/documentation/uikit/supporting-dark-mode-in-your-interface)

**Important:** Image-generation art is a conceptual visual reference, not a pixel-perfect, validated UI specification. Production code and semantic tokens above are the implementation source of truth.
