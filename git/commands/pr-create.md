---
description: Create a GitHub pull request with a structured description from the branch diff
allowed-tools: Bash(git:*), Bash(gh:*)
---

# PR Creator

Create a pull request for the current branch.

## Step 1: Gather Context

```bash
git branch --show-current
git log main..HEAD --oneline 2>/dev/null || git log origin/main..HEAD --oneline
git diff main...HEAD --stat 2>/dev/null || git diff origin/main...HEAD --stat
```

## Step 2: Read the Full Diff

```bash
git diff main...HEAD 2>/dev/null || git diff origin/main...HEAD
```

Analyze ALL commits in the branch, not just the latest.

## Step 3: Draft PR Title and Body

**Title rules:**
- Under 70 characters
- Imperative mood ("Add user authentication" not "Added...")
- No ticket number in the title (put it in the body)

**Body structure:**

```markdown
## Summary
- [bullet: what changed and why]
- [bullet]

## Changes
- [bullet: notable implementation decisions]

## Test plan
- [ ] [specific thing to test manually or verify in CI]
- [ ] [another test step]

## Related
[Issue/ticket references: Closes #123, Related to #456]
```

## Step 4: Check if Branch is Pushed

```bash
git status -b
```

If the branch is not on remote, push it first:

```bash
git push -u origin $(git branch --show-current)
```

## Step 5: Confirm and Create

Show the draft PR title and body. Ask for confirmation or edits.

After confirmation:

```bash
gh pr create \
  --title "{title}" \
  --body "$(cat <<'EOF'
{body}
EOF
)"
```

Print the PR URL when done.
