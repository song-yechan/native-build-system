# Parallel Execution Skill

Dispatch multiple independent agents for concurrent task execution.

## Purpose

Maximize efficiency by running independent tasks in parallel while maintaining coordination and quality.

## When to Use Parallel Execution

| Scenario | Parallel? | Reason |
|----------|-----------|--------|
| Independent file edits | ✅ Yes | No dependencies |
| Code review + Security review | ✅ Yes | Different concerns |
| Sequential refactoring | ❌ No | Each step depends on previous |
| Multiple test suites | ✅ Yes | Independent test files |
| Build + Lint | ❌ No | Lint may need build output |

## Parallel Dispatch Pattern

```
┌─────────────────────────────────────────────────────────────┐
│                    Parallel Dispatch                        │
│                                                             │
│                    ┌─────────────┐                          │
│                    │ Coordinator │                          │
│                    └──────┬──────┘                          │
│                           │                                 │
│           ┌───────────────┼───────────────┐                 │
│           │               │               │                 │
│           ▼               ▼               ▼                 │
│    ┌──────────┐    ┌──────────┐    ┌──────────┐            │
│    │ Agent 1  │    │ Agent 2  │    │ Agent 3  │            │
│    │ (Review) │    │(Security)│    │ (Tests)  │            │
│    └────┬─────┘    └────┬─────┘    └────┬─────┘            │
│         │               │               │                   │
│         └───────────────┼───────────────┘                   │
│                         │                                   │
│                         ▼                                   │
│                  ┌─────────────┐                            │
│                  │   Merge     │                            │
│                  │  Results    │                            │
│                  └─────────────┘                            │
└─────────────────────────────────────────────────────────────┘
```

## Implementation

### Dispatch Multiple Agents

```markdown
## Parallel Task Dispatch

### Task Group: Post-Implementation Review

**Dispatch the following agents in parallel:**

1. **Code Reviewer Agent**
   - Focus: Code quality, readability, maintainability
   - Files: [list of changed files]

2. **Security Reviewer Agent**
   - Focus: OWASP Top 10, secrets, input validation
   - Files: [list of changed files]

3. **TDD Guide Agent**
   - Focus: Test coverage, test quality
   - Files: [list of test files]

### Merge Strategy
- Collect all findings
- Deduplicate overlapping issues
- Prioritize by severity (CRITICAL > HIGH > MEDIUM > LOW)
```

### Result Aggregation

```markdown
## Parallel Execution Results

### Agent Results Summary

| Agent | Status | Critical | High | Medium | Low |
|-------|--------|----------|------|--------|-----|
| Code Reviewer | ✅ Done | 0 | 2 | 5 | 3 |
| Security Reviewer | ✅ Done | 1 | 1 | 0 | 0 |
| TDD Guide | ✅ Done | 0 | 0 | 2 | 1 |

### Merged Findings (Deduplicated)

#### 🔴 CRITICAL
1. [Security] SQL injection in `api/users.ts:45`

#### 🟠 HIGH
1. [Code] Missing error handling in `services/auth.ts:23`
2. [Code] N+1 query in `repositories/posts.ts:67`
3. [Security] Weak password policy in `utils/validation.ts:12`

#### 🟡 MEDIUM
...

### Action Items
1. [ ] Fix SQL injection (CRITICAL - immediate)
2. [ ] Add error handling (HIGH - this session)
3. [ ] Optimize N+1 query (HIGH - this session)
```

## Best Practices

### Do
- Run independent reviews in parallel
- Run tests for different modules in parallel
- Perform static analysis alongside manual review
- Execute linting and formatting in parallel

### Don't
- Run dependent operations in parallel
- Modify the same file from multiple agents
- Skip coordination when agents might conflict
- Ignore merge conflicts in results

## Guidelines

- Always verify task independence before parallelizing
- Set clear boundaries for each agent
- Aggregate results before proceeding
- Handle conflicts explicitly
- Maintain audit trail of parallel operations
