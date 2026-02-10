# Native Build System

A hybrid Claude Code configuration that combines the best practices from two leading Claude Code setups:

- **[obra/superpowers](https://github.com/obra/superpowers)** - Structured 7-stage development workflow
- **[affaan-m/everything-claude-code](https://github.com/affaan-m/everything-claude-code)** - Automation, hooks, and context optimization

## Why This Hybrid?

| Challenge | superpowers Solution | everything-claude-code Solution | Native Build System |
|-----------|---------------------|--------------------------------|---------------------|
| Unstructured development | 7-stage workflow | - | ✅ 7-stage workflow |
| Manual repetitive tasks | - | Hooks automation | ✅ Hooks automation |
| Context window bloat | - | Token optimization | ✅ Token optimization |
| Session continuity | - | Session persistence | ✅ Session persistence |
| Code quality | Verification gates | Code review agents | ✅ Both combined |
| TDD enforcement | TDD phase | TDD guide agent | ✅ Phase + Agent |

## Architecture

```
┌─────────────────────────────────────────────────────────────────┐
│                    NATIVE BUILD SYSTEM                          │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  ┌─── FROM SUPERPOWERS ───┐   ┌── FROM EVERYTHING-CLAUDE ──┐   │
│  │                        │   │                             │   │
│  │ • 7-stage workflow     │   │ • Hooks system              │   │
│  │ • Git Worktrees        │   │ • Session persistence       │   │
│  │ • Verification Gates   │   │ • Context optimization      │   │
│  │ • Question-first       │   │ • 9 specialized agents      │   │
│  │                        │   │ • MCP integration           │   │
│  └────────────────────────┘   └─────────────────────────────┘   │
│                                                                 │
│  ┌───────────────────── UNIFIED WORKFLOW ─────────────────────┐ │
│  │                                                             │ │
│  │  1. Brainstorming ──► Hook: SessionStart                   │ │
│  │  2. Git Worktrees ──► Agent: planner                       │ │
│  │  3. Planning ───────► Agents: architect + planner          │ │
│  │  4. Execution ──────► Agents: tdd-guide                    │ │
│  │  5. TDD Cycle ──────► Agents: build-error-resolver         │ │
│  │  6. Code Review ────► Agents: code-reviewer + security     │ │
│  │  7. Completion ─────► Hook: Stop (save state)              │ │
│  │                                                             │ │
│  └─────────────────────────────────────────────────────────────┘ │
└─────────────────────────────────────────────────────────────────┘
```

## Installation

### Quick Install

```bash
git clone https://github.com/YOUR_USERNAME/native-build-system.git
cd native-build-system
./scripts/install.sh
```

### Manual Install

```bash
# Create directories
mkdir -p ~/.claude/{agents,skills,hooks,scripts,sessions}

# Copy files
cp -r agents/* ~/.claude/agents/
cp -r skills/* ~/.claude/skills/
cp hooks/hooks.json ~/.claude/hooks/
cp scripts/*.sh ~/.claude/scripts/
cp rules/CLAUDE.md ~/.claude/CLAUDE.md

# Make scripts executable
chmod +x ~/.claude/scripts/*.sh
```

### Configure Hooks

Merge `hooks/hooks.json` into your `~/.claude/settings.json`:

```json
{
  "hooks": {
    // ... copy hooks from hooks/hooks.json
  }
}
```

## Directory Structure

```
~/.claude/
├── agents/              # 9 specialized agents
│   ├── planner.md       # Implementation planning
│   ├── architect.md     # System design
│   ├── code-reviewer.md # Code quality
│   ├── security-reviewer.md
│   ├── tdd-guide.md     # Test-driven development
│   ├── build-error-resolver.md
│   ├── e2e-runner.md    # Playwright E2E
│   ├── refactor-cleaner.md
│   └── doc-updater.md
├── skills/
│   ├── # ── 7-Stage Workflow ──
│   ├── brainstorming/        # Phase 1 (+ Phase 0 Clarity Check)
│   ├── git-worktrees/        # Phase 2
│   ├── planning/             # Phase 3
│   ├── execution/            # Phase 4
│   ├── tdd-cycle/            # Phase 5
│   ├── code-review/          # Phase 6
│   ├── completion/           # Phase 7
│   ├── # ── Clarification ──
│   ├── clarify-vague/        # Thinking partner for requirement clarification
│   ├── clarify-unknown/      # Strategy blind spot analysis (4-quadrant)
│   ├── clarify-metamedium/   # Content vs Form lens (Alan Kay)
│   ├── # ── Development ──
│   ├── writing-plans/        # Detailed implementation plans
│   ├── executing-plans/      # Batch execution with review checkpoints
│   ├── subagent-driven-development/  # Fresh subagent per task + 2-stage review
│   ├── dispatching-parallel-agents/  # Parallel agent coordination
│   ├── using-git-worktrees/  # Isolated workspace setup
│   ├── systematic-debugging/ # Root-cause analysis methodology
│   ├── test-driven-development/  # RED-GREEN-REFACTOR discipline
│   ├── tdd-workflow/         # Comprehensive TDD with E2E
│   ├── verification-before-completion/  # Evidence-based completion
│   ├── verification/         # Operational verification checklist
│   ├── finishing-a-development-branch/  # Merge/PR/cleanup options
│   ├── # ── Review & Quality ──
│   ├── requesting-code-review/   # Code review dispatch
│   ├── receiving-code-review/    # Review feedback handling
│   ├── writing-skills/       # Skill authoring guide
│   ├── using-superpowers/    # Skill discovery
│   └── security-review/      # Security checklist
├── hooks/
│   └── hooks.json       # Automation hooks
├── scripts/
│   ├── session-start.sh # Load context
│   ├── session-end.sh   # Save context
│   ├── pre-compact.sh   # Pre-compaction
│   └── install.sh       # Installer
├── sessions/            # Session state storage
└── CLAUDE.md            # Unified rules
```

## The 7-Stage Workflow

### Phase 1: Brainstorming
**Ask before you code.** Auto-detects vague requests and clarifies via hypothesis-driven questioning (Phase 0 Clarity Check) before designing. Uses `AskUserQuestion` with selectable options instead of open questions.

### Phase 2: Git Worktrees
**Isolated development.** Create feature branches with worktrees for safe experimentation. Required before `executing-plans` and `subagent-driven-development`.

### Phase 3: Planning
**Detailed task breakdown.** Small tasks (2-5 min), exact file paths, TDD approach.

### Phase 4: Execution
**Implement with agents.** Use tdd-guide for test-first development. Never start on main/master without explicit consent.

### Phase 5: TDD Cycle
**RED → GREEN → REFACTOR.** Ensure 80%+ coverage before proceeding.

### Phase 6: Code Review
**Parallel agent review.** code-reviewer + security-reviewer simultaneously.

### Phase 7: Completion
**Evidence-based verification.** Prove success with test output, then merge/PR.

## Clarification Skills

Three lenses for clarity, usable standalone or integrated with the workflow:

| Skill | Purpose | Trigger Examples |
|-------|---------|------------------|
| `clarify-vague` | Thinking partner for ambiguous requirements | "요구사항 정리", "spec this out", "뭘 원하는 건지" |
| `clarify-unknown` | Strategy blind spot analysis (Known/Unknown 4-quadrant) | "뭘 놓치고 있지", "전략 점검", "blind spots" |
| `clarify-metamedium` | Content vs Form perspective shift (Alan Kay) | "같은 방식이 안 먹혀", "다른 방법 없을까" |

**Integration with Brainstorming:** When brainstorming detects a vague request, it automatically applies the `clarify-vague` protocol before entering the design phase. `clarify-vague` can also be used standalone as a pure thinking partner without entering the design pipeline.

## Agents

| Agent | Model | Trigger |
|-------|-------|---------|
| `planner` | opus | Complex features |
| `architect` | opus | Architectural decisions |
| `tdd-guide` | sonnet | New features, bugs |
| `code-reviewer` | sonnet | After code changes |
| `security-reviewer` | sonnet | Before commits |
| `build-error-resolver` | haiku | Build failures |
| `e2e-runner` | sonnet | Critical user flows |
| `refactor-cleaner` | sonnet | Maintenance |
| `doc-updater` | haiku | After changes |

## Hooks

| Hook | Trigger | Action |
|------|---------|--------|
| `SessionStart` | New session | Load previous context |
| `PreToolUse` | Long commands | Suggest tmux |
| `PreToolUse` | git push | Pause for review |
| `PostToolUse` | Edit TS/JS | Prettier + TSC |
| `PostToolUse` | Any edit | console.log warning |
| `PreCompact` | Compaction | Save state |
| `Stop` | Session end | Save state, audit |

## Context Optimization

| Recommendation | Value |
|----------------|-------|
| Max active MCP tools | ≤80 |
| MCPs per project | ≤10 |
| Context warning | 80% |

## Comparison with Source Projects

### vs. superpowers

| Feature | superpowers | Native Build System |
|---------|-------------|---------------------|
| 7-stage workflow | ✅ | ✅ |
| Git worktrees | ✅ | ✅ |
| Verification gates | ✅ | ✅ |
| Hooks automation | ❌ | ✅ |
| Session persistence | ❌ | ✅ |
| Context optimization | ❌ | ✅ |

### vs. everything-claude-code

| Feature | everything-claude-code | Native Build System |
|---------|------------------------|---------------------|
| Hooks system | ✅ | ✅ |
| 9 agents | ✅ | ✅ |
| Session persistence | ✅ | ✅ |
| Context optimization | ✅ | ✅ |
| Structured workflow | ❌ | ✅ |
| Git worktrees | ❌ | ✅ |
| Phase-based development | ❌ | ✅ |

## Credits

This project is a synthesis of:

- **[obra/superpowers](https://github.com/obra/superpowers)** by Jesse Vincent
  - 7-stage development workflow
  - Git worktrees integration
  - Verification-before-completion philosophy
  - "Ask before you code" approach

- **[affaan-m/everything-claude-code](https://github.com/affaan-m/everything-claude-code)** by Affaan
  - Hooks automation system
  - Session persistence scripts
  - Context window optimization strategies
  - 9 specialized agent definitions
  - MCP integration patterns

- **[team-attention/plugins-for-claude-natives](https://github.com/team-attention/plugins-for-claude-natives)** by Team Attention
  - Clarification skills (vague, unknown, metamedium)
  - Hypothesis-driven questioning methodology
  - Known/Unknown 4-quadrant framework
  - Alan Kay's metamedium concept application

## License

MIT License - See [LICENSE](LICENSE) for details.

## Contributing

Contributions welcome! Please:
1. Fork the repository
2. Create a feature branch
3. Follow the 7-stage workflow
4. Submit a PR with comprehensive description
