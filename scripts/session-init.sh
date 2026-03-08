#!/usr/bin/env bash
# SessionStart hook: report vault status to the session context.

CONFIG_FILE="$HOME/.obsidian-rag.config.json"
VAULT_PATH="${OBSIDIAN_VAULT_PATH:-}"

# Try config file if env var not set
if [ -z "$VAULT_PATH" ] && [ -f "$CONFIG_FILE" ]; then
    VAULT_PATH=$(python3 -c "import json,sys; print(json.load(open('$CONFIG_FILE')).get('vault_path',''))" 2>/dev/null || true)
fi

PLUGIN_ROOT="$(cd "$(dirname "$0")/.." && pwd)"

if [ -n "$VAULT_PATH" ] && [ -d "$VAULT_PATH" ]; then
    NOTE_COUNT=$(find "$VAULT_PATH" -name '*.md' -type f 2>/dev/null | wc -l | tr -d ' ')
    echo "Obsidian vault connected: $VAULT_PATH ($NOTE_COUNT notes)"

    # Run incremental reindex to catch edits made outside MCP tools
    if INDEX_OUTPUT=$(node "$PLUGIN_ROOT/dist/index.js" obsidian_rag_index 2>&1); then
        if echo "$INDEX_OUTPUT" | grep -q '"chunks":0'; then
            echo "RAG index up to date"
        elif echo "$INDEX_OUTPUT" | grep -q '"chunks"'; then
            CHUNKS=$(echo "$INDEX_OUTPUT" | grep -o '"chunks":[0-9]*' | grep -o '[0-9]*')
            echo "RAG index updated: $CHUNKS chunks indexed"
        else
            echo "RAG index check completed"
        fi
    else
        echo "RAG index refresh failed"
    fi
else
    echo "Obsidian vault not configured. Use /vault to set your vault path."
fi
