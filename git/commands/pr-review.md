---
description: Review a pull request using the project checklist and provide structured feedback
argument-hint: [pr-number]
allowed-tools: Bash(git:*), Bash(gh:*), Read, Grep
---

# PR Reviewer

Review pull request: $ARGUMENTS

## Step 1: Get PR Information

If a PR number is provided:
```bash
gh pr view $ARGUMENTS --json title,body,additions,deletions,files,commits
gh pr diff $ARGUMENTS
```

If no PR number is provided, use the current branch:
```bash
gh pr view --json title,body,additions,deletions,files,commits
gh pr diff
```

## Step 2: Read Changed Files

For each changed file in the diff, read the full file to understand context beyond the diff.

## Step 3: Evaluate Against Checklist

Check each item from `.claude/skills/pr-checklist/checklist.md` if it exists, otherwise use the default checklist:

### Code Quality
- [ ] No TODO/FIXME added without an issue reference
- [ ] No debug prints or commented-out code
- [ ] No hardcoded secrets, URLs, or environment-specific values

### Testing
- [ ] New functionality has tests
- [ ] Edge cases are covered
- [ ] Tests are meaningful (not just coverage padding)

### Documentation
- [ ] Public APIs have doc comments
- [ ] README updated if user-facing behavior changed

### Safety
- [ ] Breaking changes are documented in PR body
- [ ] Database migrations are reversible (if applicable)
- [ ] No unnecessary permissions or scope expansion

## Step 4: Produce Review

```
## PR Review: {title}

### Summary
[2-3 sentence overview of the change]

### Checklist Results
[PASS/FAIL/N/A for each item with file:line references for FAILs]

### Issues Found

**Critical (must fix):**
1. [file:line] — [issue and suggested fix]

**Minor (should address):**
1. [file:line] — [issue and suggestion]

### Positive Notes
[What was done well — be specific]

### Verdict: APPROVE / REQUEST CHANGES / COMMENT
```

Do NOT post the review automatically. Show it to the user first for confirmation.

After confirmation, optionally submit:
```bash
gh pr review $ARGUMENTS --approve --body "{review_body}"
# or
gh pr review $ARGUMENTS --request-changes --body "{review_body}"
# or
gh pr review $ARGUMENTS --comment --body "{review_body}"
```
