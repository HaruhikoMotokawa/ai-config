---
description: Add a new localization key to the Flutter ARB files and regenerate l10n
argument-hint: <key> <English text>
allowed-tools: Read, Write, Glob, Grep, Bash
---

# Flutter Localization Key Adder

Adding key: $ARGUMENTS

## Step 1: Parse Arguments

- Key name: first argument (camelCase, e.g. `welcomeMessage`)
- English text: remaining arguments joined as a string

## Step 2: Find ARB Files

```bash
find lib/ -name "*.arb" | sort
find . -name "l10n.yaml" 2>/dev/null
```

Read `l10n.yaml` to understand the ARB file locations and template locale.

## Step 3: Check for Duplicate Key

```bash
grep -r "{key}" lib/l10n/ 2>/dev/null || grep -r "{key}" lib/ --include="*.arb" 2>/dev/null
```

If the key already exists, report it and stop.

## Step 4: Add Key to Template ARB File

The template locale (usually `app_en.arb`) gets the new entry.
Insert in alphabetical order among existing keys.

```json
"{key}": "{English text}",
"@{key}": {
  "description": "{Auto-generated description — update manually}"
}
```

## Step 5: Add Placeholder to Other ARB Files

For each non-template ARB file, add:

```json
"{key}": "{English text}"
```

Note to the user which locales were updated and which may need translation.

## Step 6: Regenerate L10n

```bash
flutter gen-l10n 2>&1
```

If `flutter gen-l10n` fails, try:

```bash
dart run intl_utils:generate 2>&1
```

Report any errors.

## Step 7: Show Usage Example

Print the generated accessor so the user knows how to use the new key:

```dart
// Usage in widget:
Text(context.l10n.{key})

// Or via AppLocalizations:
Text(AppLocalizations.of(context)!.{key})
```

Note which accessor style the project uses based on existing code.
