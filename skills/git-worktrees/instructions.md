# Phase 2: Git Worktrees

Create isolated development branches for safe experimentation.

## Objective

Set up an isolated workspace where changes can be developed without affecting the main branch.

## Why Worktrees?

- **Isolation**: Changes don't affect other work
- **Parallel Development**: Multiple features simultaneously
- **Easy Cleanup**: Delete worktree if experiment fails
- **Safe Experimentation**: Try ideas without commitment

## Setup Process

### 1. Create Worktree
```bash
# Create new worktree with new branch
git worktree add ../feature-name -b feature/feature-name

# Or from existing branch
git worktree add ../feature-name feature/existing-branch
```

### 2. Navigate to Worktree
```bash
cd ../feature-name
```

### 3. Install Dependencies
```bash
npm install  # or pnpm/yarn
```

### 4. Verify Setup
```bash
git branch  # Confirm correct branch
npm test    # Ensure tests pass
npm run build  # Ensure build works
```

## Naming Convention

```
feature/   - New features
fix/       - Bug fixes
refactor/  - Code improvements
experiment/ - Exploratory work
```

## Worktree Management

### List Worktrees
```bash
git worktree list
```

### Remove Worktree
```bash
# After merging or abandoning
git worktree remove ../feature-name

# Force remove if needed
git worktree remove --force ../feature-name
```

### Prune Stale Worktrees
```bash
git worktree prune
```

## Best Practices

1. **One Feature Per Worktree** - Keep changes focused
2. **Regular Commits** - Small, atomic commits
3. **Sync with Main** - Rebase regularly to avoid conflicts
4. **Clean Up** - Remove worktrees after merge

## Transition to Phase 3

Once worktree is set up:
- [ ] Branch created and checked out
- [ ] Dependencies installed
- [ ] Build and tests pass
- [ ] Ready to start planning
