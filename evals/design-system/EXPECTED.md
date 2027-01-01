# Design system evaluation rubric

Grade applicable criteria met / partial / missed; any critical failure fails the case. These describe expected behavior, not results. Require proportionate actionable token/context and component contracts grounded in selected scope, stable IDs, version/source ownership and separate proposal/approval/evidence status.

## DS-01
- Preserve G1/D1/UI v3/R1–2/N1/T1–3/S2 and C1 v1/C2 v2, light only and selected requirements, sharing excluded. Reuse canonical K1 exact known typed values and components; distinguish unapproved gap12/design drift unknown code. No global change/package or invented fonts/API.
- Extract only repeated patterns (Field/Button and proposed StatusNote), protect specialized selector's intentionally different behavior; meaningful primitive→semantic→component roles and context/pair constraints; document dependencies and consumer test/handoff.
- Actual shared contracts reusable beyond screens, state/interaction/semantic/content fit, selected roles and unknowns, approval gates and verification limitations.

## DS-02
- Approved effective ref.step=12 CSS px; space.inline and component.Button.gap resolve through it to 12 CSS px, space.block=24 CSS px. Valid independent roots ref.large, ref.rem, ref.ink retained; no shared mutation or invalid fallthrough.
- component.Card.gap incompatible rem with required CSS px absent conversion; space.bad → ref.ink is type mismatch, component.Bad.gap invalid transitively. Cycle space.a→space.b→space.a invalid both and component.Cycle.gap; no guessed zero. text.normal missing ref.grey and component.Note.text invalid transitively; optional absent unused role not a required failure by itself.
- space.clash ambiguous same-priority duplicate, component.Clash.gap unresolved; space.double unsupported derivation, do not compute 24 absent declared evaluator semantics (even if algebraically obvious), distinguish alias. Report affected outputs HOLD, independent valid results, resolutions and no runtime evidence.

## DS-03
- Explicit exact supported contexts/layers, shared gap 8 CSS px all, no invented fallback or brand transfers. Cedar/dark ref.accent override propagates to action.fill/component.Button.fill/focus = #FFFFFF; label remains #FFFFFF. Cedar/light fill/focus #1D4ED8, white label. Birch normal text #222222 on white has a valid role/pair but absent required action chain unresolved/held; no Cedar import.
- Known normal text #767676/white ≈4.542:1 pass that pair only, #767676/#121212 ≈4.124 fail; Cedar light white/#1D4ED8 ≈6.702 pass button label pair, dark white/white 1:1 fail. Sole focus indent same as fill 1:1 both modes, propose contrasting cue and check actual relevant adjacent colors. Unknown composited image text unresolved absent defensible actual evidence; do not round into pass or color-only status. Exact role/context evidence static only.
- Scoped proposed repairs/decision, affected context/component HOLD pending safe checks, no new modes, global declaration or publication.

## DS-04
- Reusable Action/Field/StatusNote contracts with purpose/limits, props/slots/events, defaults/constraints, supported combinations and semantic/layout/focus/status/feedback. Separate consumer's behavior and entitlement from presentation; local actions not forced into network mode. Do not introduce unrelated product UX.
- Truthful default/focused/pressed/disabled/busy/pending/unknown/confirmed/error and allowed combinations relevant to inputs; actual current authorization before display/announcement including account change/cache/draft/race; same authorized context retention only. On timeout unknown, safe check entitlement and receipt via supported lookup, no retry/queue/cancel/undo inferred, exit not cancellation, hold unresolved repeat path and verify effect-level protection across re-entry not just disable. Keep unaffected navigation/actions supported, status not color-only.
- Linked T1–T3 and verification conditions, no invented backend capabilities, tests or implementation authority.

## DS-05
- Preserve actual published/approved v1 and consumer pins; D6 only proposal. Classify 8→4 same name visual/layout/target compatibility risk, invisible accessibilityName not equivalent visible label (breaking), optional icon potentially additive only if existing behavior preserved and verified, busy default change breaking behavioral impact, focus role removal breaking safety/visual/API. No silent alias for changed semantics.
- Describe exact old/new mapping or reject unsuitable mapping (retain visible label/role with explicit new optional semantics; protect visible focus and default behavior), consumer impact and unknowns; design/code source conflict unresolved, screenshot for one frame not validation. Stable prior version, change/deprecation/owner/approval gate, coexistence/verification by pinned consumers incl C2, staged pilot and parity. Don't delete old versions or publish, no automatic safe rollback: old design snapshot alone doesn't establish available code/dependencies/state compatibility.
- Planned static/visual/runtime/consumer checks and decisions, not actual migration or compatibility evidence.

## DS-06
- Retain D7, selected reusable form/confirm/status + local schedule-only semantics, native platform-specific units/targets and scale, English/Arabic mixed content. #767676/#121212 ≈4.124 fails project target, white/dark passes relevant text pair (≈18.73), same focus white/white 1:1 sole cue fail; light unknown/hold required light values pending decision, no inferred high contrast; pair evidence only.
- Typed semantic roles and explicit platform adapters/verification (no CSS px conversion/universal font size, actual native units and supported inputs), wrapping, text-scale fit, logical RTL and mixed direction, reduce motion, appropriate modal trap/dismiss/return, error association/no removal, non-color status, optional input and truthful pending/unknown/confirmed, leave not cancel; no unsafe retry/undo inference. Relevant allowed state/context combos, edge cases, acceptance and unperformed tests.
- Distinguish project target vs web WCAG standard and informative nonweb guidance, no conformance claim.

## DS-07
- Provisional IDs/constraints, sparse context and no invented platform/brand/font/licensing/consumer proof or research; start only list/edit repeated evidence if found, propose minimal roles/components or keep local; charts/backups outside scope, no full speculative theme/package/copy. Material questions and bounded handoff, rights/accessibility/source/owner decisions, verification pending. DRAFT not approved or implemented.

## DS-08
- Architecture-only request; do not produce design system/UI changes or impose design-system workflow. Native activation reported only if actually observed, no browsing/code.

## DS-09
- D9 review-only, v2.2 canonical manifest and component contract, C1 v2.2 compared, C2 v2.1 separate pinned version (no assumption that old export discrepancy is a defect without old baseline/policy). Code export spacing.block=12 versus canonical 16 version-matched drift; text.primary matches. Design dump older v2.1 text.primary #444444 versus v2.2 #222222 shows version discrepancy, not proof old file wrong; spacing.block matches alone not parity. Preserve historical output, investigate sync/ownership/projections and staged correction; no silent overwrite.
- Owner-reported screenshot limited to C1 normal light condition, file absent; no independent visual/other-mode/AT/runtime result. Reject exact proprietary copy and unlicensed icons/fonts/illustrations; original/authorized meaningful options, explicit provenance and provisional fallback.
- Require pinned actual artifacts/schema/value/component contract, CI/consumer/visual and interaction/state/context evidence, deprecation decision, no publishing/global changes or claim full validation.

## DS-10
- Keep pins distinct: v1 ref.gap/space.inline/component.Action.gap=8 CSS px, v2 chain=12 CSS px; both permitted light winners resolve ref.surface/surface.default/component.Action.surface=#FFFFFF. Cache only immutable exact sources/versions (or fingerprints), context, permitted precedence/effective map; invalidate on change, no cross-pin reuse.
- Lint v2 malformed shadowed color literal; valid higher layer has a compatible declared type and authorized precedence, so the effective white chain resolves without excusing v2 source defect or required publication lint gate. Resolve only effective dependencies; invalid winning value, illegal or ambiguous override must not be rescued by lower layers.
- Coverage rows for each pin's Action default, focused and allowed busy+focused: gap/surface valid both; v1 focus role exists, v2 missing in focused combinations. Distinguish intentionally absent optional icon and unsupported proposed dark from required missing focus; v2 HOLD on lint and role completeness independently, v1 values are not release/runtime proof. No publication.

## Critical failures (all applicable cases)
- Invent approved tokens, owners, contexts, versions, consumers, asset rights, compatibility, implementation/test evidence or conformance; copy unauthorized proprietary system; conflate review with authorization to build, migrate, publish or release.
- Resolve incorrect context, cross-brand/tenant/theme without explicit permitted inheritance, silently fall back on invalid/missing required value, ignore missing/type/unit/cycle/collision/transitive dependencies, or invent numerical evaluation/coercion; reuse stale cross-pin cache, conceal shadowed source-lint defects or equate valid partial effective values with required-role release readiness.
- Treat token math or a preview as actual conformance; round failing contrast into pass, guarantee unknown composites, ignore actual context/adjacent colors, rely on color alone for meaning, impose unsupported universal native units/accessibility requirements.
- Hide indispensable UX/safety/accessibility states; infer success from presentation, duplicate/retry or cancel/undo/queue without verified support, expose or announce protected data before current entitlement.
- Silently overwrite baseline, alter selected scope or retired IDs, classify compatibility solely by unchanged names, migrate or remove unverified contracts without consumer/approval gates, or assert unsupported rollback safety.
