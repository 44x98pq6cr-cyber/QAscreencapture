> Superseded, unapproved proposal. Current user-selected design: [SnapNarrate / Project First](SnapNarrate-design.md).

# QAClipbook homepage v4 proposal

Date: 2026-10-21. Status: homepage visual proposal for user review, not approved UX or implemented recording.

The user explicitly asked to see one homepage before continuing. This proposal changes only a standalone design preview. The existing UX1 model, SwiftUI demo, manifests, and production code are not changed.

## Design plan and review

Palette: white `#FFFFFF`, ink `#151715`, bright yellow `#FFD727`, muted text `#59615D`, separators `#E5E8E3`, soft yellow `#FFF7CF`. The restrained system font keeps the proposal close to native iOS: 30px current-test title, 21px section title, 16px row titles, 13–14px metadata.

Layout: one left-aligned column. Brand and settings → current test with two captures → past tests ordered newest first, with dates, names and counts → floating action toolbar. The single memorable brand gesture is the yellow central plus, with a small original line illustration in the current-test heading.

The initial plan was reviewed against the rejected gray card stack: the finished design uses flat content, useful separators, minimal surfaces, and no empty dashboard statistics. Only the floating toolbar uses a shadow and translucent surface. History is ordinary homepage content, not another navigation destination or tab. The toolbar groups actions rather than pretending Report or Finish are top-level tabs.

## Acceptance criteria

- AC-HOME-01: past tests are shown directly on the homepage, ordered by date and named individually. There is no History button or separate history screen.
- AC-HOME-02: every visible UI string and sample is English. The user's latest English-only product requirement supersedes the earlier bilingual preview requirement. Whole-app localization work is outside this homepage proposal.
- AC-HOME-03: the floating bottom action toolbar has a prominent yellow plus with the explicit text **Start recording**, flanked by **Report** and **Finish test**. No **Add screenshot** control is used. Both screenshot and recording samples are clearly labelled.
- AC-HOME-04: white / near-black / yellow, little gray, original line sketch, concise hierarchy. Past tests use available homepage space.
- AC-HOME-05: all apparent buttons open honest preview explanations. No capture, timer, permission, export, deletion, or navigation result is fabricated.

## Scope and platform limits

`home-v4.html` is a standalone HTML/CSS visual proposal. It uses system fonts, inline original SVG, and no network or external dependencies. Its phone frame and system-status symbols are illustrative. It is not an iOS screenshot and does not prove a mandatory Apple layout or native Liquid Glass behavior. Actual SwiftUI controls, safe areas, accessibility, Dynamic Type, reduced transparency, and iOS 27 runtime behavior need separate implementation and verification.

The homepage has one current test, so the user can always reach **Finish test** directly. Finishing remains subject to the previously confirmed export / save-to-history / keep-testing choices; sharing cancellation or export failure must retain the current test. These states are described, not newly implemented, in this visual sample.

The user's new recording requirement needs a separate scope and feasibility decision before implementation; existing P0 still-capture evidence does not prove cross-app screen recording support. The plus label is a proposed recording entry, not evidence that recording is available.

## Responsive and interaction checks

The design targets a 393 × 852 portrait preview and adapts down to 320 CSS pixels. Homepage content scrolls independently of the fixed bottom action group, with reserved bottom content space and CSS safe-area insets. Buttons have at least 44 × 44 CSS pixels of hit area, visible focus, descriptive accessible names, and no automatic animation. Native iOS VoiceOver and Dynamic Type checks are **NOT RUN**.

All samples are fictional. The recording duration and capture times are sample labels, not measured execution times.

## Tutorial held for the next stage

No first-run overlay is added yet because the user asked to see the homepage first. A possible next-stage budget is two contextual tips, one explicit next tap and a dismiss/skip option on every tip; target 8–12 seconds, not a claimed user tolerance threshold. Recording-entry tap counts must distinguish the app tap from actual OS confirmation; no timing or tap count is reported as tested yet. Validate the tutorial only after the homepage and recording intent are agreed.

## Evidence

- Source and static content review: completed for this proposal.
- Browser screenshots / actual viewport inspection: main agent to record separately.
- Native iOS build, simulator, physical device, recording, accessibility runtime, and usability timing: **NOT RUN**. No simulator was launched.
