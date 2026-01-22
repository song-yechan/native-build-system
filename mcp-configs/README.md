# MCP Server Configurations

Model Context Protocol (MCP) servers extend Claude Code's capabilities.

## Available Configurations

| Server | Purpose | Required Env Vars |
|--------|---------|-------------------|
| `github` | GitHub issues, PRs, repos | `GITHUB_TOKEN` |
| `filesystem` | Safe file access | None |
| `postgres` | Database queries | `DATABASE_URL` |
| `fetch` | HTTP requests | None |
| `memory` | Persistent memory | None |

## Installation

1. Copy desired servers to your `~/.claude.json`:

```json
{
  "mcpServers": {
    "github": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-github"],
      "env": {
        "GITHUB_PERSONAL_ACCESS_TOKEN": "your-token-here"
      }
    }
  }
}
```

2. Set required environment variables:

```bash
# In your shell profile (~/.zshrc or ~/.bashrc)
export GITHUB_TOKEN="ghp_xxxxxxxxxxxx"
export DATABASE_URL="postgresql://user:pass@localhost:5432/db"
```

3. Restart Claude Code

## Context Window Warning

**IMPORTANT:** Each MCP server consumes context window tokens.

- Default context: 200k tokens
- With many MCPs: Can drop to ~70k tokens

**Recommendations:**
- Only enable MCPs you actively use
- Disable unused MCPs to preserve context
- Monitor context usage with `/usage` command

## Creating Custom MCP Servers

See: https://modelcontextprotocol.io/docs/server

Basic structure:
```typescript
import { Server } from '@modelcontextprotocol/sdk/server';

const server = new Server({
  name: 'my-server',
  version: '1.0.0',
});

server.setRequestHandler('tools/list', async () => ({
  tools: [
    {
      name: 'my_tool',
      description: 'What this tool does',
      inputSchema: { type: 'object', properties: {} }
    }
  ]
}));
```
