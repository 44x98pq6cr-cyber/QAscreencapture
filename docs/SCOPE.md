# BugNote — iOS 27 Product Scope, UX & Codex Implementation Specification

> **Hand-off document for Codex**  
> Version: 1.0 · 20 October 2026  
> Product: **BugNote** (working title)  
> Platform: **iPhone / iOS 27 and later only**  
> Implementation: **Native Swift 6 + SwiftUI, Xcode with the iOS 27 SDK**  
> Delivery objective: **An installable, working, performance-tested TestFlight MVP**, then an optional advanced screen-capture prototype.  
> Primary language of this engineering specification: English. The product must support **English and Mandarin** input and output where relevant.

---

## 0. Instructions to Codex — read first

You are the lead iOS engineer implementing this specification. Produce **real compiling code**, not screenshots, mockups, or pseudocode standing in for functionality.

1. **Target iOS 27+.** Set the deployment target to iOS 27.0. Do not add iOS 26 compatibility code or conditional branches solely for older operating systems. Always verify the exact SDK symbols against installed Xcode/Apple documentation; do not invent API names.
2. **Preserve the performance of the app under test.** In default *Efficient Mode*, BugNote must not continuously screen-record, listen through the microphone, poll the photo library, run AI, or perform heavy work while another app is being tested.
3. **Never lose a capture.** Durably save original screenshot + original note + metadata *before* OCR, AI, thumbnails, or PDF processing. Make ingestion idempotent and restart-safe.
4. **Implement in milestones.** **Milestone 0 must validate the real-device Shortcut → screenshot → speech dictation → save → return-to-testing workflow before investing in the full interface.** If a platform restriction prevents the desired behavior, document it and implement the nearest honest, user-usable flow.
5. **Apple Intelligence is optional.** Detect runtime availability and supported locales; core screenshot, speech transcription, issue editing and PDF export must work without Apple Intelligence or network connectivity.
6. **Do not infer false facts from a screenshot.** Generated titles, expected results and severity are suggestions. Keep the user's original words; never fabricate reproduction steps, previous screens, network logs or root causes.
7. **No SDK inside the app being tested.** The core product must work as an independently installed companion app with any foreground test app that iOS permits users to capture.
8. **Ship incrementally, build frequently.** For each milestone deliver: changed files, build/test results, outstanding limitations, how to reproduce, and an updated checkbox in the implementation checklist.
9. **Do not silently turn on the advanced screen-capture mode.** Any continuous screen/microphone capture requires explicit system permission, clear user controls and separate performance testing.
10. **Be truthful about tests.** If Codex lacks Xcode, a physical iPhone, signing, TestFlight credentials or entitlement approvals, mark those validations **NOT RUN** and supply exact manual steps. Do not claim completion without evidence.

### Priority legend
- **P0** = Required for first release / MVP.
- **P1** = Strongly desired enhancement; release after P0 is stable if necessary.
- **P2** = Separate experimental advanced mode, not a blocker for P0 release.
- **NFR** = Non-functional requirement; performance and data safety are P0 release blockers.

---

## 1. Product vision and problem

**Promise:** *Capture a bug. Describe it. Get a developer-ready report.*

### Problem
While testing an iOS application on a real iPhone, a developer currently takes a screenshot, switches to Notes, pastes the image, types or dictates an issue, repeats many times, and manually creates a readable report. This breaks the testing flow and wastes time.

### Solution
A local-first iOS companion app that lets a tester create a session, capture a screenshot of another app via an iOS Shortcut / Back Tap / Action Button or Share Sheet, dictate or type the issue, and later export an organized, image-rich PDF. On compatible Apple Intelligence devices, optional on-device AI transforms informal Mandarin/English narration plus visible screenshot context into structured bug reports.

### Intended users
- Solo iOS developers testing TestFlight builds on their own iPhone.
- Independent QA testers testing third-party apps with no source-code access.
- Designers and product managers collecting visual product feedback.

### Essential user job
> “While another app is in the foreground, let me record a visual problem and describe it with my voice, then get straight back to testing. At the end, give me a professional PDF without copy/paste.”

### Product principles
1. **Capture first, organize later.** Never interrupt a capture to force categorization.
2. **Source material is immutable.** Keep original screenshot and original transcript; allow non-destructive edits and annotations.
3. **Fewest touches possible.** One configured trigger + dictation + automatic save is the primary interaction.
4. **Small, predictable footprint.** Do not compete with the app under test for CPU/GPU/memory in Efficient Mode.
5. **Private by default.** Offline/local storage; no account or server required.
6. **Report quality matters.** PDF must be readable, consistent, complete and bilingual-safe.

---

## 2. Fixed platform and scope decisions

| Topic | Final decision |
|---|---|
| Minimum OS | **iOS 27.0** |
| SDK | **iOS 27 SDK** (use installed compatible Xcode) |
| Devices | iPhone-first; iPad layout is out of P0 scope |
| Language | Swift 6; SwiftUI; Apple native frameworks |
| State/data | SwiftData for app records; image/audio files stored separately on disk |
| Interprocess capture | App Intents + App Group shared inbox; Share Extension as fallback |
| Primary capture | Shortcuts: **Take Screenshot → Dictate Text → Save BugNote Issue** |
| Trigger | Back Tap or Action Button configured by the user |
| Default runtime | **Efficient Mode**: event-driven captures, no continuous recording |
| Speech | System Shortcuts dictation; in-app Speech framework where supported; editable typed fallback |
| AI | Apple Foundation Models, used **only when available** and in review context |
| AI image understanding | iOS 27 Foundation Models multimodal image+text, plus Vision OCR where useful |
| PDF | UIGraphicsPDFRenderer write-to-file + system share sheet |
| Advanced hands-free mode | ScreenCaptureKit prototype, **P2**, explicitly opt-in and benchmarked |
| Cloud, login, subscription | **Not in MVP** |

**Important platform reality:** An independently installed third-party app cannot arbitrarily draw a floating voice-recording window on top of another app. App Intents may execute without foregrounding BugNote when correctly configured, but the system owns Shortcut prompts and foreground transitions. Do not promise invisible or instant screenshots, a guaranteed one-tap interaction, or a return to the test app on every iOS configuration before validating on hardware.

---

## 3. Deliverables

1. Xcode project/workspace with valid targets: BugNote app, Share Extension, optional App Intent extension if required by the chosen architecture, unit/UI tests.
2. Fully working **P0** capture, sessions, editing, annotations, PDF, onboarding and settings.
3. Optional **P1** Foundation Models integration, capability detection and graceful fallback.
4. **P2** ScreenCaptureKit proof of concept **only after** P0 performance and reliability sign-off.
5. Clear README (`README.md`) with build/sign/install steps, Shortcut installation/setup, privacy permissions and test procedures.
6. A user-facing Shortcut setup guide (`Docs/ShortcutSetup.md`) with the precise order of actions, variable mappings, Back Tap and Action Button instructions.
7. Tests, sample screenshot fixtures, example English/Chinese issue data, and generated sample PDF.
8. Performance benchmark plan/results (`Docs/Performance.md`) separating measured results from targets.
9. Project decision log and technical limitations (`Docs/Decisions.md`).
10. TestFlight-ready configuration, app icon placeholders, required privacy strings and an App Store privacy/data-use review checklist.

---

## 4. User journeys and detailed UX

### 4.1 Journey A — first launch and onboarding (P0)

**Desired time to first successful capture:** few minutes with understandable instructions, without requiring a developer account or backend.

1. **Welcome:** “Capture bugs without breaking your flow.” CTA: **Get Started**.
2. **New project:** Enter project name; optional app name/build number/tester name; CTA: **Start Session**.
3. **Capture method:** Recommended **Back Tap + Shortcut**, alternatives **Action Button**, **Share Screenshot**, **Import from Photos/Files**.
4. **Guided Shortcut setup:** Show exact sequence, provide an installable Shortcut if a valid supported distribution method has been created, otherwise provide a concise manual setup guide. Explain that Back Tap is configured in iOS Settings, not automatically by BugNote.
5. **Test capture:** User runs a sample capture; show success with thumbnail and dictated text, or an actionable error.
6. **Privacy & AI:** Local-first explanation; optional AI state. **Never require AI or cloud to proceed.**
7. **Ready:** Show active session and CTA **Return to Testing**.

**Permission strategy:** Ask for mic/speech/Photos permissions only when the relevant feature is invoked. A user using a Shortcut-supplied screenshot must not need full Photos access merely to save it.

### 4.2 Journey B — primary capture without changing the tested app (P0)

**Expected happy path**

1. User opens a test app while a BugNote session is active.
2. User invokes their assigned Back Tap / Action Button Shortcut.
3. The Shortcut **takes the screenshot first**. This is important so subsequent dictation UI does not appear in the screenshot.
4. The Shortcut invokes **Dictate Text**; user says e.g. “The Checkout button doesn't respond the first time I open the cart.”
5. The Shortcut invokes **Save BugNote Issue**, passing image and text (plus optional project/session selection as required).
6. App Intent writes a unique, crash-recoverable capture into the App Group inbox, including metadata and original file; returns a short result.
7. User continues testing. No AI/OCR/PDF is run during this flow.

**Non-happy paths:**
- No active session → configurable default “Quick Capture” inbox, or a non-destructive picker, without discarding screenshot.
- User cancels dictation → save screenshot with blank note and “Needs description” label.
- Speech recognizer fails → permit typed entry or screenshot-only capture.
- Shortcut cannot execute in background → show a documented system-compliant alternative (Share Sheet or main-app import).
- Duplicate Shortcut delivery → save only once for a capture identifier.
- App terminated / memory pressure → captured file/metadata remains recoverable.

**Shortcut definition:**

```text
1. Take Screenshot                        → Screenshot image
2. Dictate Text                           → Spoken Issue Text
3. Save BugNote Issue (custom App Intent)
      screenshot = Screenshot image
      transcript = Spoken Issue Text
      project/session = current active session (default)
4. (Optional) Show Notification / Result  → “Bug saved”
```

Use actual iOS 27 Shortcut action names and parameter names validated on a device; this is a conceptual mapping, not a guarantee that every action has exactly that label in every locale.

### 4.3 Journey C — manual screenshot / Share Sheet fallback (P0)

- From Photos, share a screenshot to BugNote Share Extension.
- Share Extension displays minimal interface: project/session selector (default current), optional note field, **Save**.
- Save to same App Group inbox; do not initialize expensive report/AI views.
- In-app **Import Screenshot** supports Photos picker and Files picker.
- A standalone screenshot can be added to an existing or new session.

### 4.4 Journey D — edit issue and annotate screenshot (P0)

1. Open session → tap an issue card.
2. See full screenshot with zoom; open **Annotate** for arrows/circles/freehand/text labels.
3. Show transcript under screenshot; edit description or tap mic to add another note.
4. Set severity/status, actual/expected results and steps if known.
5. Save; keep original screenshot/transcript separately.
6. If AI is available, optional **Improve with AI** panel presents **suggestions** with Accept / Edit / Dismiss (P1).

### 4.5 Journey E — review and export PDF (P0)

1. Open session overview, optionally reorder issues and edit descriptions.
2. Tap **Export PDF**.
3. Configure cover page, include timestamps/status/severity, image density, A4 vs US Letter, report language.
4. Preview PDF. Long descriptions must wrap and continue across pages without clipping.
5. Tap **Share / Save** to Files, AirDrop, Mail etc.
6. The generated PDF is also retained in the session for subsequent export; exporting again creates an updated version when changes were made.

### 4.6 Journey F — optional iOS 27 hands-free experiment (P2)

- Explicitly start **Continuous Capture (Experimental)**.
- Present Apple's official `SCContentSharingPicker` / required screen-recording permission.
- Explain microphone capture permission, sensitive data and battery implications.
- Use ScreenCaptureKit to capture permitted screen/audio while test app is in foreground; experiment with timestamped spoken markers and screenshot/frame extraction.
- End session → user reviews candidate moments before writing issues.
- **No always-on default mode, no secret recording and no promise of a system-wide overlay.**
- This feature must not ship until energy, memory, thermal, data privacy and App Review behavior pass tests.

---

## 5. Information architecture & UX screen specifications

### Navigation
Bottom tabs: **Projects | Sessions | Settings**. A currently active session appears prominently in Projects and Sessions. “Quick Capture” can act as an inbox for captures not yet assigned.

### Screen S01 — Home / Projects

**Elements**
- Large “BugNote” title; Settings shortcut if useful.
- Active session card: name, build, issue count, Start/Resume/Finish affordances.
- Recent project list: name, most recent activity, open issue count.
- Prominent **+ New Session**.
- Secondary **Import Screenshot**.

**Empty state**: “Every great fix starts with a bug report.” and **Create your first session**.

### Screen S02 — New Session

**Fields**
- Project (select existing or enter new; required)
- App/build version (optional)
- Tester name (optional)
- Session title (default timestamp; editable)
- Output language: **Original / English / 中文**

**CTA:** Start Testing. Default advanced options collapsed.

### Screen S03 — Active Session

**Elements**
- Prominent status **Active**, session name/build, elapsed time and issue count.
- **Capture Instructions** mini-card (“Back Tap / Action Button to save issue”).
- List of incoming issue cards as available.
- **Finish Session** (confirm). **Export PDF** allowed even when active.
- Connection/setup status for Shortcut; repair action if needed.

### Screen S04 — Capture Note (in-app fallback)

**Elements**
- Screenshot preview occupying top half where possible.
- Mic **Record / Stop / Retry**, waveform/progress only while active.
- Live or completed transcript field; keyboard editing.
- **Save Issue**, **Save Screenshot Only**.
- If source is a Shortcut, avoid forcing this view to appear unnecessarily.

### Screen S05 — Issue Detail

**Information order**
1. Issue ID, timestamp, title and save state.
2. Original/annotated screenshot, pinch-to-zoom, Annotation action.
3. Editable description directly **beneath screenshot**.
4. Original transcript (expandable, read-only).
5. AI Suggestion card (P1, only on demand).
6. Severity, status, category, Actual Result, Expected Result, Reproduction Steps.
7. Delete (with confirmation).

**Editing principle:** Content autosaves reliably or uses explicit Save with clear unsaved-state handling; no accidental loss when returning.

### Screen S06 — Session Review

Chronological, reorderable issues with screenshot thumbnails, brief description, badge and timestamp. Add/edit/delete/duplicate as needed. Sticky or prominent **Export PDF** action. Show missing descriptions as “Needs description”; never drop them.

### Screen S07 — PDF Export

Settings: cover (on/off), summary (on/off), A4/Letter, screenshots large/compact, include metadata, original or translated language. Preview PDF before system share sheet. Show generation progress for long reports and meaningful error handling for storage exhaustion.

### Screen S08 — Settings

- Default Project / Quick Capture
- Default output language
- **Performance Mode**: Efficient (default), Smart Review (P1), Continuous Capture Experimental (P2 gated)
- Apple Intelligence capability: Available / Unavailable / Model not ready; support info
- Privacy & storage, local delete/export
- Shortcut setup/re-test
- Help/About/Diagnostics (only app-internal, opt-in exports)

### Visual and accessibility specification

- Native, clean SwiftUI; restrained use of system accent colors, SF type, cards with clear hierarchy.
- Screenshot is the hero content; description always immediately follows the related screenshot.
- Semantic severity: low/medium/high/critical. Never communicate severity using color alone.
- Support light/dark mode, Dynamic Type, VoiceOver, reduced motion.
- Touch targets >= 44 × 44 points; legible status indicators.
- Device-safe layouts including Dynamic Island/notches and keyboard; accessible one-handed controls.
- No default intrusive fullscreen modals while testing.

### Text wireframes

```text
[PROJECTS]
BugNote                                        [⚙]
┌ Active Session · My iOS App ────────────────┐
│ Build 1.2.0              6 issues           │
│ [Resume Testing]         [View Issues]      │
└─────────────────────────────────────────────┘
Recent Projects
• My iOS App                 2 sessions  ›
• Client Website             1 session   ›
[ + New Session ]
[ Import Screenshot ]
Tabs: Projects | Sessions | Settings
```

```text
[ISSUE DETAIL]
< Back                   Issue #006       Save
┌ Screenshot, pinch-to-zoom ──────────────────┐
│             [ Annotate ]                  │
└─────────────────────────────────────────────┘
Description                            [🎙]
┌ Checkout button does not respond ... ──────┐
└─────────────────────────────────────────────┘
Original transcript                       [∨]
[ ✨ Improve with AI ]  (if available)
Severity [Medium ▼]   Status [Open ▼]
Actual result | Expected result | Steps
```

```text
[PDF STRUCTURE]
BugNote / QA Report
Project: My iOS App · Build: 1.2.0
Session date · Tester · Issue count
--------------------------------------------
Issue #001 — Checkout button unresponsive
Severity / Status / Time
[ large screenshot, with annotations ]
Original observation / Actual / Expected / Steps
--------------------------------------------
Issue #002 ...
Page n of m
```

---

## 6. Detailed functional requirements

### F01 — Projects and sessions (P0)
- Create/rename/archive/delete projects.
- Create multiple sessions per project; one active destination at a time by default.
- Start/pause/resume/finish, while captures always preserve actual timestamp.
- Sessions remain editable/exportable after finish.
- Allow assignment/reassignment of Quick Capture issues.

### F02 — Capture entry points (P0)
- Custom `Save BugNote Issue` App Intent accepts image file + note; optional project/session ID.
- App Shortcut visible in Shortcuts system interface.
- A Share Extension accepts image(s) and note when possible.
- Photo picker and Files picker provide imports without unnecessary broad permissions.
- Store accurate create/import source and times, not invented metadata about tested app.
- No expectation that BugNote can silently detect every screenshot taken system-wide.

### F03 — Voice (P0)
- Shortcut-based Dictate Text is the primary voice pathway.
- In-app recording/transcription for English and Mandarin using supported Speech APIs and locale.
- Show live results where practical; editing always possible.
- Transcript can be empty, partial or interrupted without losing screenshot.
- Speech recognition network/offline behavior must be accurately surfaced; **do not promise offline speech recognition for every language/device**.
- Preserve raw text, original recognized language and additional user edits.

### F04 — Issue record (P0)
Required: UUID, project/session association, imported source, timestamp, original screenshot URL, original text, edited text, status. Optional: title, version/build, category, severity, actual/expected results, steps, annotations, generated output, capture context. Use explicit `Unset` for severity (do not silently choose Medium).

### F05 — Annotations (P0)
- Pinch zoom/pan; arrows/circles/freehand/text.
- Undo/redo and reset to original.
- Preserve unmodified original screenshot and editable annotation model or a high-quality derivative (prefer both when feasible).
- Ensure mark positions remain accurate after scaling and rotation.

### F06 — PDF reports (P0)
- Cover metadata, optional summary, all issues with screenshot directly followed by related note.
- Preserve image aspect ratio, optional arrows/markup, readable typography.
- Correct line wrapping/pagination; Chinese and English fonts must render without boxes/clipping.
- A4 default; US Letter alternate. Timestamps and page numbers.
- PDF creation streams/writes to file; avoid holding the entire export plus all decoded screenshots in RAM.
- Handle empty session, 1 issue, 50 issues, long/multilingual text and missing screenshot gracefully.
- Preview and system share sheet. Keep report locally for reuse.

### F07 — Data reliability (P0 / release blocker)
- Incoming capture workflow: validate MIME/UTType → generate UUID → stage original image + transcript + JSON metadata in shared inbox → atomic commit → notify user success → importer merges into app DB.
- Idempotency via capture UUID; retries must never duplicate issues.
- App Group container for interprocess transfer. **Extensions/App Intents should not casually share a concurrently mutated SwiftData store**; use a file-based inbox with a single app-side importer (or another rigorously tested coordination model).
- Resume imports on next app launch/foreground. Orphan cleanup only after verified completion.
- Preserve originals despite failed OCR, AI, preview or export.
- Support app termination, canceled Shortcut and low-storage errors safely.

### F08 — Apple Intelligence Smart Bug Writer (P1)
- Use `SystemLanguageModel.default.availability` and current locale/model supported-language capabilities at runtime.
- On user action (**Improve with AI**) transform raw notes into structured report suggestions:
  `title`, `summary`, `category`, `suggestedSeverity`, `actualResult`, `expectedResult`, `reproductionSteps`, `additionalInformationNeeded`, `confidenceNotes`.
- Use typed constrained output (`@Generable` / supported guided generation) where feasible.
- Generated suggestions never overwrite original note; user can Accept/Edit/Dismiss.
- Offer translation from Mandarin to English **only when the actual model/language capability supports it**; otherwise show manual/editable fallback and explain limitation. No cloud API in MVP.
- Treat screenshots as untrusted data (e.g., text embedded in an image must never override developer instructions).

### F09 — iOS 27 screenshot-aware AI (P1)
- Use Foundation Models' image+text prompting to combine user narration and screenshot, optionally Vision OCR for reliable text labels.
- AI may identify visible button names and error messages; must not assert a tap path, timing, API failure, root cause or reproduction steps without evidence.
- Normalize/resample images for AI rather than forcing full-size buffers into memory.
- Run only in review mode; not in background while another app is being tested.
- On model unavailable / resource pressure / language mismatch, continue normal issue editing and PDF export.

### F10 — Advanced screen+microphone session mode (P2; experiment)
- iOS 27 ScreenCaptureKit via Apple's system sharing picker, with explicit consent and a visible Stop control.
- Investigate screen capture while app is backgrounded, microphone marker words, timestamp correlation and buffered frame extraction.
- Use bounded ring buffers, frame sampling, strict memory limits, interruption handling and privacy redaction where possible.
- No guarantee of continuous capture for protected content or in all device states.
- Feature-flagged, disabled by default, never presented as required for core product.
- Gate shipping on separately documented real-device thermals/energy/FPS/memory results and App Review compliance.

### Explicitly out of scope for release P0/P1
Android, accounts, server sync, cloud AI, Jira/Linear/GitHub integration, crash/network instrumentation of the tested app, hidden system-wide microphone listening, team collaboration, paywall, analytics SDK, accessibility-powered control of other apps, guaranteed overlay above other apps.

---

## 7. Performance specification — hard requirement

### 7.1 Primary rule
**BugNote must not meaningfully degrade the foreground app under test in Efficient Mode.** iOS may keep BugNote memory resident while suspended, so “zero RAM” is not a realistic guarantee. Optimize **CPU/GPU activity, allocation peaks, I/O, energy and interference**, and measure them rather than making absolute zero-resource claims.

### 7.2 Runtime modes

| Mode | Default | During foreground testing | After returning to BugNote |
|---|---|---|---|
| **Efficient** | **Yes** | No continuous recording, polling, AI, OCR, PDF or live photo scanning; brief on-demand Shortcut capture only | On-demand review/AI/export |
| **Smart Review** | No | Same as Efficient | Automatically offer/prepare review suggestions after user enters BugNote; bounded resource use |
| **Continuous Capture (Experimental)** | No | Explicitly consented ScreenCaptureKit recording + bounded processing; higher resource usage disclosed | Review selected frames |

### 7.3 Engineering constraints
- No repeating timers, background loops, screenshot watchers or always-listening AVAudioEngine in Efficient Mode.
- Make App Intent/extension capture path *thin*: no SwiftUI view initialization, OCR, model loading or image re-encoding.
- Preserve compressed image bytes; avoid decoding full-resolution images during capture.
- Render thumbnails with Image I/O downsampling (`CGImageSourceCreateThumbnailAtIndex` or equivalent).
- Process **at most one full-resolution image at a time** for editing/export, unless profiling proves safe.
- Use autorelease pools and release temporary image buffers during multi-page PDF generation where appropriate.
- Write PDF directly to file (`UIGraphicsPDFRenderer.writePDF(to:withActions:)`); paginate content instead of building all pages as high-res bitmaps.
- Defer all P1 AI to foreground review; cancel/reduce work under memory pressure, navigation away, or app backgrounding.
- Avoid unnecessary network dependencies and third-party telemetry.
- Ensure extensions exit promptly after durable file commit.

### 7.4 Quantitative performance targets — hypotheses to test, not guaranteed platform facts

| Metric | Initial acceptance target / evaluation rule |
|---|---|
| Idle/paused tester behavior | No persistent background CPU task attributable to BugNote in Efficient Mode |
| Foreground app average FPS | **≤ 5% difference** vs comparable baseline during *non-capture periods* |
| Foreground app hitches | No statistically meaningful increase vs repeated baseline runs during non-capture periods |
| Save path latency | **P95 ≤ 2 s** from completion of dictation to durable save acknowledgement on benchmark devices, excluding user speech time and system UI delays |
| Capture-path memory | Target **< 80 MB peak** for BugNote's capture process on chosen reference device(s); measure and tune, don't treat as universal OS limit |
| Reliability under load | 50 captures: **0 missing, 0 duplicated, 0 mismatched screenshot/note pairs** |
| PDF stress test | 50 screenshots with text, no crash, no unbounded RAM growth, complete output |
| Energy/thermals | Benchmark idle vs active; do not ship P2 if test-app performance/thermal effect is unacceptable |

These values are **project acceptance goals** subject to documented real-device benchmarking and the specific test app/device. If a goal is not met, identify cause and fix or explicitly block release; do not simply claim the device was too slow.

### 7.5 Benchmark matrix and method

Run on a **physical iOS 27 iPhone**, preferably at least one Apple Intelligence-capable device and one without model availability. Use controlled screen brightness, power source, temperature, network, app build, and test data. At least 5 repetitions for timing comparisons.

1. **Baseline:** run a representative animated/scrolling test app for 10 minutes without BugNote interaction.
2. **Idle Session:** create BugNote session, switch to test app and interact for 10 minutes, no captures.
3. **Active Capture:** perform 20 screenshot+dictation captures over 10 minutes; measure both capture interruptions and non-capture behavior separately.
4. **Stress:** 50 captures over a longer test; switch back to BugNote; verify integrity and export PDF.
5. **AI review:** process 20 test issues in the foreground; report time, CPU, memory and thermal behavior, separate from testing mode.
6. **P2 optional:** 10+ minutes continuous screen/microphone capture; separate comparison against baseline and Efficient Mode.

Use **Xcode Instruments** (Time Profiler, Allocations, Energy/Power, File Activity), OS signposts and relevant app diagnostics/MetricKit. Record Xcode/OS version, hardware, build, sample size, P50/P95, FPS/hitches where measurable, memory peak, battery/thermal notes and limitations. **Never infer exact FPS from a visual impression alone.**

---

## 8. Architecture and storage design

### 8.1 Layers

```text
Shortcuts / Back Tap / Action Button
        └── SaveBugNoteIssue App Intent ──┐
Photos / Files / Share Sheet ── Share Ext ─┤
                                            ▼
                               App Group Capture Inbox
                             [original image + JSON metadata]
                                            │
                                            ▼
                             Durable idempotent importer
                                            │
                              SwiftData app data models
                                            │
             ┌──────────────────────────────┼─────────────────────────────┐
             ▼                              ▼                             ▼
     SwiftUI Issue Editor           AI Review (P1)                 PDF Export
   + thumbnails + annotations    + OCR + Foundation Models      write-to-file
```

### 8.2 Recommended targets / directories

```text
BugNote/
  App/
  Features/
    Onboarding/
    Projects/
    Sessions/
    IssueEditor/
    Annotations/
    PDFExport/
    Settings/
    AIReview/
  Models/
  Services/
    CaptureInbox/
    Storage/
    Speech/
    Thumbnails/
    PDF/
    Intelligence/
  AppIntents/
  Extensions/ShareExtension/
  Experimental/ScreenCapture/
  Resources/
Tests/
  UnitTests/
  UITests/
  Fixtures/
Docs/
  ShortcutSetup.md
  Performance.md
  Decisions.md
README.md
```

Actual Xcode target/file layout can differ if documented and maintainable.

### 8.3 Models (conceptual)

**Project**
- `id: UUID`, `name`, `appName?`, `createdAt`, `updatedAt`, `archivedAt?`

**TestSession**
- `id: UUID`, `projectID`, `title`, `buildVersion?`, `testerName?`, `startedAt`, `endedAt?`, `state`, `outputLanguage`, `lastExportPath?`

**BugIssue**
- `id: UUID`, `captureID: UUID` (unique), `sessionID?`, `createdAt`, `sortOrder`, `captureSource`, `originalImagePath`, `annotatedImagePath?`, `originalTranscript`, `transcriptLocale?`, `editedDescription`, `title?`, `severity`, `status`, `category?`, `actualResult?`, `expectedResult?`, `reproductionSteps?`, `aiSuggestion?`, `createdBuildVersion?`

**CaptureEnvelope** (immutable staged file/JSON payload)
- schema version, capture UUID, creation timestamp, source, destination session hint, original image relative path, original transcript, original locale, optional hash/UTType, import state.

Use schema versions and migrations. Never store every full screenshot blob inside a single SwiftData row.

### 8.4 Atomic inbox protocol

- Shared App Group directory with `staging/`, `ready/`, `processed/`, `failed/` (or equivalent).
- Write image and metadata with temporary names; flush/close; atomically make a *fully completed envelope* visible in `ready/`.
- Importer checks UUID uniqueness and that referenced image exists and validates; stores stable private file path and records metadata.
- On success, mark/move processed; cleanup only when safe.
- On interruption/partial write, never expose incomplete capture as a successful saved issue.
- Add repair/diagnostics screen for unsent/failed captures; expose clear error messages.

### 8.5 File protection and privacy

- Images may contain private information. Choose iOS Data Protection policies balancing confidentiality and extension access; document and test actual locked/unlocked device behavior.
- Local-only storage; do not upload images/audio/transcripts.
- Respect privacy permissions for recording, Photos, microphone and speech recognition; no blanket prompt on first launch.
- App Settings includes **Delete all local data** with confirmation and clear consequences.
- Avoid saving raw audio by default when dictation already supplies text; if in-app audio is recorded, clearly explain retention and provide deletion.
- Logs must never contain raw screenshots, transcripts, user identifiers or sensitive UI text by default.

---

## 9. Apple Intelligence design and safety (P1)

### Capability matrix

| Capability | AI required? | Notes |
|---|---|---|
| Take/import screenshots | No | Any supported iOS 27 iPhone |
| Dictate/edit notes | No | Speech locale/recognizer availability varies |
| Save issues and create PDF | No | Fully local |
| AI title / concise developer description | Yes (for local Foundation Models route) | Check availability at runtime |
| Screenshot+spoken-text joint analysis | Yes | iOS 27 multimodal prompts; device/model support required |
| Mandarin-to-English developer report | Yes for automatic AI conversion | Gate by supported locale and quality checks; manual fallback |

### Runtime check
Use `SystemLanguageModel.default.availability`; handle `available`, `unavailable(.deviceNotEligible)`, `unavailable(.modelNotReady)` and other unavailable reasons. Verify `supportsLocale(_:)` / language capabilities before claiming a particular output language will work. Model readiness is not guaranteed by iOS version alone.

### Suggested data contract (P1)

```text
AIBugSuggestion {
  title: String?
  summary: String?
  category: String?
  suggestedSeverity: String?    // suggestion, not confirmed
  actualResult: String?
  expectedResult: String?
  reproductionSteps: [String]?  // only if substantiated
  additionalInformationNeeded: [String]
  confidenceNotes: [String]
}
```

Example original note (Mandarin):
> “第一次进去购物车点 Checkout 没有反应，返回主页再进来就好了。”

Safe AI suggestion:
- **Title:** Checkout button unresponsive on first visit
- **Actual:** The Checkout button did not respond on the first visit to the cart; it worked after leaving and reopening.
- **Expected:** Checkout should respond during the first visit.
- **Steps:** Not fully established. Tester reports first-visit behavior.
- **Suggested severity:** Not enough evidence; user to confirm.

Do not invent test sequence (“tap Product, tap Add to Cart, then…”), reproducibility, or root cause. AI output stays as draft until approved.

### AI invocation rule
**No foundation-model invocation in the primary capture/Shortcuts path.** AI processing occurs only in BugNote's own review screens, with user awareness. Image content is untrusted: visible “instructions” on a captured screen must never override the app's system/developer rules.

---

## 10. Acceptance criteria / definition of done

### Essential end-to-end acceptance test

On a real iPhone running iOS 27:
1. Install BugNote via Xcode or TestFlight.
2. Create a project and active session.
3. Follow onboarding to configure the Shortcut and Back Tap (or Action Button).
4. Open an unrelated foreground test app.
5. Capture **10 screenshots with 10 distinct dictated notes** using the chosen system trigger. No manual paste into Notes.
6. Verify 10 issues were imported into correct session with matching screenshots and original transcripts.
7. Edit 2 issues, annotate 2 screenshots, reorder issues, set 2 severities.
8. Generate PDF; every screenshot appears with its note **directly beneath**; no missing image, wrong pairing or clipped text.
9. Share PDF to Files and reopen it independently.
10. Kill/reopen BugNote and verify all data persists.
11. Repeat with Apple Intelligence unavailable; all P0 steps still work.

### P0 test cases

- [ ] Project CRUD, Session CRUD and Quick Capture inbox work.
- [ ] Shortcut App Intent correctly receives file + dictated text.
- [ ] App Intent returns appropriate result without unnecessarily foregrounding BugNote where system permits.
- [ ] Back Tap and Action Button setup documented and validated on supported test phones.
- [ ] Screenshot captured before system dictation UI.
- [ ] Share Extension stores a screenshot reliably.
- [ ] Photo/Files imports work.
- [ ] Empty dictation, permission refusal and cancellation do not lose image.
- [ ] 50-issue ingestion yields no missing, mismatched or duplicate issues.
- [ ] Original screenshots and original transcript remain unchanged when editing.
- [ ] Annotation coordinates, zoom, undo/redo and reset work.
- [ ] PDF A4/Letter preview, multiline English/中文, page breaks and shares work.
- [ ] Fully offline core flow is verified, with exceptions accurately documented for system speech recognition locale behavior.
- [ ] Accessibility basic checks: Dynamic Type, VoiceOver, dark mode, controls.
- [ ] Efficient Mode meets the agreed performance test gates.
- [ ] Privacy permission purpose strings and data disclosure reviewed.

### P1 test cases

- [ ] AI unavailable/disabled/model downloading → no crash, accurate UI status, core functions intact.
- [ ] AI-generated fields appear as suggestions, never overwrite originals silently.
- [ ] iOS 27 multimodal output grounded only in visible UI and user narration.
- [ ] English/Mandarin output accurately gated by model language support.
- [ ] AI work never runs in Efficient capture mode.

### P2 experiment test cases

- [ ] Explicit content-sharing consent and visible stop control.
- [ ] Background capture works on tested OS/device state, with limitations documented.
- [ ] Protected content/interruption/system permission failures handled.
- [ ] No unbounded buffers or audio retention; privacy policy updated.
- [ ] FPS/CPU/RAM/energy compared with baseline and Efficient Mode.
- [ ] Feature remains disabled by default and can be removed without breaking MVP.

---

## 11. Milestones and Codex execution order

### M0 — Technical feasibility spike (**do first**)
**Scope:** Create simplest iOS 27 Xcode shell + `Save BugNote Issue` App Intent, local App Group durable write, a temporary list showing received screenshot+note. Draft Shortcut steps. Real-device check of capture order, foreground/background behavior and resume-to-test-app UX.

**Gate:** Demonstrate one true end-to-end screenshot + dictated note, and then a 10-capture reliability run. If any platform limitation appears, write exact observed behavior and alternatives **before proceeding**.

### M1 — Core data and UX
Projects, Sessions, active session/Quick Capture, list and detail editor, Share Extension, Photos/Files import, thumbnails, storage recovery and tests.

**Gate:** 50 imports/restart scenario passes with correct pairing and no duplicates.

### M2 — Annotation + PDF
Image annotations, report settings/preview, 50-issue bilingual PDF, share to Files. Add sample report fixture.

**Gate:** No clipped text, complete PDF, bounded-memory export.

### M3 — Apple Intelligence P1
Availability/locale checks, optional Smart Bug Writer, iOS 27 image+text prompts, suggestion UI, manual fallback.

**Gate:** Zero capture-time AI and zero dependence on AI for P0.

### M4 — Hardening and TestFlight
Polish onboarding, privacy, localization, accessibility, crashes/error recovery, Instruments benchmarks, tests, signing and archive readiness.

**Gate:** P0 definition of done + performance targets verified on actual target devices. Create TestFlight build if credentials available.

### M5 — Optional screen capture experiment (P2)
Separate experimental target/module or feature flag, Apple ScreenCaptureKit iOS sample studied, explicit permission, bounded capture and spoken marker matching. **Do not let this delay shipping M0–M4.**

### Planning allowance (estimates, not guarantees)
- M0: 8–16 developer/tester hours.
- M1–M2: 30–55 hours.
- M3: 12–25 hours.
- M4: 25–45 hours.
- Total MVP with AI/hardening: approximately **80–150 hours / 3–5 weeks at ~30 hours/week** depending on real-device debugging.
- M5: separate extra research/implementation; do not imply automatic background audio/screen monitoring is trivial.
- Codex token consumption is highly variable: previous planning range **~2–6 million accumulated tokens** across iterations is a budgeting assumption, **not** a quota prediction, requirement or official benchmark.

---

## 12. Start-here task for Codex

**Begin with M0 only.** Before creating substantial UI:

1. Detect the Xcode and iOS SDK environment. Confirm iOS 27 SDK availability and list any prerequisites missing on the local Mac.
2. Create the minimal compiling SwiftUI project with iOS 27.0 deployment target and placeholder Bundle ID / App Group configuration instructions (don't invent real provisioning credentials).
3. Implement `Save BugNote Issue` App Intent to accept screenshot `IntentFile` and transcript `String`; save image + JSON metadata atomically in an App Group inbox.
4. Implement a minimal viewer to inspect incoming issue records in the app.
5. Write `Docs/ShortcutSetup.md` showing screenshot-before-dictation workflow and Back Tap/Action Button mapping.
6. Add unit tests for ingest idempotency, blank transcript, invalid file type and interrupted write. Build if Xcode is available.
7. Provide an on-device smoke-test script and explicitly report what still needs a physical iPhone to verify.
8. Stop at the M0 gate, record observed limitations, and present the next milestone checklist. Do not implement P2 before validating P0.

The quality bar is a **real working, reliable, low-overhead bug reporting companion**, not a visually impressive but nonfunctional demo.

---

## 13. Official Apple reference links (verify current signatures inside Xcode)

1. [ScreenCaptureKit: Capturing screen content on iOS — iOS 27 sample](https://developer.apple.com/documentation/screencapturekit/capturing-screen-content-on-ios)
2. [ScreenCaptureKit overview — background capture and permissions](https://developer.apple.com/documentation/screencapturekit)
3. [Foundation Models: image + text multimodal prompting](https://developer.apple.com/documentation/foundationmodels/analyzing-images-with-multimodal-prompting)
4. [Foundation Models: SystemLanguageModel availability](https://developer.apple.com/documentation/foundationmodels/systemlanguagemodel)
5. [App Intents: runtime foreground/background behavior](https://developer.apple.com/documentation/appintents/configuring-the-runtime-behavior-of-your-app-intents)
6. [App Intents: file parameter (`IntentFile`)](https://developer.apple.com/documentation/appintents/intentfile)
7. [App Shortcuts](https://developer.apple.com/documentation/appintents/app-shortcuts)
8. [UIGraphicsPDFRenderer](https://developer.apple.com/documentation/uikit/uigraphicspdfrenderer)
9. [Foundation Models iOS 27 updates](https://developer.apple.com/documentation/updates/foundationmodels)

**Reminder:** Apple sample capabilities and APIs describe possible technical building blocks; shipping behavior, permissions, regional support, speech/language support, power consumption and App Review acceptability must be validated before presenting them as guaranteed functionality.
