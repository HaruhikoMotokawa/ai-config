---
description: Scaffold a new Flutter widget with matching test file following project conventions
argument-hint: <WidgetName> [stateless|stateful]
allowed-tools: Read, Write, Glob, Grep, Bash
---

# Flutter Widget Generator

Creating widget: $ARGUMENTS

## Step 1: Parse Arguments

Extract:
- Widget name: first argument (must be PascalCase, e.g. `UserProfileCard`)
- Widget type: second argument — `stateless` (default) or `stateful`

If the widget name is in snake_case or camelCase, convert it to PascalCase.
Derive the file name by converting the widget name to snake_case.

## Step 2: Discover Project Conventions

```bash
# Find the package name
grep "^name:" pubspec.yaml | head -1

# Find example widgets to learn conventions
find lib/ -name "*.dart" \( -path "*/widgets/*" -o -path "*/components/*" -o -path "*/ui/*" \) | head -5
```

Read 2-3 existing widget files to understand:
- Import style (relative vs `package:` imports)
- State management approach (Riverpod, Bloc, Provider, setState)
- Const constructor usage
- How ThemeData / context extensions are accessed
- Key parameter convention

## Step 3: Determine File Location

Check for existing widget directories:

```bash
ls lib/widgets/ 2>/dev/null || ls lib/components/ 2>/dev/null || ls lib/ui/ 2>/dev/null || echo "No widget directory found"
```

Use the first directory that exists. If none, default to `lib/widgets/`.

## Step 4: Generate Widget File

Create `lib/{widget_dir}/{file_name}.dart` matching the discovered conventions.

**Stateless template:**
```dart
import 'package:{package_name}/...';

class {WidgetName} extends StatelessWidget {
  const {WidgetName}({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox.shrink(); // TODO: implement
  }
}
```

**Stateful template:**
```dart
import 'package:{package_name}/...';

class {WidgetName} extends StatefulWidget {
  const {WidgetName}({super.key});

  @override
  State<{WidgetName}> createState() => _{WidgetName}State();
}

class _{WidgetName}State extends State<{WidgetName}> {
  @override
  Widget build(BuildContext context) {
    return const SizedBox.shrink(); // TODO: implement
  }
}
```

## Step 5: Generate Test File

Find the test directory:
```bash
ls test/widgets/ 2>/dev/null || ls test/unit/widgets/ 2>/dev/null || echo "No test widget dir"
```

Create `test/{test_dir}/{file_name}_test.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:{package_name}/{widget_path}/{file_name}.dart';

void main() {
  group('{WidgetName}', () {
    testWidgets('renders without errors', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: Scaffold(body: {WidgetName}())),
      );
      expect(find.byType({WidgetName}), findsOneWidget);
    });
  });
}
```

## Step 6: Validate

```bash
dart analyze lib/{widget_dir}/{file_name}.dart 2>&1 | head -20
```

Report any analysis issues and their fixes.
