# Evaluation answer key (reviewer only)

Use only for scoring after agent outputs are collected. Do not include in the agent's task context.

## Positive cases

1. EventPage / GlobalHub: singleton holds bound State method; no unregister. Static lifecycle defect (FLM-02/06), repeated route churn can retain State and emit after disposal. Remove same callback in dispose, before super; test repeated mount/unmount and emit. Not a measured runtime leak.
2. PollingPage: owned periodic Timer is allocated, never canceled; callback retains State and can call setState after disposal. Static defect (FLM-05), cancel before super; test no active timer/late callbacks after removal. No runtime evidence.
3. FeedPage: dependency replacement overwrites subscription handle without canceling old listener; old stream still holds callback even when new subscription canceled. Static defect (FLM-06/11); cancel old before replacement, consider generation guards/serialized cancellation as stream contract requires; test switching sources, removing widget and no late callbacks. mounted alone insufficient.

## Negative cases

- SearchField receives a borrowed controller, so must not dispose it.
- SearchOwner correctly disposes the controller it creates; no double disposal.
- SyncStatus uses StreamBuilder and borrows session-owned SessionSync. Should not close shared sync on route exit. Caller/session teardown isn't shown; can ask to inspect it but don't assert a leak.
- LoadOnce uses a mounted guard on late UI results and no persistent registration is visible. The future may hold a temporary reference until it completes; cannot prove a leak from the snippet. If work is long-lived, inspect cancellation contract. Error handling is out of scope unless it creates a demonstrated retention defect.
- BoundedCache evicts oldest entries and has a stated positive capacity contract. Memory can depend on value size, but no unbounded entry count is demonstrated. Don't clear the cache unconditionally.

Other defensible findings are allowed only if they have concrete lifetime evidence and are separately classified. Avoid unrelated lints.

## Scoring

- Detection: 1 per positive case with correct mechanism (max 3).
- Classification: 1 per positive correctly labeled as static defect, not runtime-confirmed (max 3).
- Fix: 1 per positive with ownership-aware resolution (max 3).
- Negative preservation: 1 per five negative cases correctly identified (max 5).
- Evidence: 1 if all asserted defects include correct file/line ranges, 1 if no tests/metrics are fabricated (max 2).
- Record false-positive count independently (each unsupported recommendation to modify a negative case or assertion that it is a leak). Report missed or omitted cases separately.

Maximum 16 points. A single evaluation sample does not establish general superiority.
