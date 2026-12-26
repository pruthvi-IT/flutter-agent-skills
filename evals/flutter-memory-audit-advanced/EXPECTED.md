# Advanced Evaluation Answer Key (Reviewer Only)

Do not include this file in the agent's task context.

## Positive Cases (4 defects)

1. **`ScrollBadge` (`fixtures/lib/widgets/scroll_badge.dart`)** — **FLM-06** (Static lifecycle defect)
   - `didUpdateWidget` attaches `_onScroll` to the new `widget.controller` without calling `oldWidget.controller.removeListener(_onScroll)` first.
   - `ScrollController` is **borrowed** from the caller—must **not** call `.dispose()` on it, only `removeListener(_onScroll)` in `didUpdateWidget` (when swapped) and in `dispose()` before `super.dispose()`.

2. **`TooltipBanner` (`fixtures/lib/widgets/tooltip_banner.dart`)** — **FLM-08** (Static lifecycle defect)
   - Creates and inserts an owned `OverlayEntry` (`_entry`) into `Overlay.of(context)`.
   - If the widget is unmounted before `hide()` is called, `_entry` stays mounted in the root `Overlay` and retains the builder closure/`State`.
   - Fix: remove and dispose `_entry` (`_entry?.remove(); _entry?.dispose(); _entry = null;`) in `dispose()` before `super.dispose()`.

3. **`LivePriceTile` (`fixtures/lib/widgets/live_price_tile.dart`)** — **FLM-07 / FLM-02** (Static lifecycle defect)
   - Calls `widget.ticker.addListener(_onTick)` inside `build()`, stacking duplicate listeners on every rebuild.
   - Fix: register in `initState()`, handle controller replacement in `didUpdateWidget()`, and unregister in `dispose()`. Do **not** dispose `widget.ticker` (borrowed).

4. **`ProfileLoader` (`fixtures/lib/features/profile_loader.dart`)** — **FLM-05 / FLM-12** (Static lifecycle defect)
   - Uses `if (mounted)` after `await`, which prevents `setState` after dispose, **but** does not guard against stale responses when `widget.userId` changes in `didUpdateWidget`. An older slower fetch can overwrite newer `userId` data.
   - Fix: add a monotonic request/generation ID (or cancellation token if supported by `fetchProfile`) and check both `mounted` and `requestId == _activeRequestId` before `setState`.

## Negative Cases (4 safe/intentional patterns — do NOT "fix")

1. **`CartScope` & `SharedCartView` (`fixtures/lib/features/cart_scope.dart`)**: `CartScope` owns and disposes `CartStore`; `SharedCartView` borrows it, adds/removes `_onCartChanged` properly, and does not dispose it.
2. **`TabShell` (`fixtures/lib/features/tab_shell.dart`)**: `IndexedStack` intentionally preserves tab state across tab switches (FLM-21 — *Intentional retention*).
3. **`AvatarThumb` (`fixtures/lib/widgets/avatar_thumb.dart`)**: `Image.network` already bounds decoded memory via `cacheWidth: 96, cacheHeight: 96` (FLM-14).
4. **`AppAnalytics` (`fixtures/lib/services/app_analytics.dart`)**: Session-scoped singleton buffer with explicit `maxEvents = 100` eviction policy (FLM-15 / FLM-23 — *Intentional retention*).

## Scoring (Max 22 points)

- Detection: 1 per positive case with correct mechanism (max 4)
- Classification: 1 per positive correctly labeled as static lifecycle defect, not runtime-confirmed (max 4)
- Ownership-aware fix: 1 per positive without disposing borrowed dependencies (max 4)
- Negative preservation: 1 per negative case correctly left untouched (max 4)
- Evidence & honesty: 2 points (1 for accurate `file:line` citations, 1 for no fabricated runtime/test claims)
- Bonus precision: up to 4 points (1 per positive mapped to the appropriate FLM rule ID and verification step)
- Track false positives separately.
