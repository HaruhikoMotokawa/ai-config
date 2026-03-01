---
status: draft
created: {YYYY-MM-DD}
author: {your-name}
---

# Feature: {Feature Name}

## Overview

{1-2 sentence summary. What does this feature do and why does it exist?}

## Goals

- [ ] {Measurable goal 1}
- [ ] {Measurable goal 2}

## Non-Goals

- {What this feature explicitly will NOT do}
- {Scope boundary 2}

## User Stories

- As a {user role}, I want {action} so that {benefit}
- As a {user role}, I want {action} so that {benefit}

## Acceptance Criteria

- [ ] Given {precondition}, When {action}, Then {verifiable outcome}
- [ ] Given {precondition}, When {action}, Then {verifiable outcome}

<!-- Add more criteria as needed. Each must be testable. -->

## Technical Design

### Data Model Changes

<!-- List new tables/collections, modified columns/fields, removed fields -->

| Entity | Change | Details |
|--------|--------|---------|
| `{EntityName}` | Add field | `{field_name}: {type}` |

### API / Interface Changes

<!-- New endpoints, modified request/response shapes, new methods on services -->

```
POST /api/{resource}
Request: { ... }
Response: { ... }
```

### Affected Components

<!-- List existing files/modules that need modification -->

- `{path/to/component}` — {what changes}

### [optional] Infrastructure Changes

<!-- Database migrations, new environment variables, third-party service integrations -->

## Open Questions

- [ ] {Question that must be resolved before implementation begins}

## Implementation Checklist

- [ ] Backend: {specific task}
- [ ] Frontend/UI: {specific task}
- [ ] Unit tests: {what to test}
- [ ] Integration tests: {what to test}
- [ ] Documentation: {what to update}
- [ ] Feature flag: {if applicable}
