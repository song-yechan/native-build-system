#!/bin/bash
# Session End Script
# Saves session state for next session continuity

SESSION_DIR="${HOME}/.claude/sessions"
CURRENT_PROJECT=$(basename "$(pwd)")
SESSION_FILE="${SESSION_DIR}/${CURRENT_PROJECT}-latest.json"
TIMESTAMP=$(date -u +"%Y-%m-%dT%H:%M:%SZ")

# Create sessions directory if not exists
mkdir -p "$SESSION_DIR"

# Get git status
GIT_BRANCH=$(git branch --show-current 2>/dev/null || echo "none")
GIT_STATUS=$(git status --porcelain 2>/dev/null | wc -l | tr -d ' ')

# Create session state JSON
cat > "$SESSION_FILE" << EOJSON
{
  "project": "${CURRENT_PROJECT}",
  "timestamp": "${TIMESTAMP}",
  "git_branch": "${GIT_BRANCH}",
  "uncommitted_changes": ${GIT_STATUS},
  "working_directory": "$(pwd)",
  "workflow_phase": "unknown",
  "last_context": "Session ended. Review git status and pending work on next start.",
  "todos": []
}
EOJSON

echo "Session state saved to ${SESSION_FILE}"
