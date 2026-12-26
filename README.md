# Flutter Agent Skills

Reusable engineering skills for Flutter developers and AI coding agents.

The goal is to turn real Flutter engineering knowledge into repeatable review, implementation and verification workflows. Skills augment an agent's judgment; they are not standalone analyzers or guarantees of correct code.

## Skills

| Skill | Focus | Status |
| --- | --- | --- |
| [flutter-memory-audit](skills/flutter-memory-audit/SKILL.md) | Ownership, lifecycle, memory retention and profiling (24 checks) | Initial version; structure and static agent evaluation passed; Flutter runtime verification pending |

## Usage

Use an agent that supports the [Agent Skills format](https://agentskills.io/specification). Copy the complete skill directory (including references) into the skill location supported by your agent or import it using that agent's documented workflow. Paths and discovery behavior vary by client and version.

For agents without native skill support, provide SKILL.md and the relevant reference files as task context. Do not assume a plain Markdown copy is installed automatically.

Example review prompt:

> Use flutter-memory-audit to review the changed Flutter feature. Trace resource ownership and dependency replacement. Report file:line evidence, severity, confidence, and classification. Do not edit files. Distinguish static lifecycle defects from confirmed runtime leaks.

Example implementation prompt:

> Use flutter-memory-audit while implementing this feature. Use the existing project architecture. Establish resource ownership, handle late callbacks, add regression coverage, and report checks you could and could not run.

## Repository

- `skills/`: independently usable, self-contained skills.
- `evals/`: synthetic fixtures, agent tasks and expected results for repeatable quality checks.
- `scripts/` and `tests/`: repository format validation and tests.
- `assets/banners/`: optional public learning-series graphics.

## Validation

```sh
python -m pip install -r requirements-dev.txt
python scripts/validate_skills.py
python -m unittest discover -s tests -v
```

See [evaluation instructions](evals/flutter-memory-audit/README.md) and the [first comparison](evals/flutter-memory-audit/results/2026-12-26.md). The initial static reviews tied: both identified all three known defects without false positives among the five control cases. These checks do not prove that an agent always follows instructions or that a real app is leak-free.

## Contributing

Learn something, reproduce it, document the decision process, add positive and negative cases, and test it. See [CONTRIBUTING.md](CONTRIBUTING.md).

Planned areas: performance, architecture, networking, offline-first data, security, accessibility, testing, and mobile AI. No future skill is advertised as available until it has been added.

Inspiration for the initial skill: [Anil Kumar's Android memory leak post](https://www.linkedin.com/feed/update/urn:li:activity:7536361133062926336/). The Flutter-specific audit workflow and validation cases are written for this project.

Maintained by Pruthvi Pidugu. Independent community project, not affiliated with Flutter or any coding-agent vendor.

## License

MIT. See [LICENSE](LICENSE).
