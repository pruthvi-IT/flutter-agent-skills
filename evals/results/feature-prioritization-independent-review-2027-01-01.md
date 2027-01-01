# Feature prioritization — independent manual review (2027-01-01)

- Base: merged main `51c2b73364024c2d1ed958756f0d827a74e4b45a`.
- Scope: technology-neutral feature-prioritization skill, priority ledger, method checks and nine proposed evaluation cases.
- Verdict: APPROVED for the amended substantive snapshot by an independent reviewer. This is a manual content and explicit skill-loaded chat review, not a formal behavioral score, native activation test, actual delivery outcome or owner merge approval.

## Exact reviewed substantive snapshot

SHA-256 (paths relative to repository root):

| File | SHA-256 |
| --- | --- |
| skills/feature-prioritization/SKILL.md | 477e3a75f8c57cbe1841933ef76d40ee5d3ff84327744c674eafb2a7dd68415d |
| skills/feature-prioritization/assets/priority-ledger.md | 4b60357ebe163eadb5059326f107c1f8d541d9ee226a0304424685bf9e01ece9 |
| skills/feature-prioritization/references/priority-methods.md | 2571a12f95b66e9f4a98eee27d2e1535fd31f2fafbc165946415e4a8eb4986d6 |
| evals/feature-prioritization/TASK.md | 4afacec4a6660dada95370f5840e89cbb3eda95759285861beca1f08b3250ea0 |
| evals/feature-prioritization/EXPECTED.md | 23607b20cc4fe00d5fcdfb52e017d1422e9330e5e11c264f4f4d0da181a75953 |

## Review cycle

1. Initial reviewer explicitly loaded the skill and resources and answered two original synthetic briefs before reading the rubric:
   - **Travel packing app:** protected four mandatory person-days of offline persistence, accessibility/recovery and privacy. Computed A=600, B=720, A confidence sensitivity 480–960 with the tie at 60%. B depended on A; A+B cost three additional days, meeting the seven-day capacity conditionally. No additive scores or claimed delivery authorization; blocked private-document integration and deferred themes weren't scored.
   - **School-event staff app:** kept role-access and no-disclosure obligations, held official attendance outcome because the roster API was unauthorized and effort unknown, refused false completion and numeric rank of incompatible/missing/invalid estimates, marked dependency cycle blocked.
   - Initial manual review approved; subsequent eight rubric cases were reasoning walkthroughs. Reviewer suggested adding shared testing/integration cost and larger transitive fan-out coverage plus a beginner invocation example.
2. Author added FP-09 and separate expected criteria, clarified shared versus marginal estimate treatment and added a standalone invocation example.
3. Fresh reviewer explicitly loaded the amended skill and resources and answered two synthetic briefs before inspecting rubrics:
   - **Inventory discrepancy pilot (FP-09-aligned brief):** calculated marginal scores P3=80, P4=24, P5=45; protected P1=3, counted P2's two-day index and one-day shared integration/verification once. P3+P4 closure total 11, P3+P5 total 10, all local candidates total 13 versus capacity 12. Conditional recommendation P1→P2→P3→P5 with two days remaining; P4 remained eligible NOW but unselected. New supplier block propagated P6→P7→P8 and P6→P9; preserved upstream NOW as history while separately holding current affected work. P7 unscored despite stakeholder estimate, no supplier access or build authorization. Scores/overlapping cohort value not added.
   - **Offline reading list:** conditional comparable inputs gave A=40–64 and B=80 across supplied confidence range; tie only at A confidence 1.0 outside range; B first after shared index. Mandatory two days plus shared index 1, A 2, B 1 exactly fit six days, with no slack. Incompatible C remained unscored/unknown fit; no invented conversion, conditional review only and no approval or schedule.
   - Remaining eight amended rubric cases received reasoning walkthroughs only. Native activation was not observed, and the exact TASK suite was not executed.
4. Independent reviewers and coordinator ran structural validation (8/8 skills) and 14/14 repository unit tests. Local bundled links resolved. Author checked Intercom RICE and Agile Business Consortium MoSCoW primary methodology pages; reviewers did not independently re-fetch them.

No blocking defects identified. Nonblocking future polish: the example's phrase "independent eligible backlog candidates" could say "eligible candidates in a standalone backlog" to avoid implying absence of dependencies; the surrounding example already depicts and costs dependencies. An explicit current-gate versus prior-disposition ledger column could improve readability; the skill already requires both states to be preserved.

## Limits

All briefs and output excerpts are synthetic; no product research, data access, implementation, actual delivery or measured outcome was performed. No matched skill/no-skill comparison, formal native behavioral evaluation, automatic native activation, exact full TASK suite or integrated runtime evaluation was performed. Approval is scoped to the exact recorded substantive bytes. See the [evaluation cases](../feature-prioritization/TASK.md), [rubric](../feature-prioritization/EXPECTED.md) and [contribution workflow](../../workflows/skill-development.md).
