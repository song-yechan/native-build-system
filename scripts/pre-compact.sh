#!/bin/bash
# Pre-Compact Script
# Saves important context before compaction

SESSION_DIR="${HOME}/.claude/sessions"
CURRENT_PROJECT=$(basename "$(pwd)")
COMPACT_FILE="${SESSION_DIR}/${CURRENT_PROJECT}-pre-compact.json"
TIMESTAMP=$(date -u +"%Y-%m-%dT%H:%M:%SZ")

mkdir -p "$SESSION_DIR"

# Capture current state
cat > "$COMPACT_FILE" << EOJSON
{
  "project": "${CURRENT_PROJECT}",
  "compacted_at": "${TIMESTAMP}",
  "git_branch": "$(git branch --show-current 2>/dev/null || echo 'none')",
  "recent_files": $(git diff --name-only HEAD~3 2>/dev/null | head -10 | jq -R -s -c 'split("\n") | map(select(length > 0))' || echo '[]'),
  "note": "Context compacted. Key information preserved."
}
EOJSON

echo "Pre-compact state saved to ${COMPACT_FILE}"
