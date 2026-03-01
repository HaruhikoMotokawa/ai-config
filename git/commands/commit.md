---
description: Create a git commit with a well-structured conventional commit message
allowed-tools: Bash(git:*)
---

# Smart Commit

Create a conventional commit message based on staged changes.

## Step 1: Check Staged Changes

```bash
git diff --staged --stat
git diff --staged
git status --short
```

If there are no staged changes, inform the user and suggest running `git add <files>` first. Stop here.

## Step 2: Classify the Change

Determine the commit type:

| Type | Use When |
|---|---|
| `feat` | New feature or capability |
| `fix` | Bug fix |
| `refactor` | Code restructuring without behavior change |
| `test` | Adding or modifying tests only |
| `docs` | Documentation only |
| `chore` | Build system, dependencies, tooling, configuration |
| `perf` | Performance improvement |
| `ci` | CI/CD configuration |
| `style` | Formatting, whitespace — no logic change |

Determine the scope (optional): the module, component, or feature area affected (e.g., `auth`, `ui`, `api`).

## Step 3: Draft the Message

Format:
```
{type}({optional-scope}): {imperative-mood subject, max 72 chars}

{optional body: explain WHY this change was made, not WHAT changed.
Wrap at 72 chars.}

{optional footer: BREAKING CHANGE: ..., Closes #123, etc.}
```

Rules:
- Subject in imperative mood ("add feature" not "added feature" or "adding feature")
- No period at the end of the subject line
- Body explains motivation and context, not the diff mechanics

## Step 4: Confirm and Commit

Show the proposed commit message to the user. Ask for confirmation or edits.

After confirmation, run:

```bash
git commit -m "$(cat <<'EOF'
{message}
EOF
)"
```

Do NOT use `--no-verify` unless the user explicitly requests it.
