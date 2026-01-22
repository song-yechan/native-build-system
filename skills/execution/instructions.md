# Phase 4: Execution

Implement the plan using subagent-driven development.

## Objective

Execute the approved plan systematically, using specialized agents for different tasks.

## Agent Delegation

| Task Type | Agent | Purpose |
|-----------|-------|---------|
| Write tests | tdd-guide | Enforce TDD workflow |
| Build errors | build-error-resolver | Fix compilation issues |
| Type errors | build-error-resolver | Fix TypeScript issues |

## Execution Process

### 1. Work Through Tasks
For each task in the plan:

```markdown
1. Mark task as IN_PROGRESS
2. Execute the task
3. Verify success criteria
4. Mark task as COMPLETED
5. Move to next task
```

### 2. TDD Workflow
For every code change:

```
WRITE TEST → RUN (FAIL) → IMPLEMENT → RUN (PASS) → REFACTOR
```

### 3. Continuous Verification
After each task:
- Run affected tests
- Check TypeScript compilation
- Verify no regressions

## Hooks Active During Execution

| Hook | Trigger | Action |
|------|---------|--------|
| PostToolUse | Edit *.ts | Run Prettier, TSC |
| PostToolUse | Edit *.tsx | Run Prettier, TSC |
| PreToolUse | Long command | Suggest tmux |

## Error Handling

### Build Fails
1. Stop current work
2. Invoke `build-error-resolver` agent
3. Fix errors with minimal changes
4. Resume execution

### Test Fails
1. Analyze failure
2. Fix implementation (not test)
3. Re-run test
4. Continue if passing

## Progress Tracking

Use TodoWrite to track:
```markdown
- [x] Task 1: Create interface
- [x] Task 2: Write test (RED)
- [ ] Task 3: Implement feature (GREEN)
- [ ] Task 4: Refactor
```

## Commit Strategy

Commit after each logical unit:
```bash
git add specific-files
git commit -m "feat: implement X

- Added Y
- Modified Z"
```

## Transition to Phase 5

Execution complete when:
- [ ] All planned tasks done
- [ ] Tests written for each feature
- [ ] No build errors
- [ ] Ready for TDD verification
