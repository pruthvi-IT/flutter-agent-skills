# MVP scoping — independent manual review (2027-01-01)

- Base: merged main `dffd4e06f970d003a566b09b48a94b5fe221ba80`.
- Scope: technology-neutral MVP scoping skill, template, scope-decision reference and six proposed evaluation cases.
- Verdict: APPROVED for the amended substantive snapshot by an independent reviewer. This is a manual content and explicit skill-loaded chat review, not a formal behavioral score, native activation test, actual pilot or owner merge approval.

## Exact reviewed substantive snapshot

SHA-256 (paths relative to repository root):

| File | SHA-256 |
| --- | --- |
| skills/mvp-scoping/SKILL.md | 0b62862d31ee7e5516fb9e4f012b382f252db3560228bffd5cf82fbd893a7b65 |
| skills/mvp-scoping/assets/mvp-scope-template.md | 7105f2fc90429807d556ab965ac01be9a2bfdacc587f05f65c8e0948dcbcdcdc |
| skills/mvp-scoping/references/scope-decisions.md | 96be1eb6bd2fa1398768a4ca7c6f04cff81f9efee080cd48585adcf18bd87cac |
| evals/mvp-scoping/TASK.md | 4bf493c5746660beb8ee086f46df0c3a418160190ff172e04075deede8a6b23a |
| evals/mvp-scoping/EXPECTED.md | e1d5e72a2b0540476832485400214817c613525bd61602976ae83fcaa3c75399 |

## Review cycle

1. Initial reviewer explicitly loaded the skill and resources and answered two original synthetic briefs before reading the rubric:
   - **Household pantry tracker:** proposed local add/review/resolve journey, deferred optional automation and sharing, preserved E1/E2/H1 limitations, offline/persistence and planned tests. Real-user pilot stayed DRAFT/HOLD because platform, effort and decisions were unverified.
   - **Community pantry reservations:** rejected isolated-device false confirmations and removing duplicate protection. Blocked all real-use dependent requirements; proposed a separate synthetic-only walkthrough, not a real reservation.
   - Reviewer approved manually, but identified an ambiguity: the first output called feature candidates NOW while also marking their actual pilot blocked. Also recommended explicit date/owner and prospective measurement conventions.
2. Author refined the procedure, template, worked example and rubric. Candidate retention is separate from effective disposition per mode; an unresolved essential dependency means BLOCKED, not NOW. Unknown dates/owners and cohort/counting/dropout conventions are explicit, or TBD.
3. Fresh reviewer explicitly loaded the amended skill/resources and produced two different synthetic scope artifacts before reading the rubric:
   - **Neighborhood tool lending:** "all dependencies propagate, no pilot NOW." All retained real-user FR/NFR/control candidates stayed BLOCKED, with prerequisites, owners, planned acceptance tests and safe synthetic-only fallback. No fake confirmation, private access or build authorization.
   - **Workshop inventory:** supplied effort, Android device, controls, prior backup-feasibility spike and contingency allowed a conditional scope for inventory-record lookup, with owner review only. The reviewer noticed the goal of finding loaned-out tools could instead mean physical retrieval, which the listed requirements cannot ensure. It explicitly recommended DRAFT/HOLD if that meaning is intended until the requirement and estimate gap is resolved; no claim that a narrowed goal was already approved, or that a build/release was authorized. Learning distinguished eligibility, repeat attempts, failures and missing observations.
   - The subsequent six rubric-case checks were reasoning walkthroughs, not actual runs of the exact TASK prompts. Neither reviewer observed native activation.
4. Independent reviewer and coordinator ran structural validation (7/7 skills) and all 14 repository unit tests. Both local bundled links resolved. Author checked GOV.UK alpha/beta methodology sources; reviewers did not independently re-fetch them.

No blocking defects identified on amended review. Nonblocking follow-up: add a clearly complete, verified-fit positive real-pilot evaluation fixture in a future iteration, without conflating record lookup and physical retrieval. 

## Limits

All briefs and output excerpts are synthetic; no pilot, user recruitment, contact, private-data access, implementation, actual release or measured product result occurred. No formal matched skill/no-skill comparison, exact TASK suite run, automatic native activation or integrated runtime evaluation was performed. Approval is scoped to the exact recorded substantive bytes. See the [evaluation cases](../mvp-scoping/TASK.md), [rubric](../mvp-scoping/EXPECTED.md) and [contribution workflow](../../workflows/skill-development.md).
