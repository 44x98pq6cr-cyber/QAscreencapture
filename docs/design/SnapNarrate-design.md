# SnapNarrate / V1 Project First

Date: 2026-10-22 (Australia/Melbourne). Status: interactive design proposal, pending user review. This supersedes the unused homepage-v4 proposal and the earlier QAClipbook visual structure. It does not modify the UX1 implementation or establish M0 device feasibility.

## User-selected direction

The supplied V1 Project First image is the visual reference. The final user decisions are SnapNarrate branding, Projects / Captures / Reports / Settings navigation, a central yellow plus offering **Screen recording** and **Screenshot + voice note**, one current project, and inline previous projects. Captures and Reports default to all projects; explicit project filters remain available. Visible product UI is English only.

## Plan and design review

Use white `#FFFFFF`, ink `#111410`, yellow `#FFDB26`, secondary ink `#656962`, separator `#E7E9E3`, and a light card surface `#F6F6F2`. Use the Apple system font with a compact hierarchy: 36px page title, 27px current-project title, 20px section title, 16px rows, and readable supporting text. Content is left aligned. The current project is the only substantial card; earlier projects use a flat list with names and dates.

The approved screenshot permits a mild current-card background. Avoid multiplying gray cards, metrics, or explanatory banners inside the normal flow. The yellow plus is the main visual action, and its two rounded choices form the only elevated popover. A small original bag line icon, waveform brand mark, and original inline SVG symbols keep the reference's clarity without copying third-party assets. All SVG is code-native.

The four navigation items are tabs. The plus is a separate action, not a fifth tab. **Finish test** is directly reachable in the homepage card with a real 44px target. The floating bar is a browser approximation of the proposed native layout, not evidence of a mandatory Apple requirement or native Liquid Glass behavior.

## Deliverables

- [Interactive design preview](../ux/snapnarrate.html): standalone browser UI with system fonts, no external dependencies, original SVG, and sample content.
- [Shared model](../ux/snapnarrate-model.mjs): the identical pure transition logic used by the browser and independent Node checks.

Run via an ordinary local HTTP server so the browser can import the ES module. The preview displays a notice outside the handset: **Interactive design preview · Sample data · No real recording or files**.

## Flows implemented in the preview

- Projects → Continue testing → project-scoped captures. Previous projects open review details, never become current, and support title/note edits, project rename, and report previews.
- Captures and Reports tabs reset to **All projects** on entry. Each offers an explicit project filter. The capture menu always identifies the current save destination, regardless of the viewed historical project or filter.
- Plus → Screen recording → explicit preview consent → recording simulation → stop → review draft → save sample. There is no real recording, microphone access, file, timer, or operating-system permission prompt.
- Plus → Screenshot + voice note → accurate cross-app/Shortcut explanation → sample screenshot → optional typed transcript → save sample. Empty or cancelled transcript does not discard a selected sample screenshot.
- No current project: Start a project instantly creates one with an editable date-based name. Saving a first sample capture can also create one; cancelling before saving does not create a phantom project.
- Finish test → Export and finish / Finish and save to history / Keep testing. Existing captures remain in the finished project. The list shows the finish date and moves that project to the top, while retaining its original creation date internally. Export cancel, failure, or unknown completion keeps the current project active.
- Finishing during a recording preview requires Stop and save recording / Keep recording; the save must succeed before finishing proceeds. Explicitly cancelling a draft requires a discard choice. Unsaved edits also require a choice before navigating.
- Report previews use versioned capture snapshots and project revision checks. A changed project cannot silently finish from an old report. Review tools can inject a new sample capture during export to exercise this guard.

All success text identifies in-memory samples. This design does not prove durable storage, real screenshot return behavior, real screen recording or real PDF sharing. iOS 27 platform assessment and scope approval remain separate.

## Tutorial and measurements

First launch offers two short, skippable coachmarks highlighting the plus and current-project card. Each step has Skip. No timer advances or dismisses them. The desired path is Next → Got it: two clicks. The 8–12 second duration is a design budget, not measured evidence about how long users tolerate onboarding.

The browser measures actual local duration with `performance.now()` and actual click events while the tutorial is active, including non-progress clicks. The measured outcome, elapsed seconds, and clicks appear only under **Preview review tools**, outside the product screen. Tutorial completion and the latest measurement are stored in this browser's localStorage; no analytics or other data is transmitted. Settings can replay the quick tour. Escape skips; keyboard focus is contained in the coachmark; background content is inert and removed from the accessibility tree while shown.

## Layout and accessibility

Targets are 393 × 852 and 320 CSS pixels wide. The content scroll region reserves bottom space; the floating bar includes CSS safe-area consideration. The app content scrolls independently of the bar. Main buttons use at least 44px hit targets. The bottom tabs use a roving tab stop, arrow keys, Home and End. The capture chooser moves focus to its first action, keeps keyboard focus within its two choices, disables the background, and returns to the plus on Escape. Native dialogs provide focus containment for confirmations; every field has a label, icons are decorative alongside text, and automatic motion is absent. Reduced Motion removes the small pressed/plus rotation effect.

HTML/CSS targets are not native Dynamic Type, VoiceOver, contrast measurements, or runtime safe-area validation. Those remain **NOT RUN** on iOS. No simulator was launched.

## Model API

ES module exports: `makeState({samples=true,date=<formatted today>}={})`, `transition(state,event)`, `currentProject(state)`, `filteredCaptures(state)`, `filteredReports(state)`, `isDirty(state)`. Transitions return a structured clone; the state and sample media remain in memory.

`navigate {tab}`, `openProject {id}`, `setFilter {id}`, `toggleChooser`, `closeChooser`, `newProject {name?,app?,date?}`, `renameProject {id?,name?}`, `beginCapture {kind,id?}`, `captureConsent {allow}`, `stopRecording`, `loadScreenshot`, `editDraft {field,value}`, `saveCapture {fail?}`, `cancelCapture`, `resolveRecording {choice,fail?}`, `resolveDiscard {choice,fail?}`, `openCapture {id}`, `editCapture {field,value}`, `saveEdit {fail?}`, `back`, `finish`, `finishChoice {choice,fail?}`, `startExport {id,finish?}`, `exportPaper {paper}`, `generateReport {fail?,date?}`, `viewReport {id}`, `share`, `shareResult {result}`, `closeModal`, `tutorialStart {now}`, `tutorialClick`, `tutorialNext {now}`, `tutorialSkip {now}`, and review-only `simulateProjectChange`.

Tests may inject dates and tutorial timestamps. Seeded sample dates and text are fictional fixtures, not current telemetry. The model serializes events; it does not test true concurrent capture, a durable inbox, system streaming, or process recovery.

## Verification scope

Source and JavaScript syntax checks were run during authoring. Independent model checks, browser screenshots, viewport inspection, user tasks, and platform research are recorded separately by the main agent and QA. Native build, simulator, real recording, physical device, VoiceOver, Dynamic Type, real PDF, and real sharing remain **NOT RUN** for this browser artifact. No tests or screenshots are invented in this document.
