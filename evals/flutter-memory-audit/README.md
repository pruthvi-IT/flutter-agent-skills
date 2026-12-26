# Memory audit evaluation

This fixture includes three deliberately faulty lifecycle patterns and five correct/qualified cases. It uses synthetic code, not a real employer application. The fixture is not production code.

## Repeatable agent comparison

1. Create two fresh agent sessions with the same model, effort, available tools, task and visible fixture. Do not give either agent EXPECTED.md or prior agent outputs. Ideally copy only the fixture and TASK.md to separate workspaces.
2. Baseline: supply TASK.md and the fixture only. Skill condition: supply the same inputs and the complete skill directory. Explicitly activate the skill.
3. Record agent/model, date, environment, instructions, version/commit and unmodified outputs. Use EXPECTED.md to score detection, classification, fixes, negative preservation and evidence. Note false positives.
4. Repeat on additional cases and runs. Do not use one output as proof of improvement, or equate source review with runtime leak detection.

## Fixture verification

With Flutter installed:

```sh
cd evals/flutter-memory-audit/fixtures
flutter pub get
flutter analyze
flutter test
```

The analyzer may report warnings for intentionally faulty fixtures. Tests cover selected safe ownership behaviors only; they do not prove all heap retention issues or validate the defective patterns' runtime behavior. A device-based DevTools run is a separate step.

The current environment does not have Flutter installed; no Flutter execution results are claimed.
