---
description: Create a specification document for a feature using SDD methodology
argument-hint: <feature-name>
allowed-tools: Read, Write, Glob, Grep, Bash
---

# SDD Specification Creator

You are creating a specification document for: $ARGUMENTS

## Phase 1: Discovery

Explore the existing codebase to understand:
- Current architecture and patterns
- Related existing features
- Data models and interfaces relevant to this feature

```bash
find . -name "*.spec.md" -o -name "SPEC.md" 2>/dev/null | head -20
ls docs/specs/ 2>/dev/null || echo "No specs directory found"
```

Read 2-3 related existing spec files if they exist to match the style.

## Phase 2: Draft Specification

Create `docs/specs/$ARGUMENTS.md` with the following structure:

```markdown
# Feature: {feature-name}

## Overview
[1-2 sentence summary of what this feature does and why]

## Goals
- [ ] Goal 1
- [ ] Goal 2

## Non-Goals
- What this feature explicitly does NOT do

## User Stories
- As a [user type], I want [action] so that [benefit]

## Acceptance Criteria
- [ ] Given [precondition], When [action], Then [expected result]

## Technical Design

### Data Model Changes
[Schema changes, new entities]

### API / Interface Changes
[New endpoints, modified contracts, new methods]

### Architecture Impact
[What existing components are affected]

## Open Questions
- [ ] Question that needs resolution before implementation

## Implementation Checklist
- [ ] Backend: [specific tasks]
- [ ] Frontend / UI: [specific tasks]
- [ ] Tests: [unit, integration, e2e]
- [ ] Documentation: [what needs updating]
```

## Phase 3: Confirm

Show the draft to the user and ask:
1. Are the acceptance criteria complete and testable?
2. Are there open questions to add?
3. Confirm before writing the file.

Create `docs/specs/` directory if it does not exist. Only write the file after user confirmation.
