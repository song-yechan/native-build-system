# Phase 5: TDD Cycle

Verify test coverage and quality through RED-GREEN-REFACTOR cycles.

## Objective

Ensure all code is properly tested with 80%+ coverage.

## The TDD Cycle

```
┌─────────────────────────────────────────────┐
│                                             │
│    RED → GREEN → REFACTOR → VERIFY          │
│     │                          │            │
│     └──────────────────────────┘            │
│                                             │
└─────────────────────────────────────────────┘
```

## Phase Steps

### 1. RED - Write Failing Test
```typescript
// Write test FIRST
describe('Feature', () => {
  it('should do X when Y', () => {
    const result = feature(input);
    expect(result).toBe(expected);
  });
});
```

Run test:
```bash
npm test -- --testNamePattern="should do X"
# Expected: FAIL
```

### 2. GREEN - Implement Minimal Code
Write just enough code to pass:
```typescript
function feature(input) {
  return expected; // Minimal implementation
}
```

Run test:
```bash
npm test -- --testNamePattern="should do X"
# Expected: PASS
```

### 3. REFACTOR - Improve Quality
Clean up while keeping tests green:
- Extract functions
- Improve naming
- Remove duplication

Run all tests:
```bash
npm test
# Expected: ALL PASS
```

### 4. VERIFY - Check Coverage
```bash
npm test -- --coverage
```

Required minimums:
| Metric | Minimum |
|--------|---------|
| Statements | 80% |
| Branches | 75% |
| Functions | 80% |
| Lines | 80% |

## Agent Support

- **tdd-guide**: Enforces TDD methodology
- **build-error-resolver**: Fixes type/build errors
- **e2e-runner**: Runs Playwright tests for critical paths

## Verification Gate

Before proceeding to Code Review:
- [ ] All unit tests pass
- [ ] All integration tests pass
- [ ] Coverage >= 80%
- [ ] No skipped tests (unless quarantined)
- [ ] E2E tests pass for affected flows

## Transition to Phase 6

TDD cycle complete when:
- [ ] Coverage requirements met
- [ ] All tests deterministic
- [ ] No flaky tests
- [ ] Ready for code review
