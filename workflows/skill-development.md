# Skill development and review workflow

Use this workflow for each new skill or substantive skill change. It is a human/agent coordination guide, not an automated multi-agent system. The repository owner retains the merge decision.

## Sequence and responsibilities

1. **Author:** define the task, intended scope/trigger, failure modes and evidence needs. Write the skill, supporting references/templates, positive and boundary evaluation prompts and a separate rubric. Check relevant authoritative references for the versions and claims actually used. Run [local checks](../CONTRIBUTING.md).
2. **Independent reviewer:** use a fresh session, separate from the author. Record the exact proposed commit (or a reproducible snapshot/diff identifier before a commit). Try a representative task with only the appropriate skill, its resources and the case prompt; do not see the answer rubric beforehand. Afterward inspect the rubric, skill, references and scope, and check negative or failure cases. Report findings with evidence, what was actually exercised and an explicit verdict. A manual simulation can find defects, but is not a formal behavioral evaluation.
3. **Author fixes:** address review findings with a focused diff; add a regression case if useful. Do not mark the new version approved based on the earlier review.
4. **Independent re-review:** review the exact amended snapshot/commit and rerun relevant positive and boundary cases as needed. Record the verdict and remaining limits; verify version identity when closing findings. Repeat steps 3–4 only as needed.
5. **Coordinator:** verify the reviewed files match the proposed branch head, run the validator and unit tests, then publish the reviewed branch and PR. Confirm the actual remote head, PR diff, and CI result for that revision; keep any missing or pending checks explicit. Report exact tested versions and evidence. If the head changes, reverify and obtain fresh review of substantive changes before approval.
6. **Owner:** review evidence, pending checks and risks, and decide whether to merge. An agent recommendation or passing check is not owner approval. Do not merge without the owner's authorization.

## Review verdicts

- **Approve:** no blocking defects remain in the exact reviewed version; document limitations and any nonblocking suggestions.
- **Changes required:** explain each concrete defect, why it matters, and how to demonstrate a fix. Blocking correctness, safety, authorization, evidence-integrity or scope defects stop promotion/publication until addressed and re-reviewed.
- **Blocked:** required context or capabilities are unavailable; identify the missing evidence or action. Do not count a blocked check as passed.

For repeated issues, default to at most two fix/re-review rounds after the initial review, then escalate unresolved findings to the owner rather than silently dropping the requirement or declaring success. The owner can prioritize nonblocking follow-ups or request more review; blocking defects must not be represented as approved.

## Evidence levels and recording

- **Structural checks:** frontmatter, references, repository unit tests and applicable CI; they do not establish skill behavior.
- **Independent manual review/simulation:** record the case, reviewer observations, verdict, version and limitations. Distinguish a reasoning walkthrough from an actual agent run, and a limited source check from verified broad research.
- **Formal behavioral evaluation:** use fresh skill and matched no-skill sessions, identical tasks and tool constraints, grade both against the rubric, and record exact model/client versions, output evidence and results. See the [discovery evaluation guide](../evals/DISCOVERY_EVALUATION.md). Report automatic native skill activation only when it was actually observed; otherwise report unknown or untested. For engineering skills, distinguish static findings and runtime measurements.
- **Integrated workflow evaluation:** test the handoffs across skills independently of standalone reviews. Do not infer end-to-end success from individual approvals.

Record evidence against the exact reviewed or tested version. Use a dated result record under `evals/` with reproducible references or sanitized excerpts where available. State which checks were not run, including runtime access or formal comparisons. Never fabricate evidence, compatibility, CI or activation results; do not upgrade initial review into a claim about a later revision. For an initial reviewed example, see the [Phase 1 review record](../evals/results/phase-1-independent-review-2026-12-31.md).
