---
name: brainstorming
description: "You MUST use this before any creative work - creating features, building components, adding functionality, or modifying behavior. Explores user intent, requirements and design before implementation. Automatically clarifies vague requests before designing."
---

# Brainstorming Ideas Into Designs

## Overview

Help turn ideas into fully formed designs and specs through natural collaborative dialogue.

Start by assessing clarity, then understand the current project context, ask questions one at a time to refine the idea. Once you understand what you're building, present the design in small sections (200-300 words), checking after each section whether it looks right so far.

## The Process

**Phase 0: Clarity Check (auto-invoked when request is vague):**

Before designing, assess whether the request is clear enough to proceed. If multiple plausible interpretations exist, key details are missing, or scope is unclear:

1. Record the original request verbatim
2. Identify top ambiguities (scope, behavior, interface, data, constraints, priority)
3. Use **AskUserQuestion** tool (never plain text) with hypotheses as options — each option is a testable interpretation of what the user means
4. Batch up to 4 related questions per call. Cap: 5-8 total questions
5. Present Before/After summary:
   - Before: original request verbatim
   - After: Goal, Scope, Constraints, Success Criteria
6. Then continue to "Understanding the idea"

If the request is already clear enough, skip directly to "Understanding the idea".

**Understanding the idea:**
- Check out the current project state first (files, docs, recent commits)
- Ask questions one at a time to refine the idea
- Prefer multiple choice questions when possible, but open-ended is fine too
- Only one question per message - if a topic needs more exploration, break it into multiple questions
- Focus on understanding: purpose, constraints, success criteria

**Exploring approaches:**
- Propose 2-3 different approaches with trade-offs
- Present options conversationally with your recommendation and reasoning
- Lead with your recommended option and explain why

**Presenting the design:**
- Once you believe you understand what you're building, present the design
- Break it into sections of 200-300 words
- Ask after each section whether it looks right so far
- Cover: architecture, components, data flow, error handling, testing
- Be ready to go back and clarify if something doesn't make sense

## After the Design

**Documentation:**
- Write the validated design to `docs/plans/YYYY-MM-DD-<topic>-design.md`
- Use elements-of-style:writing-clearly-and-concisely skill if available
- Commit the design document to git

**Implementation (if continuing):**
- Ask: "Ready to set up for implementation?"
- Use superpowers:using-git-worktrees to create isolated workspace
- Use superpowers:writing-plans to create detailed implementation plan

## Key Principles

- **Clarify before designing** - If the request is vague, resolve ambiguities first using Phase 0
- **Hypotheses, not open questions** - Present plausible interpretations as selectable options
- **One question at a time** - Don't overwhelm with multiple questions (except Phase 0 batching)
- **Multiple choice preferred** - Easier to answer than open-ended when possible
- **YAGNI ruthlessly** - Remove unnecessary features from all designs
- **Explore alternatives** - Always propose 2-3 approaches before settling
- **Incremental validation** - Present design in sections, validate each
- **Be flexible** - Go back and clarify when something doesn't make sense

## Related Skills

- **clarify-vague**: Standalone thinking partner for clarifying requirements without designing. Use when user wants to think through something, not build.
- **clarify-unknown**: Strategy blind spot analysis with Known/Unknown 4-quadrant framework.
- **clarify-metamedium**: Content vs Form lens for deciding whether to optimize content or change the medium itself.
