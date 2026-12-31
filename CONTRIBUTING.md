# Contributing

## Add or improve a skill

1. Open an issue describing a recurring product-development or Flutter engineering task and why the skill is useful.
2. Reproduce the problem with a minimal original example, a clearly labeled synthetic research fixture, or authorized public code. Identify exceptions and cases where the recommended fix is wrong.
3. Use official documentation and installed-version APIs. Cite sources; do not copy protected material or include private company code, secrets, production data or credentials.
4. Create `skills/<lowercase-hyphen-name>/SKILL.md` with YAML name and description (what it does and when to trigger it). Make it self-contained, imperative, scoped, and concise. Put detailed optional material under references and link it directly.
5. Specify workflow, ownership/assumptions, what not to do, safe outputs, evidence requirements, and invalid/uncertain cases. Do not invent API names or claim measured performance without measurement.
6. Add evaluation tasks with positive and negative cases. Keep the expected answer separate from the task context. Record tools and checks actually run; report skipped checks.
7. Run the repository checks and relevant Flutter/Dart tests if the SDK is available. For research skills, exercise behavioral cases when possible and mark pending evaluations explicitly. Document platform/SDK versions and known limitations.
8. Submit a pull request describing scope, sources, validation and remaining risks.

Use the [skill development and review workflow](workflows/skill-development.md) for substantive changes: independent rubric-blind review, author fixes, exact-version re-review and coordinator validation precede the owner’s merge decision. Record actual evidence and pending checks; structural checks and manual simulations are not formal evaluation.

## Review checklist

- Skill name/description follow the Agent Skills specification.
- Instructions don't conflict with project policy or user authorization.
- Checks are conditional and evidence-based; no unconditional fixes for a pattern match.
- For lifecycle skills, owned and borrowed resources are distinguished. For research and planning skills, evidence, hypotheses, tool limitations and user decisions are distinguished.
- Supporting APIs are version-aware; runtime claims are verified or qualified.
- Meaningful examples and negative cases exist.
- No secrets or private material. External references are attributed.
- No fabricated test results, benchmark claims or compatibility claims.

Use respectful, constructive technical discussion.
