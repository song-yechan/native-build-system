#!/bin/bash
# Native Build System Installation Script
# Installs the hybrid Claude Code configuration

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(dirname "$SCRIPT_DIR")"
CLAUDE_DIR="${HOME}/.claude"

echo "=== Native Build System Installer ==="
echo ""

# Create .claude directory structure
echo "Creating directory structure..."
mkdir -p "$CLAUDE_DIR"/{agents,skills,hooks,scripts,sessions}

# Copy agents
echo "Installing agents..."
cp -r "$REPO_DIR/agents/"* "$CLAUDE_DIR/agents/"

# Copy skills
echo "Installing skills..."
cp -r "$REPO_DIR/skills/"* "$CLAUDE_DIR/skills/"

# Copy hooks
echo "Installing hooks..."
cp "$REPO_DIR/hooks/hooks.json" "$CLAUDE_DIR/hooks/"

# Copy scripts
echo "Installing scripts..."
cp "$REPO_DIR/scripts/"*.sh "$CLAUDE_DIR/scripts/"
chmod +x "$CLAUDE_DIR/scripts/"*.sh

# Copy CLAUDE.md if not exists or ask to overwrite
if [ -f "$CLAUDE_DIR/CLAUDE.md" ]; then
    echo ""
    echo "CLAUDE.md already exists at $CLAUDE_DIR/CLAUDE.md"
    read -p "Overwrite? (y/N): " overwrite
    if [ "$overwrite" = "y" ] || [ "$overwrite" = "Y" ]; then
        cp "$REPO_DIR/rules/CLAUDE.md" "$CLAUDE_DIR/CLAUDE.md"
        echo "CLAUDE.md overwritten"
    else
        echo "Keeping existing CLAUDE.md"
    fi
else
    cp "$REPO_DIR/rules/CLAUDE.md" "$CLAUDE_DIR/CLAUDE.md"
fi

echo ""
echo "=== Installation Complete ==="
echo ""
echo "Installed to: $CLAUDE_DIR"
echo ""
echo "Directory structure:"
echo "  ~/.claude/"
echo "  ├── agents/       (9 specialized agents)"
echo "  ├── skills/       (7-stage workflow)"
echo "  ├── hooks/        (automation hooks)"
echo "  ├── scripts/      (session persistence)"
echo "  ├── sessions/     (session state storage)"
echo "  └── CLAUDE.md     (unified rules)"
echo ""
echo "Next steps:"
echo "1. Merge hooks/hooks.json into your settings.json"
echo "2. Review and customize CLAUDE.md as needed"
echo "3. Start a new Claude Code session"
echo ""
