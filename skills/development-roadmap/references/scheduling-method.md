# Scheduling checks and worked examples

This is an original planning aid for this skill, not a standard, prescribed methodology or promise of predictive accuracy. Use only the detail needed for the request.

## A defensible sequence

1. Establish the exact goal, mode, scope/priority version and approval status. Preserve protected controls and previously agreed exclusions; record current eligibility separately when a gate changes.
2. List all eligible work and prerequisites by ID. For each prerequisite, verify whether it is already satisfied (with evidence), an eligible predecessor, or unresolved. Propagate unresolved essential prerequisites through all downstream dependencies. If A needs B and B needs A, neither has a valid preceding completion unless the dependency is clarified (e.g., an explicitly verified joint deliverable). Do not resolve a cycle simply by rearranging the words.
3. Select only a dependency-closed set permitted by the stated mode. Preserve a previously chosen set: NOW/eligible is not selected or necessarily ready to start. Available residual capacity does not select a previously unselected NOW item; carry its original status and reason, and seek an explicit owner decision on any proposed addition. All mandatory work for the intended outcome must be accounted for even when it is blocked. Preserve relative priority where compatible with dependencies. Explain sequencing differences: a high-priority outcome may require a lower-ranked enabling step first, not a new priority ranking.
4. Count shared work once and compare net capacity to work effort **per constrained person or role**. Use one compatible unit and period. If people cover several roles, their time is one shared constraint as well as any skill restrictions. Sum gross availability minus reserve only where both are supplied and apply to the same window. If available capacity is already net of reserve/maintenance, do not subtract again. Don't equate story points, labor hours, person-days, elapsed days or money without a grounded conversion; a missing estimate is not zero.
5. Check the schedule in time order. Use eligible predecessor finish gates before starting dependents (unless the dependency explicitly permits partial overlap). A person may not be allocated beyond their availability in a time slot. Elapsed waiting/lead time consumes calendar time, not team effort unless work is involved. Sum only compatible effort; do not assume dividing its sum by team size gives elapsed duration. Parallel work needs both independent prerequisites and resources, and some packages must be contiguous or cannot be subdivided. A per-role total can be within capacity while its required completion order still cannot fit the window. If an earliest finish is claimed, show the actual feasible slot allocation against known calendars and constraints; a rough lower bound is not a proven achievable schedule.
6. Account for uncertainty: if estimates are ranges, test supported optimistic and conservative scenarios rather than presenting an unsupported probability or precise date. Summing all low/high bounds means those simultaneous scenarios, not guaranteed bounds if assumptions are correlated or unknown. Distinguish known, assumed and missing values. Unknown lead time of an indispensable gate means conditional timing, not zero waiting time. If an owner changes time or resource limits, recheck the exact affected chain.

## Worked example A — small solo planning window (synthetic)

Owner-approved local workshop inventory pilot scope v1, goal G1: record and retrieve one tool's status, including data recovery and usable access. No real pilot has yet been authorized. Solo developer confirms ten working days from a not-yet-fixed start date, 1 person-day per working day, two working days reserved for uncertainty/other obligations, no holidays assumed **only for relative slot arithmetic**. Approved planning scope includes W1–W4 (estimates include package-level tests):

| Work | Predecessor | Effort (person-days) | Planned relative slot |
| --- | --- | --- | --- |
| W1 storage + restore test | prerequisites confirmed available | 2 | 1–2 |
| W2 record + retrieve | W1 | 3 | 3–5 |
| W3 accessible operation + negative-path validation | W2 | 1 | 6 |
| W4 integration and pilot acceptance tests | W3 | 2 | 7–8 |

Required effort = 2 + 3 + 1 + 2 = 8 person-days. Gross capacity = 10 × 1 = 10; net capacity = 10 − 2 reserved = 8; usable residual = 8 − 8 = 0. Slots 9–10 remain reserved, not free time for features. The owner marks W5 barcode support LATER; it is not scheduled. W1 is a prerequisite milestone (verify restore after interruption), W2 demonstrates an internal record/retrieve path, W3/W4 gates accessibility and full pilot acceptance, including restore, error denial and integrity checks. Internal demo is not readiness for real users. Pilot rollout, monitoring and recovery responsibilities must be decided and verified before exposure; if such necessary preparation is not included in the estimate, actual pilot-release fit is unverified even though the four-package internal work fits. A dated forecast is unavailable; no work has been executed.

## Worked example B — total capacity can mislead (synthetic)

A five-working-day internal demo window, no reserve requested; one designer is available only slot 1 (1 person-day net), and one developer slots 1–5 (5 person-days net). Work estimates are confirmed, include package-level verification, and cannot be split or reassigned:

- D1 interaction design, designer 1 day.
- D2 clickable interaction review, designer 1 day, after D1 and developer's T1.
- T1 implement demo behavior, developer 2 days, after D1.
- T2 integrate review decisions and test, developer 1 day, after D2.

Total labor effort = 5 person-days versus 6 total person-days, but designer demand 2 > 1; D2 cannot run under existing capacity, so T2 and the outcome cannot fit as planned. T1 can conditionally follow D1; it may not be represented as whole demo delivery. Extra approved designer availability at slot 4 would enable D1 slot 1, T1 slots 2–3, D2 slot 4, T2 slot 5 under the same estimates. Approval of the capacity change is required; until then the full outcome is HOLD for the existing hard deadline. A hypothetical second designer is not already available.

Even if the designer had two early slots 1–2 total, D2 still requires T1 to finish first: resource **when** available matters, not just role totals. Confirmed relative availability is sufficient for relative slot arithmetic; without that availability information, present dependency order and missing constraints rather than this precision. Beyond-window hypothetical slots are lower bounds under the stated assumptions, not confirmed staffing availability.

## Worked example C — unresolved external prerequisite

For a real-user pilot, upstream retained NOW work R1 needs vendor access that is no longer authorized; R2 needs R1 and R3 needs R2. Preserve upstream NOW history, assess R1 currently blocked and R2/R3 blocked transitively. A confirmed access refusal or unknown mandatory permission is not a scheduled zero-effort step. By contrast, if there is a valid authorized approval/review path, grounded lead time and explicit success condition, forecast eligible dependent work conditionally on that gate; do not assume its success or permission to access data during the wait. Record the vendor/owner authorization decision, affected IDs and approval conditions. If there is a distinct, already authorized synthetic-only investigation, show it in its own mode rather than granting real access; if not authorized, propose it pending review. No promise of a release date.

## What changes a roadmap decision?

Work is not automatically ready just because it is important, accepted in a PRD or technically feasible. Separately report planning approval, implementation scope and permission, actual acceptance evidence, real-user data/access permission and release/rollout approval. If material constraints change, preserve the baseline and actuals, reforecast only from grounded inputs, and seek an explicit owner decision. If a new package changes approved scope, give it a new proposed ID and do not silently substitute it for retired work. A roadmap's exit criteria are planned checks, not test results or a guarantee of demand.
