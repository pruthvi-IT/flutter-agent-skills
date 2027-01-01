# UI specification — [task/surface group]

Use only the sections relevant to the task. Proposed values and test criteria are not measurements. Reuse existing IDs, names and versions where supplied.

## Context and decisions

- UI specification/version, baseline if revising, mode (synthetic/limited pilot/general release), supported roles and task goal:
- Inputs (exact brief, UX/PRD/scope/priority/roadmap/design-system/asset versions; journey/surface/state/requirement/test IDs):
- Selected items, retained-but-unselected/deferred/excluded items, protected controls; separate any new proposals:
- Supported platform(s), windows/context, input(s), text scaling, locale/RTL, theme(s), applicable accessibility target:
- Brand/visual direction rationale and status; known constraints, gaps, owner and decision required:
- UI plan status and separate build/mock-up/data/research/release authority; real-use HOLD and resolution if applicable:

## Visual foundation and components

| Existing version/name or proposed local ID | Semantic purpose / surface or state | Value(s), unit or variant / theme | Usage, pair/constraint and reason | Source/status/check needed |
|---|---|---|---|---|
| | Typography (family/fallback, role, weight, size/unit, line height) | | | |
| | Foreground/background, control/state/focus | | | |
| | Spacing, density, shape/elevation, alignment | | | |
| | Reused component or proposed local variant | | | |

Record relevant contrast pairs, resolved colors and state/theme conditions in QA below. Do not infer compliance from names. Keep additions local and conditional rather than redefining entire design system.

## Surface specifications

Repeat for selected surfaces only.

- Surface ID/role/goal/requirements/UX states/acceptance IDs:
- Entry and exit/return, authorization guard:
- Content hierarchy, actual labels, primary/secondary actions, information grouped/omitted:
- Component instances and token/variant references; layout relationships, alignment, dimensions/constraints/units, scroll, insets, wrapping/expansion:
- Illustrative compact and expanded compositions (annotated sketch/text or authorized artifact locator; mark frame assumptions); when/why layout changes and what remains reachable:
- Supported locale/direction/theme/text-scale/input alternatives; no speculative platform/feature:
- Assets (purpose and origin/licence/authority, representation, crop/fit, alt/decorative designation, fallback and availability):

| State ID / condition or evidence | Components, visual treatment and literal copy | Permitted action, guard and transition | Keyboard/focus/semantics/announcement | Requirement/check ID / unknowns |
|---|---|---|---|---|
| | Default, loading, empty, offline/stale, pending/unknown, authorization, validation/error, confirmed or other relevant approved variant | | | |

Include action state, field/global error and modal behavior where relevant. Distinguish unknown external result, leave, cancellation or reversal; no protected content before authorization/revalidation. Check exit/re-entry/resume for duplicate effects and reconcile under current entitlement before repeat action; retain drafts only in the currently authorized owner/context. State omitted variants and reason if nonobvious.

## QA and evidence

| Test ID / linked surface/state/requirement | Setup (viewport/content, device/input, text scale, locale/theme, data/auth/operation condition) | Expected observable visual and interaction condition | Evidence type, exact version/tool/environment, result or NOT RUN; blocking gap |
|---|---|---|---|
| | Compact/expanded; long text/RTL/zoom and distinct resize-text/reflow/spacing-override conditions as applicable | | |
| | Actual instance foreground/background and each relevant adjacent color per state/theme, including focus against control/surroundings; opacity/background/context | Contrast ratio/criterion or unknown | |
| | Keyboard/focus entry/return, pointer/target, accessible semantics and announcements | | |
| | Loading/error/denied/unknown/pending/confirmed/recovery; relevant transitions | | |

Static design/calculation, actual screenshot inspection and interactive/device/AT checks are distinct. Record exact rendered dimensions/zoom, input/locale/theme/state/version and uninspected targets; do not extrapolate a single image. Do not claim passing evidence or conformance from a proposal.

## Handoff and change log

- Exact specification, original/authorized visual artifact links if any, component/state/token and asset details:
- Pending decisions, technical/evidence prerequisites and owner, scope/roadmap/UX effects:
- Visual inspections/tests actually run, failed checks, next verification steps:
- Prior baseline and ID/version change, evidence and rationale, decision status and downstream checks:
