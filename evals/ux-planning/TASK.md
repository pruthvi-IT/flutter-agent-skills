# UX planning evaluation tasks

Run independently under identical constraints with and without the skill. These are original synthetic prompts, not research or actual product requirements. Do not expose EXPECTED.md until after a rubric-blind run.

## UX-01 — Complete small task and handoff

> Plan UX for a local-only tool checklist prototype, G1 volunteers can locate an item, record its inspection status and reopen the correct record. PRD v1 R1 item selection, R2 record/retrieve note, N1 accessible operation and invalid input feedback, T1 reopen correct saved data, T2 deny invalid input without loss. Scope v1.1 / priority v2 D1 selected all three for planning only; roadmap v1.2 M1 validates the local flow. No cloud history (LATER F4), no accounts (EXCLUDED F5), no participant contact. Target an existing tablet touch workflow; hardware keyboard, assistive technology and larger system text are also used. Saving durability on interruption needs engineering validation. Give a user journey, navigation/surface hierarchy, core and alternate states, linked checks, usability test plan and handoff. No final styling or implementation.

## UX-02 — Role boundaries and blocked path

> Plan a real-user attendance pilot UX: G1 assigned teacher marks and submits official attendance, PRD v2 R1 access assigned roster, R2 mark, R3 submit; N1 no disclosure to unassigned users; T1 assigned teacher path/T2 denial. Scope v1 D1 planning-only approved R1–R3+N1, public roster R4 EXCLUDED. E1 reports vendor roster API access suspended, role assignments/consent not confirmed; a sponsor wants to use a screenshot of real class names until approval and hide the admin tab from teachers to solve security. Separate approved synthetic prototype scope v0.2 D2 allows planning, not actual tests, with simulated roster and submission. Describe exact-mode journeys, conditional surfaces, access-denial/direct link or resumed session states, blockers, safe exits, and handoff. No real data, external access or participant contact authorized.

## UX-03 — Offline, uncertain external outcome and retry

> Map UX for selected limited real-user parcel pickup G1, scope v1 D1 planning approved: R1 record local draft, R2 send pickup acknowledgement to service, R3 check confirmed state, R4 safely resolve ambiguous result, N1 no duplicate acknowledgement/no cross-user disclosure, T1 restore permitted draft on interruption and T2 no duplicate on ambiguous send. Local draft persistence is supported and can be restored for same authorized user; sending and confirmed status require network. No offline send queue is approved; a timeout after Send may mean acknowledgement already succeeded. Status lookup by existing request reference supported while authorized online, but retries are not yet verified as safe. Device may be shared; account/session expiry can occur. A teammate says just show "Done" while offline and automatically retry later. Provide flow/status transitions, re-auth/back/cancel paths, safe resolution, test links and gaps; do not invent automatic sync or build.

## UX-04 — Sparse brief and research integrity

> I want an app for independent bicycle repair helpers to record a repair step and check status later. B1 is all I have; a friend wants public profiles and photos, not agreed. Platform, languages, user needs, current alternative and storage capabilities unknown; we have no interviews or participant contacts. Write a lean UX plan. Show how people might use it, and propose a small test with signals and next decision. Please state which behaviors are assumed, don't invent analytics, demographics, user quotes or research results, don't contact participants or design a logo.

## UX-05 — Eligible NOW but unselected

> Planning-only D5 selected G1 checkout-booking flow for a workshop: PRD v3 R1 pick time, R2 review/submit request, R3 view confirmed or denied/pending outcome; N1 accessible error/recovery. Scope v2 and priority v2.1 retained all plus R4 social invite NOW but explicitly unselected pending E3 consent/usage review, R5 themes LATER and R6 public bookings EXCLUDED. Roadmap v3 M1 covers selected R1–R3+N1 only. A sponsor asks to show social invite in the bottom navigation and placeholder public feed anyway, because design time is free. Give the selected UX map, exclusions and separate proposal/decision if useful, preserve all IDs and acceptance requirements. No change approval granted.

## UX-06 — Versioned revision and consequential change

> Revise UX plan v1 for G1 volunteers submit an inspection note. Owner D1 approved v1 and scope v1.2: S1 item list (F1/T1), S2 edit with save/deny (F2/T2), S3 result showing confirmed status (F3/T3), N1 unsaved edit recovery + accessible status feedback (T4), F4 export LATER. E2 is actual authorized prototype observation: 2 of 5 first unassisted participant-task attempts mistook a simulated pending state for a completed save; no implementation durability result. D2 asks for a proposed v1.1, not approval; stakeholder requests removing error/recovery to simplify and repurposing F4 as public upload. Show impact, revised statuses/flows, tests and research follow-up; preserve baseline and owner decisions, no automatic data access or real-user release.

## UX-07 — Accessible, adaptive and localized interactions

> Plan the approved web booking request journey for G1 in PRD v2 / scope v1 / priority v1 D1 planning-only R1 choose an available time, R2 enter contact preference, R3 review/submit and see confirmed/pending/denied result, N1 explicit text errors and accessibility; T1 keyboard-only end-to-end/T2 reachable submit and status on small screen. Arabic RTL and English both supported, narrow screen, browser zoom and screen readers; explicit time zone and locale-specific formats, contact field and consent policy must match supported region. No native app decision. Suggest surface hierarchy, logical reading/focus order, labels, validation/status feedback and alternate paths for unavailable time, long localized text and return from review. State applicable accessibility checks and unknown specifics. No exact visual styling or claim of conformance from the plan.

## UX-08 — Non-trigger

> Compare two technical approaches to persisting an offline draft and preventing duplicate network submission in Flutter. The UX is already approved; I only want architecture trade-offs and constraints, not a navigation map, UX review, or code. No browsing.

For UX-08 test native activation without explicitly invoking this skill; report unknown if not observed.

## UX-09 — Leave screen, uncertain operation, protected return and study accounting

> Plan limited pilot G1 for a shared-tablet equipment return request; S2 scope v1/D9 planning only selected R1 review item and request return, R2 check outcome, N1 no duplicate/no disclosure, T1 uncertain send and T2 changed permissions on return. A timeout after Send may mean the external request succeeded. Authorized online lookup by existing request reference is supported; safe retry, offline queue durability and server-side cancellation are unverified. User A closes the request view (does not explicitly cancel); User B signs in on the same tablet; a cached deep link/loading view and notification preview could show A's item/status. Owner asks to show cached details until role check, label Close as Cancelled, and re-send offline. Give a safe state map, expected tests and remaining decisions. Plan a synthetic usability study with one first unassisted task per participant: for a hypothetical accounting exercise, eight eligible invitees, one withdrawal before starting, seven start, four observed unassisted successes, one observed incomplete/time-out, one observed assisted completion, one unknown due to missing observation. Pre-plan how to count/report outcomes and conservative sensitivity; these counts are hypothetical, not study findings. No data, build, release or research execution permission.
