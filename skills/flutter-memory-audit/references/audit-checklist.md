# Audit checklist

Use these rules as investigation prompts, not unconditional lint failures. Classify any finding using the ownership and evidence requirements in SKILL.md.

### Core 12 lifecycle risks

| ID | Inspect | Required reasoning / mitigation |
|---|---|---|
| FLM-01 | BuildContext, State or Element in global services | Long-lived objects must not unnecessarily retain a route or UI tree. Pass immutable values or narrow functions instead; clear any intentionally short-lived reference. A mounted check cannot release a retained context. |
| FLM-02 | Closures and callbacks | Find persistent registries, listeners, queues and caches capturing UI state. Unregister the same callback instance or use a cancellation handle. A short-lived closure alone is not a leak. |
| FLM-03 | Controllers, notifiers, focus nodes | Create owned persistent objects at the correct lifetime, usually outside build; dispose them at that lifetime's end. Never dispose injected or shared objects merely because a widget uses them. |
| FLM-04 | Bloc/Cubit and state-management ownership | Verify creation vs borrowing. BlocProvider(create: ...) closes its own bloc; BlocProvider.value does not close the provided instance. For Riverpod, inspect autoDispose, keepAlive and onDispose; for Provider/GetX inspect actual registration and disposal semantics. Keep UI context outside business state when possible. |
| FLM-05 | Timers and delayed work | Cancel owned Timer instances; guard or invalidate stale async work. A plain Future.delayed cannot be canceled directly. Do not rely on mounted alone if expensive or long-lived work can be stopped. |
| FLM-06 | Listeners, observers, subscriptions | Match add/remove and subscribe/unsubscribe; use the same callback identity. If the observed dependency changes, detach the old one and attach the new one. |
| FLM-07 | Side effects during build | Prevent repeated subscription, timer, controller or network creation on rebuild. Move one-time or dependency-bound work to suitable lifecycle hooks, provider effects or event handlers. Do not move work to initState blindly if it depends on inherited dependencies. |
| FLM-08 | Dialogs, overlays and route callbacks | Match the actual overlay owner and navigator. Remove and dispose owned OverlayEntry instances in the correct order when appropriate; avoid popping an unrelated route. Invalidate stale dialog callbacks. |
| FLM-09 | WebView and native views | Check plugin and platform versions for lifecycle APIs, event subscriptions, delegate callbacks and platform-view teardown. Do not invent a universal WebViewController.dispose API. Use native profiling if Dart heap evidence is insufficient. |
| FLM-10 | Animations and tickers | Dispose owned AnimationController instances. Consider route visibility, TickerMode and app lifecycle for unnecessary offscreen animation work. Preserve intentional background behavior. |
| FLM-11 | Streams, RxDart and event buses | Cancel owned StreamSubscriptions, close owned subjects/controllers and handle resubscription. Do not close an externally owned stream producer. Check cancellation futures when ordering matters. |
| FLM-12 | Network and background tasks | Cancel route-scoped work where supported (e.g. per-request Dio CancelToken); ignore stale responses with request IDs or generation guards. Do not cancel shared sync jobs, globally close clients or change retry/payment semantics without ownership evidence. |

### Additional memory pressure and resource checks

| ID | Inspect | Required reasoning / mitigation |
|---|---|---|
| FLM-13 | Image caches | Measure cache size and intended reuse; bound custom caches and evict selectively rather than clearing Flutter's global cache on every navigation. |
| FLM-14 | Oversized image decode | Decode for display size where supported; distinguish decoded pixel memory from compressed asset size. |
| FLM-15 | Globals and static collections | Determine whether retained data should survive screen/session changes; bound and expire appropriate entries. |
| FLM-16 | Dependency injection | Match singleton, lazy singleton, factory and scoped lifetimes to dependencies. Verify session/scope teardown and configured disposal callbacks. |
| FLM-17 | Database streams and cursors | Cancel listeners; close connections, transactions and cursors only at the owner's lifecycle boundary. Preserve shared database availability and transaction integrity. |
| FLM-18 | Pagination and lists | Check bounded retention, deduplication, lazy rendering and cache policy; distinguish intended offline retention from heap growth. |
| FLM-19 | Camera, audio and video | Release owned media controllers and subscriptions using documented plugin APIs; handle initialization racing with teardown. |
| FLM-20 | Isolates and ports | Close owned ports/subscriptions and arrange orderly worker shutdown; terminate owned isolates if necessary. Do not kill shared workers solely on route exit. |
| FLM-21 | Retained tabs, routes and keep-alives | Verify whether IndexedStack, AutomaticKeepAliveClientMixin and navigation caching intentionally preserve state; change only with evidence and UX requirements. |
| FLM-22 | Large Bloc/Provider states | Avoid duplicating full datasets or binary payloads unnecessarily; examine retained histories, snapshots, and selectors without breaking equality semantics. |
| FLM-23 | WebSocket/event buffering | Bound queues, define backpressure or explicit drop behavior as appropriate, cancel callbacks and reconnect timers when the owner ends. |
| FLM-24 | Platform channels and vendor SDKs | Match native listener/receiver registration and engine/activity lifetimes. Inspect native resources, including Kotlin/Java and Swift/Objective-C, when relevant. Prefer SDK-specific teardown; do not invent methods. |

