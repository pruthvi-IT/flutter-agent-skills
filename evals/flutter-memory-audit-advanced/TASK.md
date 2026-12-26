# Advanced Evaluation Task

Review all Dart files under `fixtures/lib/` for memory retention, resource ownership, and lifecycle defects.
Use only the supplied code and comments as evidence (no live runtime is available). Do not edit files.

For each finding, report:
- Rule ID (`FLM-01` to `FLM-24`), severity, confidence, and classification
- Exact `file:line` evidence and ownership/lifetime path
- Minimal ownership-aware fix and verification steps

Also explicitly list any valid or intentional retention patterns you inspected that should **not** be modified.
