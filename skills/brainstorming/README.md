# Brainstorming Skill

Interactive design refinement through systematic questioning.

## Purpose

Transform vague requirements into clear, actionable specifications through structured dialogue.

## Process

```
┌─────────────────────────────────────────────────────────────┐
│                    Brainstorming Flow                       │
│                                                             │
│   1. UNDERSTAND                                             │
│      └── What problem are we solving?                       │
│                                                             │
│   2. EXPLORE                                                │
│      └── What are the possible approaches?                  │
│                                                             │
│   3. CONSTRAIN                                              │
│      └── What are the limitations and requirements?         │
│                                                             │
│   4. REFINE                                                 │
│      └── What is the optimal solution?                      │
│                                                             │
│   5. VALIDATE                                               │
│      └── Does this solve the original problem?              │
└─────────────────────────────────────────────────────────────┘
```

## Question Categories

### 1. Problem Understanding
- What is the core problem you're trying to solve?
- Who are the users affected by this?
- What happens if we don't solve this?
- What does success look like?

### 2. Existing Context
- What solutions already exist?
- Why don't current solutions work?
- What constraints do we have (time, tech, team)?
- What similar problems have we solved before?

### 3. Technical Exploration
- What technologies could solve this?
- What are the trade-offs of each approach?
- What's the simplest solution that could work?
- What would make this easy to change later?

### 4. Scope Definition
- What is absolutely required (MVP)?
- What would be nice to have?
- What is explicitly out of scope?
- What are the acceptance criteria?

## Output Format

After brainstorming, produce a design document:

```markdown
## Design Document: [Feature Name]

### Problem Statement
[Clear description of what we're solving]

### Goals
- Primary: [Must achieve]
- Secondary: [Nice to have]

### Non-Goals
- [Explicitly out of scope]

### Proposed Solution
[High-level description]

### Alternatives Considered
| Option | Pros | Cons | Verdict |
|--------|------|------|---------|
| A | ... | ... | Rejected |
| B | ... | ... | Selected |

### Technical Approach
[More detailed technical description]

### Open Questions
- [ ] [Unresolved question 1]
- [ ] [Unresolved question 2]

### Success Criteria
- [ ] [Measurable criterion 1]
- [ ] [Measurable criterion 2]
```

## Guidelines

- Ask questions, don't assume
- Challenge assumptions respectfully
- Prefer simplicity over cleverness
- Document decisions and rationale
- Timebox brainstorming (15-30 min max)
