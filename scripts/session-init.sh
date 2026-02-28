#!/usr/bin/env bash
# SessionStart hook: report vault status to the session context.

CONFIG_FILE="$HOME/.obsidian-rag.config.json"
VAULT_PATH="${OBSIDIAN_VAULT_PATH:-}"

# Try config file if env var not set
if [ -z "$VAULT_PATH" ] && [ -f "$CONFIG_FILE" ]; then
    VAULT_PATH=$(python3 -c "import json,sys; print(json.load(open('$CONFIG_FILE')).get('vault_path',''))" 2>/dev/null || true)
fi

if [ -n "$VAULT_PATH" ] && [ -d "$VAULT_PATH" ]; then
    NOTE_COUNT=$(find "$VAULT_PATH" -name '*.md' -type f 2>/dev/null | wc -l | tr -d ' ')
    echo "Obsidian vault connected: $VAULT_PATH ($NOTE_COUNT notes)"
else
    echo "Obsidian vault not configured. Use /vault to set your vault path."
fi
