# Phase 7: Completion

Finalize the work and decide on merge strategy.

## Objective

Verify all requirements are met and complete the development cycle.

## Verification Before Completion

### Evidence-Based Checklist
Don't just assert - prove with evidence:

- [ ] **Tests Pass**: `npm test` output shows all green
- [ ] **Build Succeeds**: `npm run build` completes without errors
- [ ] **Coverage Met**: Coverage report shows >= 80%
- [ ] **No Type Errors**: `tsc --noEmit` shows no errors
- [ ] **Lint Clean**: `npm run lint` shows no errors

### Requirements Validation
For each requirement from Phase 1:
```markdown
| Requirement | Status | Evidence |
|-------------|--------|----------|
| User can X | ✅ | Test `user.test.ts:45` |
| System does Y | ✅ | Test `system.spec.ts:23` |
```

## Completion Options

### Option 1: Merge to Main
```bash
git checkout main
git merge feature/branch-name
git push origin main
```

### Option 2: Create Pull Request
```bash
gh pr create --title "feat: Feature Name" --body "## Summary
- Added X
- Modified Y

## Test Plan
- [ ] Manual testing
- [ ] E2E tests pass"
```

### Option 3: Additional Review
If uncertain, request additional human review before merge.

## Post-Completion

### Clean Up Worktree
```bash
git worktree remove ../feature-name
git branch -d feature/branch-name
```

### Update Documentation
Invoke **doc-updater** agent if needed:
- Update CODEMAPS
- Update README
- Update API docs

### Session State
The Stop hook will:
- Save session context
- Run final console.log audit
- Evaluate extractable patterns

## Final Checklist

- [ ] All requirements implemented
- [ ] All tests passing
- [ ] Coverage >= 80%
- [ ] Code reviewed (no CRITICAL/HIGH issues)
- [ ] Documentation updated (if needed)
- [ ] Worktree cleaned up
- [ ] Changes merged or PR created

## Workflow Complete

The 7-stage workflow is now complete:
```
1. Brainstorming     ✅
2. Git Worktrees     ✅
3. Planning          ✅
4. Execution         ✅
5. TDD Cycle         ✅
6. Code Review       ✅
7. Completion        ✅
```
