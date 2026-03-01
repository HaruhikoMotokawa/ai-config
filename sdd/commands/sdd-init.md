---
description: Initialize SDD directory structure and conventions in the current project
allowed-tools: Read, Write, Bash
---

# SDD Project Initialization

Set up Specification-Driven Development structure in the current project.

## Step 1: Check Existing Structure

```bash
ls docs/ 2>/dev/null || echo "no docs dir"
ls docs/specs/ 2>/dev/null || echo "no specs dir"
```

## Step 2: Create Directory Structure

Create the following if they do not already exist:

```
docs/
├── specs/          # Feature specification documents
│   └── .gitkeep
└── decisions/      # Architecture Decision Records (ADR)
    └── .gitkeep
```

## Step 3: Create docs/specs/README.md

```markdown
# Specifications

This directory contains feature specification documents following SDD methodology.

## Spec Lifecycle

```
draft → review-requested → approved → in-implementation → implemented
```

## File Naming

`{feature-slug}.md` using kebab-case.

## Required Sections

Every spec must contain:
- Overview (1-2 sentences)
- Goals and Non-Goals
- Acceptance Criteria (each must be testable via Given/When/Then)
- Technical Design
- Implementation Checklist

## Rules

- Implementation must NOT begin before a spec reaches `approved` status
- All acceptance criteria must be verifiable by an automated test or explicit manual step
- Open questions must be resolved before `approved`
```

## Step 4: Add CLAUDE.md Entry

If `CLAUDE.md` exists, append the following section. If it does not exist, create it.

```markdown
## SDD Conventions

This project follows Specification-Driven Development.

- Feature specs live in `docs/specs/`
- No implementation starts without an approved spec
- Use `/sdd-spec <feature-name>` to create a new spec
- Use `/sdd-review` to review an existing spec before approving it
- The `spec-reviewer` subagent can evaluate completeness and feasibility
```

Report what was created and what was skipped (already existed).
