# Native Build System - Claude Code Rules

A hybrid configuration combining the best of [obra/superpowers](https://github.com/obra/superpowers) workflow methodology with [affaan-m/everything-claude-code](https://github.com/affaan-m/everything-claude-code) automation and optimization.

---

## 7-Stage Development Workflow

**ALWAYS follow this workflow for non-trivial tasks:**

```
┌─────────────────────────────────────────────────────────────────┐
│  1. BRAINSTORMING  →  2. GIT WORKTREES  →  3. PLANNING         │
│         │                    │                   │              │
│         ▼                    ▼                   ▼              │
│  Clarify requirements   Create isolated     Break into         │
│  Ask questions          branch              small tasks        │
│                                                                 │
│  4. EXECUTION  →  5. TDD CYCLE  →  6. CODE REVIEW  →  7. DONE  │
│         │              │                  │               │     │
│         ▼              ▼                  ▼               ▼     │
│  Implement with    RED-GREEN-       Review with      Merge/PR   │
│  subagents         REFACTOR         agents                      │
└─────────────────────────────────────────────────────────────────┘
```

### Phase Details

| Phase | Objective | Key Actions |
|-------|-----------|-------------|
| 1. Brainstorming | Understand before coding | Ask clarifying questions, define acceptance criteria |
| 2. Git Worktrees | Isolated development | Create feature branch, set up workspace |
| 3. Planning | Detailed task breakdown | 2-5 min tasks, exact file paths, TDD plan |
| 4. Execution | Implement the plan | Use agents, follow tasks, commit frequently |
| 5. TDD Cycle | Verify with tests | RED→GREEN→REFACTOR, 80%+ coverage |
| 6. Code Review | Quality assurance | code-reviewer + security-reviewer in parallel |
| 7. Completion | Finalize | Evidence-based verification, merge/PR |

---

## Agent Orchestration

### Available Agents

| Agent | Model | Purpose | Trigger |
|-------|-------|---------|---------|
| planner | opus | Implementation planning | Complex features, refactoring |
| architect | opus | System design | Architectural decisions |
| tdd-guide | sonnet | Test-driven development | New features, bug fixes |
| code-reviewer | sonnet | Code quality review | After writing code |
| security-reviewer | sonnet | Security analysis | Before commits |
| build-error-resolver | haiku | Fix build errors | When build fails |
| e2e-runner | sonnet | E2E testing | Critical user flows |
| refactor-cleaner | sonnet | Dead code cleanup | Maintenance |
| doc-updater | haiku | Documentation | After major changes |

### Immediate Agent Usage

No user prompt needed:
1. Complex feature → **planner** agent
2. Code written → **code-reviewer** agent
3. Bug fix or new feature → **tdd-guide** agent
4. Architectural decision → **architect** agent

### Parallel Execution

ALWAYS use parallel agents for independent operations:
```markdown
# GOOD: Parallel
Launch code-reviewer AND security-reviewer simultaneously

# BAD: Sequential
First code-reviewer, then security-reviewer
```

---

## Context Window Optimization

### Token Management

| Limit | Recommendation |
|-------|----------------|
| MCP Tools | ≤80 active |
| MCPs per Project | ≤10 enabled |
| Context Usage | Warning at 80% |

### When Context > 80%
1. Complete current task
2. Commit progress
3. Consider compaction
4. PreCompact hook saves state

---

## Code Quality Standards

### File Limits
- Functions: < 50 lines
- Files: < 800 lines
- Nesting: < 4 levels

### Immutability (CRITICAL)

```typescript
// ❌ WRONG: Mutation
function updateUser(user, name) {
  user.name = name;
  return user;
}

// ✅ CORRECT: Immutability
function updateUser(user, name) {
  return { ...user, name };
}
```

### Error Handling

```typescript
try {
  const result = await riskyOperation();
  return result;
} catch (error) {
  console.error('Operation failed:', error);
  throw new Error('Detailed user-friendly message');
}
```

---

## Testing Requirements

### Minimum Coverage: 80%

| Metric | Minimum | Target |
|--------|---------|--------|
| Statements | 80% | 90% |
| Branches | 75% | 85% |
| Functions | 80% | 90% |

### TDD Workflow (MANDATORY)

```
1. Write test first (RED)
2. Run test - it MUST fail
3. Write minimal implementation (GREEN)
4. Run test - it MUST pass
5. Refactor (IMPROVE)
6. Verify coverage (80%+)
```

---

## Security Checklist

Before ANY commit:
- [ ] No hardcoded secrets (API keys, passwords, tokens)
- [ ] All user inputs validated
- [ ] SQL injection prevention (parameterized queries)
- [ ] XSS prevention (sanitized HTML)
- [ ] Error messages don't leak sensitive data

---

## Git Workflow

### Commit Message Format
```
<type>: <description>

<optional body>
```

Types: `feat`, `fix`, `refactor`, `docs`, `test`, `chore`, `perf`

### Before Push
- PreToolUse hook pauses for review
- Verify all tests pass
- Confirm no CRITICAL/HIGH issues from review

---

## Hooks Active

| Hook | When | Action |
|------|------|--------|
| SessionStart | New session | Load previous context |
| PreToolUse | Before long commands | Suggest tmux |
| PreToolUse | Before git push | Pause for review |
| PostToolUse | After editing TS/JS | Prettier + TSC |
| PostToolUse | After any edit | console.log warning |
| PreCompact | Before compaction | Save state |
| Stop | Session end | Save state, audit logs |

---

## Quick Reference

### Starting a Task
1. Read this section
2. Determine workflow phase
3. Use appropriate agents
4. Track with TodoWrite

### Quality Checklist
- [ ] Code readable, well-named
- [ ] Functions small (<50 lines)
- [ ] Proper error handling
- [ ] No console.log statements
- [ ] No hardcoded values
- [ ] Immutable patterns used
- [ ] Tests written (TDD)
- [ ] Coverage ≥80%
