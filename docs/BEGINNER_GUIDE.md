# Beginner's Guide to Flutter Memory Audits

If you are new to Flutter or unsure why AI agents sometimes break code when trying to "fix memory leaks," this guide explains the core ideas behind [`flutter-memory-audit`](../skills/flutter-memory-audit/SKILL.md) in plain English.

---

## 1. What Is a Memory Leak in Flutter?

Every screen (`StatefulWidget`), controller, timer, or stream subscription uses memory. Normally, when a user closes a screen, Dart's Garbage Collector (GC) frees that memory.

A **memory leak** happens when something that lives *longer* than the screen (like a global singleton, an uncanceled `Timer`, or an active `StreamSubscription`) still holds a reference to that screen's `State` or `BuildContext`. Because it is still referenced, the Garbage Collector **cannot** free it—even though the user already left the screen.

---

## 2. The Golden Rule: Owned vs. Borrowed Resources

Before you ever write `.dispose()` or `.cancel()`, ask: **"Did this class create the resource, or did it borrow it?"**

### Owned Resource (You created it -> You clean it up)
```dart
class _SearchOwnerState extends State<SearchOwner> {
  // Created here -> owned by _SearchOwnerState
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose(); // Clean up BEFORE super.dispose()
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => SearchField(controller: _controller);
}
```

### Borrowed Resource (Passed in -> Do NOT dispose it)
```dart
class SearchField extends StatelessWidget {
  const SearchField({required this.controller, super.key});

  // Passed in from SearchOwner -> borrowed, NOT owned
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) => TextField(controller: controller);
}
```
If `SearchField` disposed `controller`, `SearchOwner` would crash when it tries to use or dispose it later.

**Same rule for state management:**
- `BlocProvider(create: (_) => MyBloc())` -> `BlocProvider` **owns** `MyBloc` and closes it automatically.
- `BlocProvider.value(value: existingBloc)` -> `BlocProvider.value` **borrows** `existingBloc` and does **not** close it.

---

## 3. Common Beginner Traps (And Why They Happen)

### Trap A: Thinking `if (mounted)` fixes a leak
```dart
_timer = Timer.periodic(const Duration(seconds: 2), (_) {
  if (mounted) setState(() => count++);
});
```
`if (mounted)` stops the `setState() called after dispose()` crash, **but the `Timer` is still running every 2 seconds** and still holding a reference to your `State`! You must call `_timer.cancel()` in `dispose()`.

### Trap B: Replacing a stream/controller in `didUpdateWidget` without cleaning up the old one
If a parent passes a new `Stream` to your widget, `didUpdateWidget` runs. If you call `widget.stream.listen(...)` and overwrite `_subscription` without calling `_subscription?.cancel()` first, the **old** subscription is orphaned and keeps firing in the background forever.

### Trap C: Creating controllers or subscriptions inside `build()`
`build()` can run 60+ times per second during animations or rebuilds. Creating a `Timer`, `StreamSubscription`, or `AnimationController` inside `build()` creates a brand new resource on every rebuild. Put creation in `initState()` (or `didChangeDependencies()` if it depends on `InheritedWidget`s like `Theme.of(context)`).

### Trap D: Calling `await` inside `dispose()`
`State.dispose()` is synchronous (`void dispose()`). Never make it `async` or `await` inside it before `super.dispose()`. Call synchronous `.dispose()` or `unawaited(subscription.cancel())` (with proper error handling if the stream can emit errors on cancel).

---

## 4. The 5 Classifications Explained

Not every suspicious line is a confirmed leak. `flutter-memory-audit` classifies findings strictly by what the evidence actually proves:

| Classification | Plain-English Meaning | Example |
| --- | --- | --- |
| **Confirmed runtime leak** | Actually measured in a running app (e.g., DevTools heap snapshot shows retained `State` objects after popping a route). | DevTools shows `_ProfilePageState` count increases by +1 on every open/close. |
| **Static lifecycle defect** | Code inspection clearly shows a broken lifecycle/ownership rule, even if we haven't profiled the running app yet. | A `Timer.periodic` created in `initState` with no `.cancel()` in `dispose`. |
| **Suspected retention** | Looks risky, but we don't have the full picture (e.g., caller ownership isn't visible in the snippet). | A widget receives a `StreamController` and we can't see if the parent closes it. |
| **Memory bloat** | Memory isn't leaked permanently, just unnecessarily huge. | Decoding a 4000x4000 image for a 48x48 avatar without `cacheWidth`/`cacheHeight`. |
| **Intentional retention** | Kept alive on purpose by design. **Do not "fix" this.** | `IndexedStack` keeping tab state alive, or an app-wide `SessionSync` service. |

---

## 5. How to Practice Using This Repo

1. Read [`evals/flutter-memory-audit/fixtures/lib/audit_fixture.dart`](../evals/flutter-memory-audit/fixtures/lib/audit_fixture.dart) and try to spot the 3 bugs and 5 safe patterns yourself.
2. Check your answers against [`evals/flutter-memory-audit/EXPECTED.md`](../evals/flutter-memory-audit/EXPECTED.md).
3. Try the harder multi-file scenarios in [`evals/flutter-memory-audit-advanced/`](../evals/flutter-memory-audit-advanced/README.md).
