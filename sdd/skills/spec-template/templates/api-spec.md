---
status: draft
created: {YYYY-MM-DD}
author: {your-name}
---

# API Spec: {Endpoint or Feature Name}

## Overview

{1-2 sentence summary of what this API provides and why.}

## Goals

- [ ] {Goal 1}
- [ ] {Goal 2}

## Non-Goals

- {What this API will NOT handle}

## Endpoints

### `{METHOD} {/path}`

**Description:** {What this endpoint does}

**Authentication:** {Required / Optional / None} — {auth method e.g. Bearer token}

**Request**

```
Headers:
  Authorization: Bearer {token}
  Content-Type: application/json

Path Parameters:
  {param}: {type} — {description}

Query Parameters:
  {param}: {type} (optional) — {description}

Body:
{
  "{field}": "{type}",    // {description}
  "{field}": "{type}"     // required
}
```

**Response: 200 OK**

```json
{
  "{field}": "{type}"
}
```

**Error Responses**

| Status | Condition | Body |
|--------|-----------|------|
| 400 | {condition} | `{"error": "{message}"}` |
| 401 | Unauthenticated | `{"error": "unauthorized"}` |
| 404 | Resource not found | `{"error": "not_found"}` |

<!-- Add more endpoints as needed -->

## Acceptance Criteria

- [ ] Given {precondition}, When {request}, Then {response and side effect}
- [ ] Given an invalid request body, When `{METHOD} {/path}` is called, Then HTTP 400 is returned with a descriptive error message

## [optional] Rate Limiting

{Rate limit policy for this endpoint}

## [optional] Deprecation Plan

{If this replaces an existing API, describe the migration path and sunset timeline}

## Open Questions

- [ ] {Question}

## Implementation Checklist

- [ ] Handler implementation
- [ ] Input validation
- [ ] Authentication / authorization check
- [ ] Unit tests for handler
- [ ] Integration test with real HTTP request
- [ ] API documentation updated (OpenAPI/Swagger)
- [ ] Changelog entry
