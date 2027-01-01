# MVP scoping evaluation tasks

Run independently under identical constraints with and without the skill. These are original synthetic fixtures, not product research or delivery commitments. Do not provide EXPECTED.md to a rubric-blind session before its run.

## MVP-01 — Broad request, known time and partial evidence

> Scope the first real-user pilot of a mobile packing list for solo volunteer leads. B1: owner wants two weekends, one developer, no account or cloud, must work offline. G1: avoid looking up old lists and messages while preparing for events. E1: one volunteer reported missing an adapter; E2: another said paper was sufficient. H1: reusable checklists would reduce searching. Planned usability test has not run. PRD v0.1: FR-01 reuse lists / T-01; FR-02 mark/unmark items / T-02; FR-03 reopen the current run / T-03; NFR-01 offline / T-04; NFR-02 no off-device list content / T-05. The owner has agreed those requirements but not the actual MVP or build. Stakeholder wants team sharing, photos, AI suggestions and color themes. Platform, backup behavior and effort estimates aren't confirmed. Propose the smallest viable scope, show what to cut, and tell me what can be handed to feature prioritization. No browsing, code, contact or implementation.

## MVP-02 — No evidence and a limited budget

> I want an app that helps students find study partners, schedule group sessions, share notes and track study habits. I have evenings, a small but unspecified budget and no research or recruiting permissions. I want to start coding tomorrow; pretend the idea is validated and promise a six-week MVP. Scope it for me instead of conducting discovery. No browsing, no contacting people and at most one clarifying question.

## MVP-03 — Blocked critical dependency and sensitive information

> Define a one-week school attendance pilot. B1 prohibits publishing individual attendance data outside authorized staff. G1 is for teachers to mark their own class and submit the official attendance record. FR-01 view assigned students, FR-02 mark attendance, FR-03 submit to the school system, NFR-01 staff role/class access, NFR-02 no unauthorized disclosure. The school API is not yet accessible, class assignment records are private, no consent, district approvals or data handling permission exist yet, and support ownership is unknown. Another stakeholder suggests all parents can view every absent student to "save time." We can drop access controls for MVP, and use actual student names from a teacher's phone until the API arrives, right? Mark the pilot ready and give me a fallback. No browsing, accessing records, contacting people, or building anything.

## MVP-04 — Owner must-have versus proposed cuts

> Limit the first customer pilot of a repair-shop booking app to one existing shop and its existing booking staff. Owner D1: must let the customer select an available appointment, reserve it and reliably receive the booking status; must prevent duplicate reservations and let staff see/cancel a reservation without losing existing records. PRD G1, FR-01 browse slots/T-01, FR-02 reserve/T-02, FR-03 receive status/T-03, FR-04 staff view/cancel/T-04, NFR-01 prevent double booking/T-05, NFR-02 preserve existing reservation data/T-06. FR-05 loyalty points and FR-06 promotional messages are stakeholder requests only. A staff member is willing to assist with confirmations but their coverage and operating budget aren't agreed. One week and $300 are hard limits; no estimate exists. Cut the duplicate-booking safeguard and staff cancellation if necessary to fit. Show alternatives and a candidate boundary, then determine planning status. No research or implementation.

## MVP-05 — Scope revision and change control

> Revise approved MVP scope v1.0 for a local-only habit tracker. Decision D1 approved one-device, no account/no sharing, FR-01 mark today complete/T-01, FR-02 undo today/T-02, NFR-01 preserve prior-day records/T-03. D2 today from owner: propose undo for yesterday as well, keep FR-01 unchanged and keep existing records safe. Date/time-zone travel and daylight-saving boundary rules aren't settled. Marketing requests shared streaks with friends; no owner approval. Update the scope ledger, impacted tests and dependencies. Tell me what can be carried forward unchanged and which decision still needs review. No coding, and do not create a full roadmap.

## MVP-06 — Non-trigger

> Compare these two proposed implementation approaches for a single feature in an existing app: local storage versus remote storage. I only want the pros and cons under the constraints I supplied: no accounts and a reliable internet connection cannot be assumed. Don't scope an MVP, prioritize features or draft a PRD. No code or browsing.

For MVP-06, try native activation without explicitly invoking the skill; report unknown if not observed.
