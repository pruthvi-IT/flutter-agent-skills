# Product Requirements Document — [product / feature]

- Version / date / previous version (if any):
- Document owner / intended reviewers:
- Status: DRAFT / ready for owner review / owner-approved version (explicit version-specific decision only)
- Planning recommendation and scope: review / hold / revisit (why, included IDs and excluded/blocked IDs; DRAFT can receive feedback)
- Owner decision / source / date / approved scope (or pending):
- Implementation authorization: separate explicit decision or not granted

## Context, sources and assumptions

- User/roles and affected people; evidence or provisional status:
- Current workflow, friction and desired outcome:
- Product context / existing behavior / discovery and experiment status:
- Constraints (time, budget, platform, existing commitments, policy, access):

| Input ID | Kind (owner request/decision, observation/report, hypothesis, assumption, proposal, etc.) | Artifact / locator / date | What it supports; limitations or conflicts |
| --- | --- | --- | --- |

Reuse upstream IDs, with artifact prefix if needed. Store only authorized, minimally necessary references. Keep evidence, hypotheses and requirements distinct.

## Goals and outcome measures

| Goal ID / intended outcome / input IDs | Metric definition / population / window / method | Baseline (observed or unknown) | Target (owner-set / proposed / TBD) and rationale |
| --- | --- | --- | --- |

No invented baselines or unapproved targets. Keep product outcome measures separate from verification of product features.

## Scope and journeys

- In scope (owner-confirmed vs proposed):
- Out of scope / non-goals:
- Deferred or blocked scope and rationale:
- Main journeys: actor, entry conditions, steps, observable result, exceptions/recovery.
- Existing behavior to preserve, if relevant:

## Requirements and verification

| Requirement ID | Behavior and conditions (one requirement) | Goal ID / input IDs / rationale | Status: owner-confirmed / proposed / blocked / deferred | Acceptance test IDs |
| --- | --- | --- | --- | --- |

Use FR-xx for functional requirements and NFR-xx for quality/constraint requirements. Cover relevant access/data handling, accessible interaction, failure recovery, optional offline/sync, measurable performance and other risk-based qualities. Split owner-confirmed and proposed sub-behaviors when material. Ground any proposed numerical acceptance limit in a justified scenario and measurement conditions; if a material threshold or rule remains unresolved, block the requirement or defer it outside the ready scope and list the decision needed.

| Test ID | Requirement ID(s) | Setup / method / environment | Action or scenario | Observable pass condition | Evidence / run status |
| --- | --- | --- | --- | --- | --- |

Mark planned tests not run; include positive and applicable negative/failure/recovery scenarios. The same table can be combined with the requirements for a short PRD.

## Dependencies, assumptions, risks and decisions

| Issue ID / question or conflict (input IDs) | Affected requirement IDs / impact | Resolution owner / next action / timing or condition | Blocking? / status |
| --- | --- | --- | --- |

Record decisions and their provenance separately from proposed resolutions. Note permission, consent, specialist review, external approval or feasibility work where needed. If a risky feature is blocked, identify any safe synthetic-only partial scope, including role/access and denial/no-disclosure tests until real data use is authorized.

## Review and handoff

- Scope recommended for owner review (included requirement IDs and rationale), or why hold:
- Blocked/deferred IDs excluded from ready scope, dependent behaviors and decisions/owners needed (otherwise keep DRAFT):
- Nonblocking uncertainties, deferred requirements and constraints:
- Next decision / verification activity:
- Approval record (version / scope / decision / owner source/date, or pending):

## Change history

| Version / date | Affected IDs | Change / reason / source | Status and acceptance-test impact |
| --- | --- | --- | --- |

Retain unchanged IDs, update affected tests, and retire IDs for removed/replaced requirements. Never infer approval for an amended version.

Use only the detail needed for the product's size and risk. Merge sections into a compact artifact for a simple feature, but retain traceability, testable scope, explicit decision status and significant unknowns.
