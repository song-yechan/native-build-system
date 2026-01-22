# Planning Skill

Create detailed, actionable implementation plans with 2-5 minute tasks.

## Purpose

Break down complex features into small, verifiable increments that minimize risk and maximize progress visibility.

## Planning Process

```
┌─────────────────────────────────────────────────────────────┐
│                     Planning Flow                           │
│                                                             │
│   INPUT: Design Document                                    │
│              │                                              │
│              ▼                                              │
│   ┌─────────────────────┐                                   │
│   │ 1. DECOMPOSE        │ Break into components             │
│   └──────────┬──────────┘                                   │
│              ▼                                              │
│   ┌─────────────────────┐                                   │
│   │ 2. SEQUENCE         │ Order by dependencies             │
│   └──────────┬──────────┘                                   │
│              ▼                                              │
│   ┌─────────────────────┐                                   │
│   │ 3. ATOMIZE          │ Split into 2-5 min tasks          │
│   └──────────┬──────────┘                                   │
│              ▼                                              │
│   ┌─────────────────────┐                                   │
│   │ 4. VERIFY           │ Each task is testable             │
│   └──────────┬──────────┘                                   │
│              ▼                                              │
│   OUTPUT: Implementation Plan                               │
└─────────────────────────────────────────────────────────────┘
```

## Task Criteria

Each task MUST be:

| Criterion | Description | Example |
|-----------|-------------|---------|
| **Atomic** | Single responsibility | "Add email validation" not "Add form validation" |
| **Testable** | Clear pass/fail | "Form shows error when email invalid" |
| **Independent** | Minimal dependencies | Can be completed without waiting |
| **Small** | 2-5 minutes | If longer, split further |

## Plan Structure

```markdown
## Implementation Plan: [Feature Name]

### Overview
[What we're building and why]

### Prerequisites
- [ ] [Required before starting]

---

### Phase 1: [Foundation]

#### Task 1.1: [Task Name]
- **Files:** `path/to/file.ts`
- **Action:** [What to do]
- **Test:** [How to verify]
- **Depends on:** None

#### Task 1.2: [Task Name]
- **Files:** `path/to/file.ts`
- **Action:** [What to do]
- **Test:** [How to verify]
- **Depends on:** Task 1.1

---

### Phase 2: [Core Implementation]

#### Task 2.1: [Task Name]
...

---

### Phase 3: [Integration & Testing]

#### Task 3.1: [Task Name]
...

---

### Verification Checklist
- [ ] All unit tests pass
- [ ] Integration tests pass
- [ ] Manual testing completed
- [ ] Code review approved
- [ ] Documentation updated

### Rollback Plan
[How to undo if something goes wrong]
```

## Task Decomposition Examples

### Bad: Too Large
```
- Add user authentication
```

### Good: Properly Decomposed
```
- Create User model with email/password fields
- Add password hashing utility
- Create /signup endpoint (validation only)
- Add user creation to /signup
- Create /login endpoint (validation only)
- Add password verification to /login
- Create JWT token generation
- Add JWT to login response
- Create auth middleware
- Protect /profile route with auth
```

## Guidelines

- If a task takes more than 5 minutes, it's too big
- Every task should have a clear "done" state
- Include rollback strategy for risky changes
- Plan for testing at each phase
- Leave room for discovered complexity
