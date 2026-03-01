---
description: Generate widget tests or unit tests for existing Flutter/Dart code
argument-hint: <path-to-file>
allowed-tools: Read, Write, Glob, Grep, Bash
---

# Flutter Test Generator

Generate tests for: $ARGUMENTS

## Step 1: Read the Target File

Read the specified Dart file. Identify:
- Is it a Widget, a service/repository, or a utility/pure function?
- What public API does it expose? (constructor, public methods)
- What dependencies does it have? (constructor params, providers, streams)

## Step 2: Check Existing Tests

```bash
# Find corresponding test file if it exists
find test/ -name "$(basename "$ARGUMENTS" .dart)_test.dart" 2>/dev/null
```

If a test file already exists, read it and extend it with missing coverage rather than regenerating from scratch.

## Step 3: Determine Test Type

| Source Type | Test Style |
|---|---|
| Widget | `testWidgets`, `WidgetTester`, pump & find |
| Service / Repository | Unit test with mocks (`mockito` or `mocktail`) |
| Pure function / util | Plain `test()` with input/output assertions |
| Riverpod Provider | `ProviderContainer` with overrides |

## Step 4: Check Test Dependencies

```bash
grep -E "mockito|mocktail|riverpod_test|bloc_test" pubspec.yaml
```

Note which mocking library the project uses.

## Step 5: Generate Tests

For **widgets**, cover:
- Renders without error
- Key UI elements are found (`find.text`, `find.byType`, `find.byKey`)
- User interactions work (`tester.tap`, `tester.enterText`)
- Loading / error states render correctly

For **services/repositories**, cover:
- Happy path returns expected data
- Error path throws expected exception or returns failure
- Method is called with correct arguments (verify)

For **Riverpod providers**, cover:
- Initial state is correct
- State updates correctly after actions
- Error state is set on failure

## Step 6: Write the Test File

Write to `test/{mirrored-path}/{file_name}_test.dart`, mirroring the source file structure under `lib/`.

## Step 7: Run Tests

```bash
flutter test test/{test_file_path} --reporter expanded 2>&1 | tail -30
```

Report results and fix any failures before finishing.
