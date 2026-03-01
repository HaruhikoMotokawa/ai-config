# PR Checklist

Customize this file per project. Each item is evaluated as PASS / FAIL / N/A.

## Code Quality

- [ ] No `TODO` or `FIXME` comments added without a linked issue reference
- [ ] No debug logging, `print()`, or `console.log()` in production code paths
- [ ] No hardcoded secrets, API keys, or environment-specific URLs
- [ ] No commented-out code blocks added

## Testing

- [ ] New functionality has corresponding unit or widget tests
- [ ] Existing test suite passes (verified in CI or locally)
- [ ] Edge cases and error paths are covered

## Documentation

- [ ] Public APIs and exported functions have doc comments
- [ ] README updated if user-facing behavior changed
- [ ] CHANGELOG or release notes updated for notable changes

## Safety and Correctness

- [ ] Breaking changes are documented in the PR description
- [ ] Database migrations are reversible (down migration provided)
- [ ] No unnecessary permissions, roles, or scope expansion
- [ ] Input validation present at API / system boundaries

## Review Completeness

- [ ] PR description explains WHY the change was made (not just what)
- [ ] PR is scoped to one logical change (not a mixed bag of unrelated fixes)
- [ ] Self-review performed before requesting code review
