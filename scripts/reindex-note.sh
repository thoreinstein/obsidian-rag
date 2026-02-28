#!/usr/bin/env bash
# PostToolUse hook: re-index the note that was just created/modified.
# Receives PostToolUse JSON on stdin; pipes it to the MCP server's --hook mode.

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PLUGIN_ROOT="$(dirname "$SCRIPT_DIR")"

node "$PLUGIN_ROOT/dist/index.js" obsidian_rag_index --hook </dev/stdin 2>/dev/null

exit 0
