# Verification and profiling

Separate **static review** from **runtime verification**. Run commands from the affected package when available, following repository instructions:

```sh
flutter analyze
flutter test
```

For a supported target, start a representative app in profile mode for heap measurements:

```sh
flutter run --profile
```

Use Dart DevTools Memory view as follows:
1. Record Flutter version, platform, build mode, device, exact app revision and reproduction steps. Warm up to reduce one-time allocations.
2. Collect a baseline after the application reaches a stable state. Trigger GC from DevTools if supported and appropriate in the diagnostic session.
3. Repeat the same navigation, camera, animation, streaming or session flow (e.g. 20–30 cycles), then allow asynchronous work and cleanup to settle.
4. Compare heap snapshots for target class instance counts, retained objects and retaining paths. Look for consistent growth after equivalent repetitions, not transient spikes. Use trace instances where appropriate.
5. Check native/plugin allocations separately when needed; on web use supported browser tools for memory/JS or WASM as appropriate.
6. Repeat after the fix under comparable conditions. Report observed counts, measurement limits and remaining risks. Do not invent metrics or claim all leaks are eliminated.

Add focused tests for:
- Repeated navigation and widget teardown.
- Controller/subscription cleanup and exactly-once disposal.
- Changing stream/listener dependencies without accumulating registrations.
- Canceling route-owned async tasks and guarding late responses.
- Disposing or resetting session-scoped resources on logout, while preserving shared services.
- Regression behavior, particularly for offline persistence, payment status, and background sync.

Use existing leak tracking or compatible tooling when present; consult its exact SDK/package version before enabling it. Widget tests and successful analysis are not proof of runtime heap stability. If a device, VM service, SDK, or dependency is unavailable, report which checks could not run and provide precise follow-up steps.


## References


- Flutter StreamBuilder subscription lifecycle: https://api.flutter.dev/flutter/widgets/StreamBuilder-class.html
- Flutter BuildContext validity: https://api.flutter.dev/flutter/widgets/BuildContext/mounted.html
- Dart unawaited semantics: https://api.dart.dev/dart-async/unawaited.html
- Flutter State lifecycle: https://api.flutter.dev/flutter/widgets/State/dispose.html
- Flutter DevTools Memory: https://docs.flutter.dev/tools/devtools/memory
- flutter_bloc provider ownership: https://pub.dev/packages/flutter_bloc
- Dart StreamSubscription cancellation: https://api.dart.dev/dart-async/StreamSubscription/cancel.html
- Android memory profiling (native plugins): https://developer.android.com/studio/profile/memory-profiler
- Agent Skills format: https://agentskills.io/specification
- Inspiration for the Flutter-specific checklist: Anil Kumar's Android memory-leak post, https://www.linkedin.com/feed/update/urn:li:activity:7536361133062926336/ . The Flutter workflow, classifications, and verification guidance are original adaptations, not an official Flutter tool.
