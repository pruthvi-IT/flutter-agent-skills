# UX planning checks and worked example

This is original planning guidance; use the checks relevant to your product and supported modes. It is not a universal screen architecture or proof of accessibility, usability or readiness.

## Choose flows before surfaces

- Start with one task outcome and context (e.g., find a loan record, recover an interrupted edit). Trace entry, required authorization/input, operation, feedback, result and exit or resume. Map alternate decisions and cross-role handoffs; avoid adding task-independent pages just to make the app look complete.
- Group content by user task, not internal service/database boundaries. A small task may need a single surface and several meaningful states; a complex task may require separate stages. A navigation label must lead to an eligible action or clearly justified informational content; avoid advertising deferred or denied functionality.
- Define the primary action, optional actions and exit at each stage; leaving a surface is not necessarily cancellation of the action. Describe content order, labels, state/status and control relationships before visual styling. Ensure users can locate themselves and resume or leave safely if interrupted.
- For each protected control and selected user goal ask: which step/surface/state supports it, what does the user perceive and do, what happens if it fails, and how will we verify it? Trace to the requirement, acceptance ID, evidence and decision. A mock screen is not proof of implementation.

## State and transition checks

Select relevant rows; some can be combined. Separate the precondition, observable feedback and permitted state transition. If an underlying capability is unknown, mark the interaction conditional or the affected route HOLD; do not specify false guarantees.

| Condition | UX intent and planned check |
| --- | --- |
| Initial/empty/loading | Distinguish no results from delayed or failed retrieval, communicate progress without a false completion signal, allow meaningful next actions. |
| Invalid input/constrained action | Indicate what needs correction at the point of action; preserve safe input where appropriate. Prevent repeated action when effects could duplicate. |
| Permission denied/session expired | Check authorization before protected content renders or is announced, even on loading/direct entry, back, cached views, resume or notification previews/derived metadata; show neutral locked/denial feedback until verified. Prevent unauthorized actions, provide permitted exit/re-auth/request-access route if available. |
| Local draft/local save | Distinguish unsaved changes and locally durable data. Only label an edit saved if the required durability is established; do not label it submitted. |
| Pending external action | Make pending/queued distinct from success. If interrupted or timed out, show uncertain status until reconciliation; no blind retry of a potentially irreversible or duplicate effect. |
| Offline/unavailable/conflicting data | Specify offline/session permissions, available actions, queue persistence/resume only if supported, stale-data distinction and authorized state recovery/reconciliation without overwriting another state or exposing another user's data; otherwise communicate uncertainty or hold. |
| Confirmed result | Show the actual confirmed outcome, reference/next step if authorized and useful. Avoid invented progress or needless tracking. |
| Back/cancel/destructive action | Distinguish returning/closing from discarding a draft, cancelling a queued operation, requesting external cancellation, and confirmed cancellation/reversal. Explain consequences, preserve permitted draft/discard choice; use review/confirmation or verified undo where warranted. Leaving is not reversal. |
| Accessibility and responsive/adaptive use | Preserve meaningful focus/order, labels, status announcements where applicable, non-color-only feedback and reachable actions across supported input methods, zoom/text sizes and layouts. |

## Accessibility references

- [W3C Web Content Accessibility Guidelines (WCAG) 2.2](https://www.w3.org/TR/WCAG22/) ([version dated 12 Dec 2024](https://www.w3.org/TR/2024/REC-WCAG22-20241212/), W3C Recommendation; checked 2027-01-01). For applicable **web** requirements, review criteria 1.4.1 (color), 1.4.10 (reflow), 2.1.1 (keyboard), 2.4.7 (visible focus), 3.3.1 and 3.3.3 (input errors and suggestions), 4.1.3 (status messages). These are examples of relevant checks, not a complete conformance checklist. Identify required levels and applicable exceptions in the actual product context; do not claim legal or standards conformance from a plan.
- [W3C Guidance on Applying WCAG 2 to Non-Web ICT (WCAG2ICT)](https://www.w3.org/TR/wcag2ict-22/) ([version dated 11 Dec 2025](https://www.w3.org/TR/2025/NOTE-wcag2ict-22-20251211/), Group Note; checked 2027-01-01) explains how to interpret WCAG for non-web software and documents. It is informative, not a new requirement standard. For native apps use applicable project obligations, target platform guidance and actual device/assistive-technology verification; do not automatically apply web-specific numerical rules or claim native compliance.

## Worked example (synthetic, UX planning only)

Owner proposes a local-only prototype for volunteers recording equipment checks. Goal G1: create and retrieve an inspection note even after an interruption. PRD R1 includes F1 choose an item, F2 record/retrieve a note, N1 durable local save and accessible feedback. Scope v1, selection D1 planning-only includes F1/F2/N1. Export F3 is eligible NOW but unselected; shared cloud history F4 LATER. No real roster, remote sync or actual participant access approved. Storage durability and context of use need engineering/owner confirmation. S1/S2/S3 below are proposed conceptual surfaces, not built screens.

| Flow / surface | Primary path | Alternate path / requirement |
| --- | --- | --- |
| J1 / S1 item list | Find/select item → S2 | Empty: explain no items; if synthetic fixture incomplete return safely; no cloud history or export navigation. |
| J2 / S2 detail/edit | Enter note → validate → request local save | Missing required note: identify error in text, keep input where safe. Back with unsaved edits: choice to continue/discard or preserve draft only if supported. |
| J3 / S3 result and return | Confirm local save only once durability verified → reopen S1/S2 and retrieve | Saving, failure, interruption: maintain known draft/save distinction, offer safe retry only if supported, reopen verified data on return; unknown durability blocks claim of recovery. |

For prototype use representative synthetic item data and label simulated save results. Specify focus order S1 selection → S2 heading/labelled field/save control; error text associated with input, no color-only error/status, status communicated without disorienting focus. Check target text scaling and supported input once contexts are known. Proposed acceptance T1: with a valid synthetic note, confirmed save evidence precedes saved feedback; reopening after defined interruption recovers correct authorized data (actual durability test later, not mocked success as proof). T2: empty/invalid/failed save leaves no falsely saved claim; safely recover or exit. Existing project test IDs reused if supplied.

Proposed usability learning (not executed): ask intended volunteers to enter and retrieve a supplied fictitious item note and explain saved vs unsaved state after a simulated error. Recruit only after consent and owner authorization; measure per participant-task first unassisted completed attempt, numerator and denominator, errors and assistance/interpretation, within a pre-agreed observation window; count started, observed incomplete/time-out attempts as unsuccessful, report pre-start withdrawals and missing/unknown observations separately, and pre-agree before testing how unknown outcomes affect the main estimate and conservative sensitivity denominator (e.g., unknown is not an established unassisted success among all started attempts). Do not exclude failures post hoc. Success threshold TBD until owner agrees; prototype training assistance and simulated behavior limit conclusions. Decision: revise ambiguous state/route before UI design; do not infer demand or release readiness.

Output DRAFT pending context/storage/research decisions; a separately approved synthetic mock-up can explore comprehension, but no actual durability, pilot release or research execution claim. F3 remains NOW/unselected and F4 LATER unless renewed owner selection/scope decision; retain their IDs and reasons.
