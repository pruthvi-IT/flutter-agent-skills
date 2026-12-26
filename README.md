# Flutter Agent Skills

Reusable engineering skills for **Flutter developers** and **AI coding agents**—written so both beginners and experienced engineers can understand *why* a pattern is safe or unsafe, not just *what* to change.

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

---

## How to Use It (Step-by-Step)

### Option A: Agents with Native Skill Support
*(Antigravity, Claude Code, Cursor, Codex, etc.)*

1. Copy the **entire** [`skills/flutter-memory-audit`](skills/flutter-memory-audit) folder (including `SKILL.md` and the `references/` subfolder) into your agent's skills directory.
   - *Example (Windows / Antigravity):* `C:\Users\<your-user>\.gemini\config\skills\flutter-memory-audit\`
   - Paths vary by tool—check your AI client's documentation for its skills folder.
2. Mention `flutter-memory-audit` in your prompt (examples below).

### Option B: Any AI Chat (No Skill Support Needed)
1. Attach or paste these three files into your chat context:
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
| [`evals/flutter-memory-audit-advanced/`](evals/flutter-memory-audit-advanced/) | Multi-file evaluation suite testing dependency replacement, `OverlayEntry` lifetimes, Riverpod/Bloc borrowing, and async races. |
| [`scripts/`](scripts/) & [`tests/`](tests/) | Automated skill format validator and unit tests. |
| [`assets/banners/`](assets/banners/) | Optional graphics for sharing/documentation. |

---

## Validation & Evaluations

Run the repository structure checks and Python unit tests locally:

```sh
python -m pip install -r requirements-dev.txt
python scripts/validate_skills.py
python -m unittest discover -s tests -v
```

See:
- [Basic evaluation instructions](evals/flutter-memory-audit/README.md) and [initial comparison results](evals/flutter-memory-audit/results/2026-12-26.md)
- [Advanced multi-file evaluation suite](evals/flutter-memory-audit-advanced/README.md)

---

## Contributing

Learn something, reproduce it, document the decision process, add both positive (buggy) and negative (safe) cases, and test it. See [CONTRIBUTING.md](CONTRIBUTING.md).

Planned areas: performance, architecture, networking, offline-first data, security, accessibility, testing, and mobile AI. No future skill is advertised as available until it has been added.

Inspiration for the initial skill: [Anil Kumar's Android memory leak post](https://www.linkedin.com/feed/update/urn:li:activity:7536361133062926336/). The Flutter-specific audit workflow and validation cases are written for this project.

Maintained by Pruthvi Pidugu. Independent community project, not affiliated with Flutter or any coding-agent vendor.

## License

MIT. See [LICENSE](LICENSE).
