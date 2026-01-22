# Phase 6: Code Review

Validate code quality and security before completion.

## Objective

Comprehensive review of all changes against quality standards and security best practices.

## Parallel Agent Execution

Launch simultaneously:
1. **code-reviewer** - Quality, maintainability, best practices
2. **security-reviewer** - Vulnerabilities, OWASP Top 10

## Review Checklist

### Code Quality
- [ ] Functions < 50 lines
- [ ] Files < 800 lines
- [ ] Nesting < 4 levels
- [ ] Clear naming
- [ ] No duplication
- [ ] Proper error handling

### Security
- [ ] No hardcoded secrets
- [ ] Input validation
- [ ] SQL injection prevention
- [ ] XSS prevention
- [ ] Proper authentication

### Testing
- [ ] Tests exist for changes
- [ ] Edge cases covered
- [ ] Coverage >= 80%

### Performance
- [ ] No N+1 queries
- [ ] No unbounded loops
- [ ] Efficient algorithms

## Issue Severity

| Level | Action |
|-------|--------|
| 🔴 CRITICAL | MUST fix before merge |
| 🟠 HIGH | SHOULD fix before merge |
| 🟡 MEDIUM | Consider fixing |
| 🟢 LOW | Optional improvement |

## Review Process

### 1. Automated Checks
```bash
# Lint
npm run lint

# Type check
npx tsc --noEmit

# Tests
npm test

# Coverage
npm test -- --coverage
```

### 2. Agent Review
Launch code-reviewer and security-reviewer agents in parallel.

### 3. Address Issues
Fix all CRITICAL and HIGH issues before proceeding.

## Pre-Push Hook

Before `git push`:
- Hook opens review in editor
- Confirm all issues addressed
- Approve to continue

## Transition to Phase 7

Review complete when:
- [ ] No CRITICAL issues
- [ ] No HIGH issues
- [ ] MEDIUM issues documented
- [ ] All automated checks pass
- [ ] Ready for completion
