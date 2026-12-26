---
name: flutter-memory-audit
description: Audit and prevent Flutter and Dart resource lifecycle defects, unintended retention, memory leaks and memory bloat. Use for Flutter code review, implementing or refactoring lifecycle-sensitive features, suspected navigation-related growth, async tasks, state management, streams, native plugins, and memory profiling with DevTools.
---

# Flutter Memory Audit

Treat memory safety as an ownership and evidence problem. Identify the concrete failure mechanism before recommending a fix. Do not promise leak-free code.

## Choose a mode

- **Review**: inspect and report. Do not modify project files unless the user asks.
- **Implement/fix**: make targeted changes within the requested scope and preserve intended behavior.
- **Investigate**: reproduce and measure suspected retention. If the runtime is unavailable, report static evidence and a reproducible measurement plan only.

Read [audit-checklist.md](references/audit-checklist.md) for 24 scoped checks. Read [verification.md](references/verification.md) when proposing or validating a fix, investigating runtime growth, or discussing profiling tools.

## Audit workflow

1. Read repository instructions, affected package manifests and lockfiles, relevant tests, route/DI configuration, and user-reported symptoms. Identify platform, state-management approach, SDK/plugin versions, and project conventions. Do not assume Flutter/Dart is installed.
2. Inventory resource creation, registration, storage, consumers, dependency replacement, and release. Search for controllers, timers, listeners, streams, notifiers, observers, providers, overlays, workers, plugin delegates, caches and network operations. Search findings are leads, not proof.
3. Determine the actual owner and end-of-lifetime event: widget, route, feature, session, application, platform, or external owner. A borrowed or shared object is not disposed by its consumer. Trace callback identity and reference retention. A route covered by another route, app pause, logout and process death are different lifecycle events.
4. Determine whether creation/re-registration can happen repeatedly (including rebuild or dependency change), whether teardown is reachable, and whether callbacks or async results can arrive after replacement/disposal. Read actual API contracts for the installed package version rather than guessing.
5. Classify the issue and confidence using the evidence rules below; do not report intentional retention as a defect without evidence of broken requirements.
6. If asked to edit, make the smallest ownership-aware patch, update relevant lifecycle and regression tests, run available project checks, and report any verification gaps.

## Evidence and safety rules

| Classification | Minimum evidence |
|---|---|
| Confirmed runtime leak | Reproducible retained objects/resources past their required lifetime, supported by measurements and retention or ownership evidence. |
| Static lifecycle defect | Concrete source-level lifetime/ownership mismatch or callback failure path. A runtime heap leak is not necessarily established. |
| Suspected retention | Plausible mechanism but incomplete ownership or runtime evidence. State what would resolve uncertainty. |
| Memory bloat | Measured or demonstrably unbounded/excessive memory use distinct from a leak; establish the intended retention policy. |
| Intentional retention | Resource intentionally stays alive for its assigned lifetime. Do not flag unless the implementation violates that policy. |

Do not label a resource leak based only on a name, a missing local dispose call, or one memory spike. Use file:line citations from inspected code. Distinguish confidence from impact; do not fabricate traces, timings or test outcomes.

## Fix guardrails

- Release resources created/owned by the current scope exactly once. Externally supplied objects belong to their declared owner unless ownership is explicitly transferred.
- Pair registration and unregistration, including replacement of a dependency in didUpdateWidget or didChangeDependencies where relevant. For State-owned resources, perform synchronous cleanup before super.dispose(). Do not make State.dispose asynchronous.
- Avoid repeating resource creation/registration inside build. Preserve rebuild semantics; use lifecycle hooks or state-management effects suitable for dependency timing.
- Guard UI work after await using mounted/context.mounted when supported, and prevent stale results by canceling or invalidating them. A mounted check alone does not cancel a timer, request, or subscription.
- Use the real API for the project version. BlocProvider(create: ...) owns and closes the created bloc; BlocProvider.value exposes an existing bloc and does not close it. Establish the actual owner before changing it. Check other libraries rather than copying this rule blindly.
- Cancel only owned operations. Do not close shared database/client/stream resources or disable intentional background synchronization. Canceling a client-side write is not a server rollback; preserve payment reconciliation and write idempotency.
- Do not add generic WebView disposal calls or generic SDK teardown methods; verify plugin/platform APIs. Preserve navigation, authentication, offline data, accessibility, and release behavior.
- Prefer existing tooling and dependencies; do not add dependencies, change public APIs, or rearchitect modules unless justified and approved when out of scope.
- Do not introduce global cache purges, forced GC in app code, blanket lint suppressions, secret/payload logging, or raw memory dump uploads as fixes.
- If cleanup needs awaited completion or serialized replacement, coordinate it in an appropriate asynchronous owner-level workflow. Do not await inside synchronous widget disposal. Handle asynchronous cleanup errors according to project policy; unawaited marks intent, not error handling.

## Validation and reporting

Use [verification.md](references/verification.md). Run relevant existing analysis/tests when available. Use DevTools and native/browser tools as applicable; compare equivalent runs and retaining paths. Unit/widget tests validate behavior, not universal heap stability.

For each finding report:

- Rule ID (FLM-01 to FLM-24), severity, confidence and classification.
- Actual file:line evidence and ownership/lifetime path.
- Impact, recommended minimal fix and verification steps.
- Evidence missing, if any.

Order verified high-impact findings first. Reserve "critical" for demonstrated severe impact, not missing cleanup alone. Include commands actually run, their results, and commands that could not run. If no evidence is found in the inspected scope, say so without claiming the app is leak-free.

For edits, summarize changes, tests and remaining runtime validation. Stop before unrelated refactors. Never claim this skill substitutes for compiler analysis, testing, profiling or human review.
