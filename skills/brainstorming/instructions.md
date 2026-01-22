# Phase 1: Brainstorming

The first phase of the 7-stage development workflow. Focus on understanding requirements before writing any code.

## Objective

Refine specifications through dialogue. Never jump straight to coding.

## Process

### 1. Initial Discovery
Ask clarifying questions to understand:
- What problem are we solving?
- Who is the user?
- What does success look like?
- What are the constraints?

### 2. Requirements Gathering
```markdown
## Functional Requirements
- [ ] User can...
- [ ] System should...
- [ ] When X happens, Y should...

## Non-Functional Requirements
- Performance: Response time < Xms
- Scalability: Support X concurrent users
- Security: [Specific requirements]
```

### 3. Scope Definition
Clearly define:
- What IS in scope
- What is NOT in scope
- What is deferred for later

### 4. Acceptance Criteria
For each requirement, define:
```markdown
GIVEN [initial context]
WHEN [action occurs]
THEN [expected outcome]
```

## Questions to Ask

### Problem Space
- What triggered this request?
- How is this currently being done?
- What are the pain points?

### Solution Space
- Are there existing patterns we should follow?
- What are the technical constraints?
- What dependencies exist?

### Success Metrics
- How will we know this is successful?
- What should we measure?
- What are the acceptance tests?

## Output

A clear specification document that both human and AI can validate:

```markdown
## Feature: [Name]

### Summary
[1-2 sentence description]

### User Story
As a [user type], I want [goal] so that [benefit].

### Requirements
1. [Requirement with acceptance criteria]
2. [Requirement with acceptance criteria]

### Out of Scope
- [Explicitly excluded items]

### Open Questions
- [Any unresolved items]
```

## Transition to Phase 2

Only proceed when:
- [ ] All requirements are clear
- [ ] Acceptance criteria are defined
- [ ] Scope is agreed upon
- [ ] User has approved the specification
