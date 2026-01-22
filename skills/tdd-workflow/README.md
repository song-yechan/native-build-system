# TDD Workflow Skill

Complete Test-Driven Development workflow from RED to GREEN to REFACTOR.

## The TDD Cycle

```
┌─────────────────────────────────────────────────────────────┐
│                      TDD Workflow                           │
│                                                             │
│        ┌─────────────────────────────────┐                  │
│        │                                 │                  │
│        │    ┌───────┐                    │                  │
│        │    │  RED  │ ◄─── Write test    │                  │
│        │    │ FAIL  │      that fails    │                  │
│        │    └───┬───┘                    │                  │
│        │        │                        │                  │
│        │        ▼                        │                  │
│        │    ┌───────┐                    │                  │
│        │    │ GREEN │ ◄─── Write minimal │                  │
│        │    │ PASS  │      code to pass  │                  │
│        │    └───┬───┘                    │                  │
│        │        │                        │                  │
│        │        ▼                        │                  │
│        │   ┌─────────┐                   │                  │
│        │   │REFACTOR │ ◄─── Improve      │                  │
│        │   │ IMPROVE │      code quality │                  │
│        │   └────┬────┘                   │                  │
│        │        │                        │                  │
│        │        └────────────────────────┘                  │
│        │              Next feature                          │
│        └────────────────────────────────────────────────────│
└─────────────────────────────────────────────────────────────┘
```

## Phase Details

### Phase 1: RED (Write Failing Test)

**Goal:** Define expected behavior before implementation

```typescript
// Step 1: Write the test FIRST
describe('UserService', () => {
  describe('createUser', () => {
    it('should create a user with hashed password', async () => {
      // Arrange
      const userData = { email: 'test@example.com', password: 'plaintext' };

      // Act
      const user = await userService.createUser(userData);

      // Assert
      expect(user.email).toBe('test@example.com');
      expect(user.password).not.toBe('plaintext');
      expect(user.password).toMatch(/^\$2[aby]\$.{56}$/); // bcrypt hash
    });
  });
});
```

**Verify RED State:**
```bash
npm test -- --grep "should create a user"
# Expected: FAIL - function doesn't exist or returns wrong value
```

### Phase 2: GREEN (Make It Pass)

**Goal:** Write the MINIMUM code to pass the test

```typescript
// Step 2: Implement just enough to pass
class UserService {
  async createUser(userData: CreateUserDto): Promise<User> {
    const hashedPassword = await bcrypt.hash(userData.password, 10);
    return {
      email: userData.email,
      password: hashedPassword,
    };
  }
}
```

**Verify GREEN State:**
```bash
npm test -- --grep "should create a user"
# Expected: PASS
```

### Phase 3: REFACTOR (Improve Code)

**Goal:** Improve code quality WITHOUT changing behavior

```typescript
// Step 3: Refactor for clarity and maintainability
class UserService {
  private readonly SALT_ROUNDS = 10;

  async createUser(userData: CreateUserDto): Promise<User> {
    const hashedPassword = await this.hashPassword(userData.password);
    return this.buildUser(userData.email, hashedPassword);
  }

  private async hashPassword(plaintext: string): Promise<string> {
    return bcrypt.hash(plaintext, this.SALT_ROUNDS);
  }

  private buildUser(email: string, hashedPassword: string): User {
    return { email, password: hashedPassword };
  }
}
```

**Verify Still GREEN:**
```bash
npm test -- --grep "should create a user"
# Expected: STILL PASS (same behavior, better code)
```

## Coverage Requirements

```
┌──────────────────┬─────────┬────────┐
│ Test Type        │ Minimum │ Target │
├──────────────────┼─────────┼────────┤
│ Unit Tests       │ 80%     │ 90%    │
│ Integration      │ 70%     │ 80%    │
│ E2E (Critical)   │ 100%    │ 100%   │
└──────────────────┴─────────┴────────┘
```

## TDD Checklist

For each feature:

- [ ] **RED:** Write failing test
- [ ] **RED:** Verify test fails for the RIGHT reason
- [ ] **GREEN:** Write minimal implementation
- [ ] **GREEN:** Verify test passes
- [ ] **REFACTOR:** Improve code quality
- [ ] **REFACTOR:** Verify tests still pass
- [ ] **COVERAGE:** Check coverage meets threshold

## Anti-Patterns to Avoid

| Anti-Pattern | Problem | Solution |
|--------------|---------|----------|
| Test After | No design benefit | Always test first |
| Too Much GREEN | Over-engineering | Minimal code only |
| Skip REFACTOR | Technical debt | Always refactor |
| Test Implementation | Brittle tests | Test behavior |
| Low Coverage | False confidence | Enforce 80%+ |

## Guidelines

- One test at a time
- Run tests after every change
- Commit at each GREEN state
- Refactor mercilessly
- Trust the process
