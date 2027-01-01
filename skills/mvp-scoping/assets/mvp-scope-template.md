# MVP scope — [product / intended release]

- Scope version / date / prior version and upstream artifact locators (unknown dates explicitly labeled):
- Owner / reviewers (unknown names or roles pending assignment):
- Mode: experiment/prototype / limited real-user pilot / general release (label each separate alternative)
- Status: DRAFT / ready for owner review / owner-approved scope (explicit version/mode/IDs only)
- Recommendation: review / HOLD / narrow / further learning (scope affected, why):
- Owner decision / source / date / included IDs and constraints, or pending:
- Implementation / data access / release authorization: separately explicit, or not granted

## Outcome and boundaries

- Intended audience, trigger, current workaround, useful outcome and goal ID:
- Evidence for/against and limits (IDs / sources / dates); hypotheses and previous decisions:
- Learning question / decision this slice supports:
- Constraints: budget, time, capability, platform, policies, existing commitments (hard/preference/assumed/unknown; source):
- Journey: entry/necessary access -> steps -> observable result -> exit/fallback; include relevant failure, recovery and existing affected behavior.

## Candidate boundaries

| Mode and scope alternative | Outcome / learning enabled | Dependencies, effort/operational drivers and fit evidence (or unknown) | Trade-off / reason recommended or not |
| --- | --- | --- | --- |
| Broad request / baseline | | | |
| Proposed bounded slice | | | |

Compare another safe narrower or learning-only alternative when useful. Do not promise fit without evidence or treat alternatives that lack a complete outcome as usable products.

## Scope ledger

| Mode / scope or upstream ID(s) | Journey / goal / evidence / rationale | Candidate retained? | Effective disposition: NOW / LATER / EXCLUDED / BLOCKED | Owner-confirmed / proposed (decision source or pending) | Prerequisite IDs / constraints | Revisit condition or impact |
| --- | --- | --- | --- | --- | --- | --- |

Candidate retained = needed in the proposed boundary, including indispensable quality/safety and operational controls. NOW = currently includable for this mode (not authorization or implementation/release readiness). LATER = potential subsequent scope, not promise. EXCLUDED = explicit non-goal. BLOCKED = cannot proceed until specified prerequisite/decision is resolved; propagate to dependents. A retained blocked candidate must be recorded as BLOCKED rather than NOW; identify its prerequisite and preserve its ID for eventual prioritization. Show why any proposed cut or changed commitment is acceptable only subject to the appropriate owner decision.

## Verification and learning (separate)

| Acceptance test ID / scope or upstream IDs | Setup, action, observable pass condition (success, relevant failure/denial/recovery) | Status / evidence |
| --- | --- | --- |

Planned tests are not run; reuse PRD test IDs and record gaps. Do not claim a release can ship because tests are planned.

| Learning question / goal ID | Signal definition / denominator if applicable / cohort / time window / collection method / counting and dropout conventions (or TBD) | Baseline / target (observed, unknown, owner-set, proposed or TBD) and rationale | Limitations / next decision |
| --- | --- | --- | --- |

## Dependencies and decision log

| Issue ID / source | Affected and dependent IDs / impact | Resolution owner or pending assignment / next action and condition | Blocking? / status |
| --- | --- | --- | --- |

Account for permission/consent, feasibility/estimate, relevant quality, privacy/security, data integrity and support. If essential gaps remain, identify the excluded affected chain or explicitly HOLD the real-use scope. If proposed, describe a safe independent or synthetic-only learning slice and its own limits/status.

## Handoff

- Exact version / mode / retained candidate IDs (including mandatory dependencies/controls); distinguish currently includable NOW from retained BLOCKED:
- LATER, EXCLUDED, BLOCKED IDs, prerequisite IDs and dependents (no prioritization/build readiness inferred):
- Constraint fit and confidence; test and learning measurement links:
- Owner decision status, remaining decisions and next review/verification step:

## Changes (revision only)

| Version/date | Affected IDs and prior disposition -> proposed disposition | Source/reason / dependency, verification and outcome impact | Decision / renewed approval status |
| --- | --- | --- | --- |

Combine sections for simple scope; retain traceability, closure, status and learning intent.
