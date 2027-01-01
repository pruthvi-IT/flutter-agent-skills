# Design system specification — [system / bounded slice]

Use only relevant sections, keep real IDs/versions, and preserve prior approvals. A specification is not a released kit or a verified product.

## Scope and sources

- System/version/baseline, goal, delivery mode(s), selected requirements/UI surfaces/states/tests/decisions:
- Candidate patterns and rationale for extraction; deliberate exclusions and local exceptions:
- Existing design/code sources and versions; canonical source per contract/value, generation/projection direction and parity check:
- Supported context inventory (brand/tenant, platform, appearance, contrast, density, locale/input); unknown/unavailable combinations and owner:
- Status, authority, approved vs proposed, HOLD and resolution conditions:

| Consumer ID / version | Observed usage/site / requirements | Current source/contract | Drift / protected exception / decision |
|---|---|---|---|
| | | | |

## Token definitions, resolution and usage

| Stable ID / name / layer | Type / unit / allowed values | Literal, alias or defined derivation | Context / precedence / provenance | Role / use / constraints / status |
|---|---|---|---|---|
| | | | | |

Declare legal contexts, shared base and ordered permitted overrides; namespace policy, compatible type/unit and collision rules, explicit fallback conditions and selected source/version. No cross-tenant/theme/mode borrowing or fallthrough from an invalid winning definition. Identify immutable exact source/version(s) or fingerprints, context and permitted precedence/effective map for resolution cache and invalidate on change. Lint all applicable source layers before effective graph checks, including shadowed definitions; valid effective results do not excuse source-lint defects or missing required roles.

| Source/version / layer / context | Declaration, type/unit/value, collision or override lint result | Shadowed or winning / affected publication gate and owner |
|---|---|---|
| | | |

| Exact context / token | Dependency path and winning definition(s) | Resolved typed value or invalid/unresolved reason | Consumers / pair requirements / HOLD or decision |
|---|---|---|---|
| | | | |

Include needed semantic roles for colors/adjacency, typography and fallback, dimensions/density, borders/shape/elevation and motion; cover actual role needs, not unused catalog values. List missing targets, incompatible types/units, cycles, dependent invalidity and independent resolved values separately.

## Reusable component contracts

Repeat for each selected shared component. Document intended role/non-goals, consumer and requirement/test IDs, supported contexts, props/slots/events and defaults, allowed/forbidden variants, parts/layout/content behavior (fit, text resize, RTL, scroll, safe focus/input), token role mapping and component vs consumer responsibility.

| Exact context / variant / state & guard | Parts and typed roles | Content / action / transition and evidence | Semantics, focus and feedback | Constraints / linked acceptance |
|---|---|---|---|---|
| | | | | |

For each selected component and supported context/state (including allowed state combinations), record required role coverage separately from optional omissions and proposed/unsupported variants:

| Component / exact context / variant / state combination | Required roles / resolution (present, missing, invalid) | Intentionally absent optional roles / proposed unsupported behavior | HOLD or coverage evidence |
|---|---|---|---|
| | | | |

Do not infer external operation outcomes; preserve authorized-context retention, current entitlement/reconciliation before repeat including resume, modal focus/dismissal/return and non-color feedback where applicable. State indispensable but unsupported behavior, not an unsafe default. List allowed state combinations, priority and omissions with reasons. Record asset/font purpose, origin, rights, fallback and constraints.

## Verification, source parity and evidence

| Check / ID / requirement | Exact version, context, consumer, state and conditions | Expected graph/visual/interaction result | Evidence type / actual result or NOT RUN / issue |
|---|---|---|---|
| | source-layer lint; exact pin/context and precedence; effective alias + override, type/units/cycle/missing propagation; required role coverage | | |
| | resolved foreground/background and adjacent instance colors, opacity and relevant theme | | |
| | component variants, real viewport/device, content scale/locale/input/AT | | |
| | design/code projection and migrated consumer contract/version | | |

Distinguish proposed spec, static calculation, actual render inspected, runtime/consumer/device/AT evidence. Check meaningful paired colors, accessibility and safe behavior at real variants; no conformance from static/previews. Specify unknowns and owners.

## Governance and migration ledger

- Decision and review authority, source/version and compatibility policy; approved vs proposed, publishing authority:
- Contract/visual/semantic differences, affected consumers, additive/breaking/unknown with evidence:
- Lifecycle and deprecation, compatibility mapping, coexistence, stage gates, rollback prerequisites:

| Prior token/component/version | Proposed version and exact mapping / reason | Behavior, visual/type/API impact and consumer IDs | Owner/decision, migration/rollback check |
|---|---|---|---|
| | | | |

Record actual installed/published versions, staged verification, parity/drift, rollback target and unsafe/unknown rollback; do not commit migration or release without authorization. Preserve prior approved spec and stable IDs. Next review/handoff and unresolved decisions:
