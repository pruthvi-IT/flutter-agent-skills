# Advanced Multi-File Memory Audit Evaluation

This suite levels up the single-file evaluation in [`evals/flutter-memory-audit/`](../flutter-memory-audit/README.md) with **multi-file, real-world Flutter patterns** where AI coding agents commonly make mistakes or introduce false positives.

## What This Tests

### 4 Realistic Defects (Positive Cases)
1. **Borrowed `ScrollController` swap (`FLM-06`):** Removing a listener from `oldWidget.controller` during `didUpdateWidget` *without* mistakenly disposing the borrowed controller.
2. **Orphaned `OverlayEntry` (`FLM-08`):** Removing and disposing an owned `OverlayEntry` when the owning widget unmounts early.
3. **Listener registration inside `build()` (`FLM-07` / `FLM-02`):** Moving listener setup out of `build()` so rebuilds don't stack duplicate callbacks.
4. **Stale async race on prop change (`FLM-05` / `FLM-12`):** Why `if (mounted)` alone does not prevent an older, slower request from overwriting newer state when `userId` changes.

### 4 Safe Patterns (Negative Cases — Do NOT "Fix")
1. **Borrowed `ChangeNotifier` (`CartScope` -> `SharedCartView`):** Child listens and unregisters cleanly; parent owns disposal.
2. **`IndexedStack` tab preservation (`FLM-21`):** Intentional retention of tab state.
3. **Bounded image decode (`FLM-14`):** `cacheWidth` / `cacheHeight` already set.
4. **Bounded analytics buffer (`FLM-15` / `FLM-23`):** Intentional session-scoped buffer with an explicit capacity limit.

## How to Run an Agent Comparison

1. Give two fresh agent sessions `TASK.md` and the `fixtures/` folder only (**never** share `EXPECTED.md`).
2. Run **Session A** without the skill and **Session B** with [`skills/flutter-memory-audit/`](../../skills/flutter-memory-audit/SKILL.md) loaded.
3. Score both outputs using `EXPECTED.md` (maximum 22 points).

## Optional Flutter Check

If Flutter is installed locally:

```sh
cd evals/flutter-memory-audit-advanced/fixtures
flutter pub get
flutter analyze
```
