#!/bin/bash
# Session Start Script
# Loads previous session context for continuity

SESSION_DIR="${HOME}/.claude/sessions"
CURRENT_PROJECT=$(basename "$(pwd)")
SESSION_FILE="${SESSION_DIR}/${CURRENT_PROJECT}-latest.json"

# Create sessions directory if not exists
mkdir -p "$SESSION_DIR"

if [ -f "$SESSION_FILE" ]; then
    echo "=== Previous Session Context ==="
    
    # Extract and display key information
    if command -v jq &> /dev/null; then
        echo "Project: $(jq -r '.project // "unknown"' "$SESSION_FILE")"
        echo "Last Active: $(jq -r '.timestamp // "unknown"' "$SESSION_FILE")"
        echo "Phase: $(jq -r '.workflow_phase // "unknown"' "$SESSION_FILE")"
        echo ""
        echo "Pending Tasks:"
        jq -r '.todos[]? | select(.status == "pending") | "  - " + .content' "$SESSION_FILE" 2>/dev/null
        echo ""
        echo "Last Working On:"
        jq -r '.last_context // "No context saved"' "$SESSION_FILE"
    else
        echo "Install jq for better session display"
        cat "$SESSION_FILE"
    fi
    
    echo "================================"
else
    echo "No previous session found for ${CURRENT_PROJECT}"
    echo "Starting fresh session..."
fi
