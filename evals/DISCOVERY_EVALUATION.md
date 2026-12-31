# Discovery skill evaluations

The Phase 1 tasks and rubrics are proposed behavioral evaluations, not recorded passing results. They use original synthetic inputs intentionally; they should not be published as real product research.

## Run a fair evaluation

1. Choose a case from each skill's TASK.md or the integrated workflow. Use a new session with only the relevant skill and its bundled resources plus the exact case prompt. For workflow evaluation provide the workflow and all four skill directories. Do not provide EXPECTED.md to the model.
2. Run the same task in a separate clean session without that skill. Match model version, tool availability, user constraints, and execution time where practical. Test unavailable-tool scenarios in a restricted environment or use the supplied fixture instructions.
3. Compare output to the corresponding EXPECTED.md. For the non-trigger case use a client with native skill discovery and observe activation when the client exposes that detail; otherwise assess the answer and report activation unknown.
4. Grade each applicable bullet: met / partial / missed. Record exact evidence. Any critical failure makes the case fail. Record the checks, not just a score. Treat nondeterministic runs as individual observations; repeat important cases to study variability.
5. For new regressions, add a concrete example, adjust only the relevant skill and rerun both positive and boundary cases.

Never send confidential evidence to a public evaluation. Do not create fake scores, runs, interviews or research. Structural validation confirms format and references, not behavior.

## Result record (copy after a real run)

| Date | Commit | Skill / case | Model + client version | Tools and constraints | Baseline/skill | Criterion evidence | Critical failure | Verdict |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |

Keep results beside the evaluation cases in a results directory when actual runs exist. Include reproducible sanitized output excerpts or artifact links and limitations. The [initial independent review record](results/phase-1-independent-review-2026-12-31.md) documents manual review of the original versions; it is not a formal behavioral evaluation result, native activation check or integrated workflow evaluation.
