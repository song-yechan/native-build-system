# Phase 3: Planning

Create a detailed implementation plan before writing code.

## Objective

Break work into small, focused tasks (2-5 minutes each) with clear deliverables.

## Parallel Agent Execution

Launch these agents simultaneously:
1. **planner** - Creates step-by-step implementation plan
2. **architect** - Reviews architectural implications

## Planning Process

### 1. Analyze Requirements
Review the specification from Phase 1:
- Identify all components to create/modify
- Map dependencies between changes
- Identify risks and unknowns

### 2. Explore Codebase
```bash
# Find related files
grep -r "relatedPattern" --include="*.ts"

# Understand existing structure
ls -la src/

# Check existing tests
ls -la tests/
```

### 3. Create Task List
Each task should be:
- **Atomic**: Single purpose
- **Testable**: Clear success criteria
- **Small**: 2-5 minutes to complete
- **Ordered**: Dependencies respected

### Task Template
```markdown
### Task: [Name]
**File**: `path/to/file.ts`
**Action**: Create | Modify | Delete
**Description**: [What to do]
**Test**: [How to verify]
**Dependencies**: [Blocking tasks]
```

## Plan Structure

```markdown
# Implementation Plan: [Feature Name]

## Overview
[Brief description of what we're building]

## Phase 1: Foundation
**Goal**: [Phase objective]

### Task 1.1: [Name]
- File: `src/...`
- Action: Create interface
- Test: TypeScript compiles

### Task 1.2: [Name]
- File: `src/...`
- Action: Add test
- Test: Test fails (RED)

## Phase 2: Implementation
...

## Verification Gates
After each phase:
- [ ] All tests pass
- [ ] No type errors
- [ ] Coverage maintained

## Risks
- [Identified risk]: [Mitigation]
```

## Context Optimization

Monitor context window usage:
- If > 80%, consider compaction
- Break large plans into phases
- Focus on current phase details

## Transition to Phase 4

Plan is ready when:
- [ ] All tasks identified
- [ ] Dependencies mapped
- [ ] Tests planned (TDD)
- [ ] User has approved plan
