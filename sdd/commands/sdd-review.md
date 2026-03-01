---
description: Review a specification document for completeness and implementation readiness
argument-hint: [spec-file-path]
allowed-tools: Read, Glob, Grep
---

# SDD Spec Review

Review the specification document: $ARGUMENTS

If no argument is provided, list all specs in `docs/specs/` and ask the user which one to review.

## Step 1: Load the Spec

Read the specified file. If the path is relative and doesn't start with `docs/specs/`, try prepending that prefix.

## Step 2: Evaluate Against Checklist

Score each area 1-5 and list specific issues:

### Clarity (1-5)
- Is the feature scope unambiguous? Two engineers reading this would build the same thing?
- Are edge cases addressed?
- Is the Non-Goals section present and meaningful?

### Completeness (1-5)
- Does every acceptance criterion follow the Given/When/Then pattern?
- Are data model changes specified?
- Are error states and failure modes documented?
- Is the implementation checklist actionable?

### Feasibility (1-5)
- Are there technical blockers not addressed?
- Are external dependencies identified?
- Are there security or data privacy concerns?

### Open Questions
- Are all open questions resolved? If not, list them.

## Step 3: Output Report

```
## Spec Review: {spec-name}

### Summary
[2-3 sentences]

### Scores
- Clarity: X/5
- Completeness: X/5
- Feasibility: X/5

### Critical Issues (must fix before implementation)
1. [Issue] → [Suggested fix]

### Minor Issues (should address)
1. [Issue] → [Suggestion]

### Verdict: APPROVED / NEEDS REVISION / NOT READY
```

If the verdict is APPROVED, suggest updating the spec's status header to `approved`.
