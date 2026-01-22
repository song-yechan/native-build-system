# Systematic Debugging Skill

Methodical 4-step root cause analysis for bug resolution.

## The 4-Step Debugging Process

```
┌─────────────────────────────────────────────────────────────┐
│                 Systematic Debugging                        │
│                                                             │
│   ┌─────────────────────────────────────────────────────┐   │
│   │ STEP 1: REPRODUCE                                   │   │
│   │                                                     │   │
│   │ Can you reliably reproduce the bug?                 │   │
│   │                                                     │   │
│   │ □ Document exact steps to reproduce                 │   │
│   │ □ Identify: Always? Sometimes? Specific conditions? │   │
│   │ □ Create minimal reproduction case                  │   │
│   └─────────────────────────────────────────────────────┘   │
│                           │                                 │
│                           ▼                                 │
│   ┌─────────────────────────────────────────────────────┐   │
│   │ STEP 2: ISOLATE                                     │   │
│   │                                                     │   │
│   │ Where is the bug occurring?                         │   │
│   │                                                     │   │
│   │ □ Binary search through code path                   │   │
│   │ □ Add logging at key points                         │   │
│   │ □ Narrow down to specific function/line             │   │
│   └─────────────────────────────────────────────────────┘   │
│                           │                                 │
│                           ▼                                 │
│   ┌─────────────────────────────────────────────────────┐   │
│   │ STEP 3: UNDERSTAND                                  │   │
│   │                                                     │   │
│   │ Why is the bug happening?                           │   │
│   │                                                     │   │
│   │ □ Understand expected vs actual behavior            │   │
│   │ □ Identify root cause (not just symptom)            │   │
│   │ □ Check for similar issues elsewhere                │   │
│   └─────────────────────────────────────────────────────┘   │
│                           │                                 │
│                           ▼                                 │
│   ┌─────────────────────────────────────────────────────┐   │
│   │ STEP 4: FIX & VERIFY                                │   │
│   │                                                     │   │
│   │ Does the fix actually work?                         │   │
│   │                                                     │   │
│   │ □ Write test that fails without fix                 │   │
│   │ □ Apply minimal fix                                 │   │
│   │ □ Verify test passes with fix                       │   │
│   │ □ Check for regressions                             │   │
│   └─────────────────────────────────────────────────────┘   │
└─────────────────────────────────────────────────────────────┘
```

## Debugging Techniques

### Binary Search Debugging
```typescript
// If bug is somewhere in a long function
function complexProcess(data) {
  const step1 = processStep1(data);
  console.log('After step1:', step1); // Check here

  const step2 = processStep2(step1);
  console.log('After step2:', step2); // Check here

  const step3 = processStep3(step2);
  console.log('After step3:', step3); // Check here

  return step3;
}
// Find where output diverges from expected
```

### Rubber Duck Debugging
1. Explain the code line by line out loud
2. Describe what SHOULD happen
3. Describe what ACTUALLY happens
4. The discrepancy reveals the bug

### Git Bisect
```bash
# Find the commit that introduced the bug
git bisect start
git bisect bad              # Current commit has bug
git bisect good abc123      # Known good commit
# Git will checkout commits for you to test
git bisect good/bad         # Mark each commit
# Eventually reveals the bad commit
git bisect reset
```

## Bug Report Template

```markdown
## Bug Report: [Brief Description]

### Reproduction Steps
1. [Step 1]
2. [Step 2]
3. [Step 3]

### Expected Behavior
[What should happen]

### Actual Behavior
[What actually happens]

### Environment
- OS: [e.g., macOS 14.0]
- Node: [e.g., 20.10.0]
- Browser: [e.g., Chrome 120]

### Minimal Reproduction
\`\`\`typescript
// Minimal code that reproduces the issue
\`\`\`

### Investigation Notes
- [ ] Reproducible: Yes/No/Sometimes
- [ ] Isolated to: [file:line]
- [ ] Root cause: [description]

### Proposed Fix
[Description of fix]
```

## Common Bug Categories

| Category | Symptoms | Typical Cause |
|----------|----------|---------------|
| Off-by-one | Wrong count, index error | Loop bounds, array indexing |
| Race condition | Intermittent failures | Async timing, shared state |
| Null reference | "Cannot read property" | Missing null checks |
| Type coercion | Unexpected values | JS type quirks |
| State mutation | Stale/wrong data | Unintended mutation |

## Anti-Patterns

| Anti-Pattern | Problem | Better Approach |
|--------------|---------|-----------------|
| Guessing | Wastes time | Systematic process |
| Changing random things | Creates new bugs | Understand first |
| Fixing symptoms | Bug returns | Find root cause |
| No regression test | Bug returns | Always add test |

## Guidelines

- Reproduce BEFORE debugging
- One change at a time
- Always write a regression test
- Remove debug code before committing
- Document non-obvious fixes
