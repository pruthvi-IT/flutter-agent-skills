# Flutter Agent Skills

Reusable product development and engineering skills for **Flutter developers, indie developers and AI coding agents**. Start with a product problem, choose evidence-based next steps and apply Flutter engineering skills as needed. Each skill explains practical decisions and verification so beginners and experienced engineers can use it.

> **What is an Agent Skill?**
> An Agent Skill is a structured folder of instructions (`SKILL.md` + `references/`) following the [Agent Skills specification](https://agentskills.io/specification). Instead of repeating long prompts every time you ask an AI to review or write Flutter code, you give the agent a skill once so it follows consistent, senior-level engineering rules.
>
> *Skills guide an agent's judgment; they do not replace `flutter analyze`, tests, DevTools profiling, or human review.*

---

## Why This Exists (A Quick Example for Beginners)

When you ask an AI coding agent to "fix memory leaks in my Flutter widget," it often guesses and adds `.dispose()` everywhere. That causes real bugs:

- **Wrong fix:** Disposing a `TextEditingController` or `Bloc` that was *passed in* from a parent widget (`SearchField(controller: controller)`). The parent still owns it—disposing it in the child crashes the parent!
- **Incomplete fix:** Adding `if (mounted)` before `setState` and calling it a day. `mounted` prevents a crash, **but it does not stop a `Timer.periodic` or network request from keeping your widget alive in memory.**

**`flutter-memory-audit`** teaches the agent to ask **"Who owns this resource, and when does its lifetime end?"** before suggesting a single line of code.

---

## Available Skills

| Skill | What it covers | Status |
| --- | --- | --- |
| [`flutter-memory-audit`](skills/flutter-memory-audit/SKILL.md) | 24 lifecycle & memory checks (`FLM-01`–`FLM-24`), ownership rules, evidence classification, and DevTools verification | Initial version (`v1`); static evals passed; Flutter runtime verification pending |
| [`product-discovery`](skills/product-discovery/SKILL.md) | User problems, workflows, evidence and problem hypotheses | Amended revision independently manually reviewed and approved; formal evals pending |
| [`market-research`](skills/market-research/SKILL.md) | Evidence-led demand, segments, channels, feasibility and market signals | Amended revision independently manually reviewed and approved; formal evals pending |
| [`competitor-analysis`](skills/competitor-analysis/SKILL.md) | Side-by-side alternatives, review evidence, unknowns and switching friction | Amended revision independently manually reviewed and approved; formal evals pending |
| [`idea-validation`](skills/idea-validation/SKILL.md) | Bounded experiments, measurable hypotheses and proceed/pivot/stop decisions | Amended revision independently manually reviewed and approved; formal evals pending |
| [`prd-generation`](skills/prd-generation/SKILL.md) | Lean or full product requirements, scope, traceability, acceptance tests and owner review | Independently manually reviewed and approved; formal behavioral evaluation and native activation checks pending ([review record](evals/results/prd-generation-independent-review-2026-12-31.md)) |
| [`mvp-scoping`](skills/mvp-scoping/SKILL.md) | Complete release slices, explicit boundaries, essential dependencies, feasibility and learning measures | Independently manually reviewed and approved on the exact reviewed revision; formal behavioral evaluation and native activation checks pending ([review record](evals/results/mvp-scoping-independent-review-2027-01-01.md)) |
| [`feature-prioritization`](skills/feature-prioritization/SKILL.md) | Goal-based prioritization, dependency and safety gates, qualitative impact/effort and optional RICE/MoSCoW comparisons | Independently manually reviewed and approved on the exact reviewed revision; formal behavioral evaluation and native activation checks pending ([review record](evals/results/feature-prioritization-independent-review-2027-01-01.md)) |
| [`development-roadmap`](skills/development-roadmap/SKILL.md) | Dependency-aware milestone plans, capacity and deadline feasibility, conditional forecasts, verification gates and revisions | Independently manually reviewed and approved on the exact reviewed revision; formal behavioral evaluation and native activation checks pending ([review record](evals/results/development-roadmap-independent-review-2027-01-01.md)) |
| [`ux-planning`](skills/ux-planning/SKILL.md) | Role-aware journeys, navigation, interaction states, accessibility, validation and design handoff | Independently manually reviewed and approved on the exact reviewed revision; formal behavioral evaluation and native activation checks pending ([review record](evals/results/ux-planning-independent-review-2027-01-01.md)) |
| [`ui-design`](skills/ui-design/SKILL.md) | Visual hierarchy, reusable components, adaptive layouts, accessible interaction states and UI-to-development handoff | Independently manually reviewed and approved on the exact reviewed revision; formal behavioral evaluation and native activation checks pending ([review record](evals/results/ui-design-independent-review-2027-01-01.md)) |
| [`design-system`](skills/design-system/SKILL.md) | Reusable typed tokens, scoped theme resolution, component contracts, accessibility, governance and migration | Independently manually reviewed and approved on the exact reviewed revision; formal behavioral evaluation and native activation checks pending ([review record](evals/results/design-system-independent-review-2027-01-01.md)) |

### Idea discovery workflow

Use the [product discovery workflow](workflows/product-discovery.md) to combine the four new skills before product planning. Start with any one skill when the task is narrower. The skills are technology-independent and can guide Flutter or other app projects.

Try the [worked example](docs/DISCOVERY_EXAMPLE.md) (synthetic data). Run behavioral cases using the [evaluation guide](evals/DISCOVERY_EVALUATION.md). The workflow is a Markdown guide, not an automated orchestrator; model behavior and supported tools vary by client.


---

## How to Use It (Step-by-Step)

### Option A: Agents with Native Skill Support
*(Antigravity, Claude Code, Cursor, Codex, etc.)*

1. Copy the **entire** selected skill folder (for example, [`skills/flutter-memory-audit`](skills/flutter-memory-audit)), including its `SKILL.md` and referenced resources, into your agent's supported skills directory.
   - *Example (Windows / Antigravity):* `C:\Users\<your-user>\.gemini\config\skills\flutter-memory-audit\`
   - Paths vary by tool—check your AI client's documentation for its skills folder.
2. Mention the skill name in your prompt. For product discovery, for example: “Use product-discovery to turn my app idea into a problem brief. Separate evidence from assumptions and propose the next learning step.” For prioritization, try: “Use feature-prioritization to compare my defined backlog for this release goal, protect essential work and show what can fit given the estimates I supplied.” For memory audits, see the examples below.

### Option B: Any AI Chat (No Skill Support Needed)
1. For any skill, attach or paste its `SKILL.md` and the relevant references and template. For a memory audit:
   - [`skills/flutter-memory-audit/SKILL.md`](skills/flutter-memory-audit/SKILL.md)
   - [`skills/flutter-memory-audit/references/audit-checklist.md`](skills/flutter-memory-audit/references/audit-checklist.md)
   - [`skills/flutter-memory-audit/references/verification.md`](skills/flutter-memory-audit/references/verification.md)
2. Paste your Flutter code and use one of the prompts below.

---

## Example Prompts (3 Modes)

### 1. Review Mode *(Find bugs without editing files)*
> Use `flutter-memory-audit` to review the changed Flutter feature. Trace resource ownership and dependency replacement. Report `file:line` evidence, severity, confidence, and classification. Do not edit files. Distinguish static lifecycle defects from confirmed runtime leaks.

### 2. Implement / Fix Mode *(Write or fix code safely)*
> Use `flutter-memory-audit` while implementing this feature. Use the existing project architecture. Establish resource ownership, handle late callbacks, add regression coverage, and report checks you could and could not run.

### 3. Investigate Mode *(Debug suspected memory growth)*
> Use `flutter-memory-audit` in investigate mode to trace why memory grows when navigating to and from `<ScreenName>`. Identify the retaining path or provide a DevTools measurement plan.

---

## Learn the Concepts (Beginner Guide)

New to Flutter memory management? Read the **[Beginner's Guide to Flutter Memory Audits](docs/BEGINNER_GUIDE.md)**—it explains:
- **Owned vs. Borrowed resources** in plain English with side-by-side Dart examples
- **The 5 finding classifications** (why a "static lifecycle defect" is different from a "confirmed runtime leak")
- **Common beginner traps** (`mounted` vs. cancellation, `didUpdateWidget` swaps, `build()` side effects, and `BlocProvider` vs. `BlocProvider.value`)

---

## Repository Structure

| Folder | Purpose |
| --- | --- |
| [`skills/`](skills/) | Self-contained, reusable skills (`SKILL.md` + `references/`). |
| [`docs/`](docs/) | Plain-English guides for beginners learning how the skills work. |
| [`evals/flutter-memory-audit/`](evals/flutter-memory-audit/) | Single-file evaluation fixture (3 faulty + 5 safe cases) and baseline comparison results. |
| [`workflows/`](workflows/) | Guides that coordinate individual skills and their artifacts. |
| [`evals/`](evals/) | Discovery behavioral cases, rubrics and initial independent review record; formal evaluation results pending. |
| [`scripts/`](scripts/) & [`tests/`](tests/) | Automated skill format validator and unit tests. |

---

## Validation & Evaluations

Run the repository structure checks and Python unit tests locally:

```sh
python -m pip install -r requirements-dev.txt
python scripts/validate_skills.py
python -m unittest discover -s tests -v
```

See [memory-audit evaluation instructions](evals/flutter-memory-audit/README.md) and the [initial memory-audit comparison results](evals/flutter-memory-audit/results/2026-12-26.md). For discovery, see [behavioral evaluation instructions](evals/DISCOVERY_EVALUATION.md) and the [initial independent review record](evals/results/phase-1-independent-review-2026-12-31.md). Four standalone original reviews were followed by an independent re-review of the amended skills and a rubric-blind integrated workflow reasoning walkthrough. Approval is manual, not a formal behavioral evaluation. Matched no-skill runs, native activation checks and formal end-to-end evaluation remain pending. See the [PR #1 review history](https://github.com/pruthvi-IT/flutter-agent-skills/pull/1) for the amended-version review.

---

## Contributing

Learn something, reproduce it, document the decision process, add examples of expected behavior and boundary cases, and test it. See [CONTRIBUTING.md](CONTRIBUTING.md) and the [skill development and review workflow](workflows/skill-development.md) for the author, independent review, re-review, coordinator checks and owner decision process.

Planned areas: product planning, UX, Flutter architecture, networking, offline-first data, security, accessibility, testing, release, maintenance and mobile AI. No future skill is advertised as available until it has been added.

Inspiration for the initial skill: [Anil Kumar's Android memory leak post](https://www.linkedin.com/feed/update/urn:li:activity:7536361133062926336/). The Flutter-specific audit workflow and validation cases are written for this project.

Maintained by Pruthvi Pidugu. Independent community project, not affiliated with Flutter or any coding-agent vendor.

## License

MIT. See [LICENSE](LICENSE).
