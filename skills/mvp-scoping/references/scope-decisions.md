# Scope decisions and a synthetic example

## Boundary checks

- **Minimum for whom?** “All users” usually conceals different journeys. A narrower audience, supported scenario or delivery mode may preserve the core value with fewer dependencies. Check that narrowed scope is compatible with existing decisions and obligations; it is a proposal if the owner has not agreed.
- **Minimum that works, not minimum that demonstrates.** A click-through can test comprehension but cannot prove users get a reliable real-world result. A limited pilot serving actual users still needs controls adequate to the real data and tasks it supports. Keep learning-only prototypes labeled and isolated from production.
- **Cut dependency clusters deliberately.** A feature whose necessary prerequisite is excluded is not in a viable slice; either retain the prerequisite, remove/replace the dependent journey, or block the affected slice. Mark retained candidates with unresolved essential dependencies BLOCKED for that mode rather than NOW; retain their IDs for eventual prioritization only when resolved. Changing a mandatory constraint requires a new owner decision, not a lower priority label.
- **Manual alternatives have costs.** Replacing automation with an available human workflow can reduce unknown implementation scope, but only if access, training, operating burden, service recovery, privacy and verification are credible. Do not conceal unsupported manual labor or put real users at risk.
- **Budget and tests do not establish readiness.** List uncertain effort drivers and validate feasibility; do not infer a delivery date from a desired deadline. A learning signal must match the outcome/decision (observed completed tasks or failures, for example, rather than downloads as proof of value). A real-user release also needs acceptance of retained controls and separate authorization.

## Synthetic example: offline equipment-packing checklist

Fictional inputs for illustrating the method only, not research; input dates and individual owner/reviewer names unknown (roles identified below):
- B1 (owner brief): two weekends, one developer, first slice for solo volunteer leads at venues with no signal; no account or off-device list content, including backups. No verified platform/effort estimate.
- E1: one supplied fictional lead reported missing an adapter after searching old messages. E2: another says paper works; evidence is limited and mixed. H1: a reusable list can reduce searching.
- PRD v0.2 G1: complete a repeat packing check without relying on messages or connectivity. FR-01 reuse a list, FR-02 mark/check completion, FR-03 reopen and resume. NFR-01 operate offline; NFR-02 prevent off-device list export. T-01 through T-05 respectively cover the corresponding requirements (planned). Stakeholder suggestions S1: team sharing, notifications and image attachments. D1: plan only, not implement.

**Alternatives.** Broad collaboration/photo scope adds multi-user access, attachment handling, network and privacy dependencies; it conflicts with B1 and adds no necessary steps to G1. Draft single-person local pilot: open/reuse a list, mark or undo items, check remaining items, close/reopen/resume; if editing/saving fails, signal loss and preserve the prior saved valid state. Existing PRD needs clarification of starting a repeat run versus resuming a run. Platform backup policy and accessible interaction remain necessary. An independent synthetic-only task walkthrough using fictional list items could test whether the repeat/resume flow makes sense; it cannot demonstrate real offline reliability, actual time savings or adoption.

| ID / mode | Candidate retained? / effective disposition | Rationale and status | Dependency / proposed verification |
| --- | --- | --- | --- |
| FR-01 / pilot | Yes / BLOCKED | Needed to repeat G1; reset rule not decided | O1 reset vs resume, NFR-01/02, O3 fit; T-01 exercise repeat and resume once rule agreed |
| FR-02 / pilot | Yes / BLOCKED | Needed to see what remains | FR-01, NFR-01/02, O3; T-02 toggle/undo, visibly identify remaining items |
| FR-03 / pilot | Yes / BLOCKED | Necessary recovery | FR-01/02, NFR-01/02, O3; T-03 reopen without network, state intact |
| NFR-01 / pilot | Yes / BLOCKED | Owner required offline use | O2 confirm target platform, O3; T-04 entire journey with connectivity absent/interrupted |
| NFR-02 / pilot | Yes / BLOCKED | Owner prohibited export; essential dependency | O2 backup/export policy, target platform, O3; T-05 inspect off-device paths with synthetic data online and offline |
| P-01 / pilot | Yes / BLOCKED | Proposed accessible labels/controls and perceivable errors | O2 confirm relevant device/assistive modes, O3; planned task test with supported assistive input |
| P-02 / pilot | Yes / BLOCKED | Proposed control: failed save must not silently lose/corrupt prior state | O2 platform, O3; planned interrupted/failed save, verify previous state and clear failure |
| S1 sharing / pilot | No / EXCLUDED | Conflicts B1 no account/off-device content, and unnecessary to solo journey | Requires changed owner decision and renewed risk assessment |
| S1 photos, notifications / pilot | No / LATER | Not necessary to G1; extra device/storage/permission work | Reconsider only if evidence and capacity justify |
| X-01 / prototype | Yes / NOW | Synthetic repeated-run walkthrough, proposed only | No real lists, transmission, accounts or production access; no execution authorized |

All tests planned and unexecuted. O1: product owner must decide reset semantics; O2: owner and platform capability reviewer must resolve target platform, no-export/backup feasibility and relevant device/assistive modes. O3: developer must verify effort against two weekends, including safeguards, recovery and tests; capacity limit does not establish fit. No actual consent or implementation/release permission inferred.

**Learning measure:** in an authorized future pilot, proportion of observed attempted repeat checks completed without opening another list or messages (numerator: such completed attempts; denominator: all observed started repeat checks, including incomplete attempts and dropouts as not observed successes). Prospectively propose one started run as one attempt, record repeated attempts and distinct eligible solo leads separately and report missing observations. Also record whether an item was missed. Collect minimally via voluntary task observation, not forced telemetry; eligibility details, observation window, counting conventions and target require agreement before collection; baseline unknown, no numeric claims. A future synthetic walkthrough can separately observe confusion between resume and repeat; it cannot substitute for the pilot measure. Revisit scope based on that learning and capacity, not a declared successful feature test.

**Recommendation:** DRAFT/HOLD real-user pilot for all dependent IDs; propose X-01 for owner review as a synthetic learning option if isolated. Owner decision pending. Continue planning only under D1, no build or release authorization. PRD return questions: O1–O3 and P-01/P-02 acceptance. Feature-prioritization handoff retains FR-01–03, NFR-01–02 and P-01–02 as candidates, all effectively BLOCKED for the pilot; no pilot NOW set. X-01 applies only to the separate prototype mode. Preserve all IDs, constraints, blocked dependency closure and non-goals; no claim that blocked work is ready for ranking/build, and do not rank controls against optional features to cut them.

## Sources

- [GOV.UK Service Manual: How the alpha phase works](https://www.gov.uk/service-manual/agile-delivery/how-the-alpha-phase-works) — prototypes can investigate a risky portion of a journey rather than deliver a public working service.
- [GOV.UK Service Manual: How the beta phase works](https://www.gov.uk/service-manual/agile-delivery/how-the-beta-phase-works) — real service rollout, staged user access and operational preparation are different obligations from prototyping.

These sources inform the prototype/pilot distinction; government phase names, assessments and schedules are not required processes for every app. The checklist and example above are original decision guidance, not a compliance standard.
