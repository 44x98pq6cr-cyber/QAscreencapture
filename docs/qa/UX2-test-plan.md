# UX2 · SnapNarrate test and approval plan

Status: design/prototype verification only; user approval PENDING. UX0/UX1 results do not transfer. Current requirements: [UX](../UX.md), [flows](../ux/flows.md), [independent review](../reviews/UX2-review.md). The product UI is English only; these team notes may use Chinese.

## Gates and evidence

| Gate | Owner | Required evidence | Current status |
| --- | --- | --- | --- |
| Requirement consistency | UX architect + independent critic | AC-SN-01–08; one current project, inline history, exact four tabs and global filters | Source/model review PASS; main-agent limited browser run PASS |
| Model logic | Independent test engineer | Fresh `node scripts/check-snapnarrate.mjs` output, source fingerprint, no inherited pass count | 42 PASS / 0 FAIL (model only) |
| Visible prototype | Main agent | Click controls, narrow layout, chooser dismissal, archive/export exceptions; screenshots and exact scope | Limited browser PASS; attribution/limits in UX2-review |
| User task approval | Product owner | Four tasks below; observed time/taps/errors, specific approval or requested changes | NOT RUN |
| Native runtime / implementation | iOS + QA after authorization | Runtime/accessibility and genuine capture/export behavior | NOT RUN; root reports design-demo static build PASS separately |
| Real device feasibility | QA + owner | M0 real-device gate plus new recording capability gate | NOT RUN |

Only the first four gates approve a UX design. They cannot prove real recording, microphone permission, system sharing, durable storage, PDF fidelity, background behavior or native iOS accessibility. No simulator is to be booted for this review.

## Required logical coverage

| AC | Checks |
| --- | --- |
| AC-SN-01 | Projects home: current + named/dated inline history, four tabs and independent plus; history never reactivates current; direct Finish. |
| AC-SN-02 | Captures/Reports default All projects and filtered results show ownership; historical context/filter never changes capture target; one current, no phantom. |
| AC-SN-03 | Explicit chooser; screenshot before optional note; only-image/keyboard path; cancellation safe, UUID idempotence. Durable commit proof NOT RUN. |
| AC-SN-04 | Explicit recording consent/visible state; Stop is not Finish; refusal/cancel safe. Real permissions/system capture NOT RUN. |
| AC-SN-05 | Three finish choices; pending/recording safety; archives retain all; cancel/fail/unknown and stale export never finish; standalone export never finishes. |
| AC-SN-06 | Two-step, skippable/replayable tutorial; actual taps/time recorded separately. 8–12 seconds remains a design target, not a user result. |
| AC-SN-07 | English controls, clear actions, narrow layout and browser accessibility source review. 44px browser CSS does not prove 44pt native targets; native accessibility NOT RUN. |
| AC-SN-08 | Original/edit/history isolation; recovery/privacy/delete gates and independent review/user approval. Real restart/durable recovery/delete NOT RUN. |

## User session measurement

Use [four user tasks](UX2-user-tasks.md) with seeded synthetic content. Start each task from its stated state; reset only between tasks. Record start/end elapsed seconds, all intentional taps (including Back/Cancel/Skip), mis-taps, hesitation, requests for help and outcome. Do not count model event calls as user taps.

Tutorial design target: two steps, at most two progression taps; Skip should take one tap at either step. Target 8–12 seconds is a design budget, not a factual tolerance limit. A person may read faster or slower. Record both actual duration and Skip usage. No automatic capture, timed forced advancement or required tutorial completion.

Owner approves the specific reviewed snapshot after completing/reviewing tasks. Any safety failure (lost/misassigned capture, finish on cancel/failure, hidden active recording) blocks UX approval. Cosmetic feedback is classified separately. Substantial navigation/capture changes require rerunning affected checks and tasks.
