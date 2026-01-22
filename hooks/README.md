# Hooks System

Automated triggers that execute before/after tool usage or at session end.

## Hook Types

| Type | When | Use Case |
|------|------|----------|
| `PreToolUse` | Before tool executes | Validation, warnings, blocking |
| `PostToolUse` | After tool executes | Auto-format, checks, notifications |
| `Stop` | Session ends | Final audits, cleanup |

## Installation

Merge `hooks.json` content into your `~/.claude/settings.json`:

```json
{
  "hooks": {
    "PreToolUse": [...],
    "PostToolUse": [...],
    "Stop": [...]
  }
}
```

## Included Hooks

### PreToolUse

| Hook | Trigger | Action |
|------|---------|--------|
| tmux reminder | Long-running commands | Suggests tmux usage |
| doc blocker | Creating .md/.txt files | Blocks unnecessary docs |

### PostToolUse

| Hook | Trigger | Action |
|------|---------|--------|
| Prettier | Edit/Write JS/TS | Auto-formats code |
| console.log warning | Edit TS files | Warns about debug logs |
| PR notification | gh pr create | Reminds to check CI |

### Stop

| Hook | Trigger | Action |
|------|---------|--------|
| console.log audit | Session end | Scans modified files |

## Creating Custom Hooks

### Structure

```json
{
  "matcher": "ToolName",
  "hooks": [
    {
      "type": "command",
      "command": "your-shell-command",
      "description": "What this hook does"
    }
  ]
}
```

### Environment Variables

| Variable | Content |
|----------|---------|
| `CLAUDE_TOOL_INPUT` | JSON of tool parameters |
| `CLAUDE_TOOL_OUTPUT` | Tool result (PostToolUse only) |

### Example: Custom Security Check

```json
{
  "matcher": "Edit",
  "hooks": [
    {
      "type": "command",
      "command": "FILE=$(echo \"$CLAUDE_TOOL_INPUT\" | jq -r '.file_path'); if grep -qE '(password|secret|api_key)\\s*=' \"$FILE\" 2>/dev/null; then echo 'BLOCKED: Potential secret detected' && exit 1; fi",
      "description": "Blocks commits with potential secrets"
    }
  ]
}
```

## Best Practices

1. **Keep hooks fast** - They run synchronously
2. **Use `|| true`** - Prevent hook failures from blocking work
3. **Be specific** - Match only relevant tools
4. **Document** - Add clear descriptions
5. **Test locally** - Verify hooks work before deploying
