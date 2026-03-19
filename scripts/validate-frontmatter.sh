#!/usr/bin/env bash
# PreToolUse hook: validate frontmatter fields against vault schema.
# Schema file: {vault}/.obsidian-rag-schema.json
# Non-blocking: always exits 0 (warns but does not block).

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PLUGIN_ROOT="$(dirname "$SCRIPT_DIR")"

node "$PLUGIN_ROOT/dist/index.js" validate_frontmatter --hook </dev/stdin 2>/dev/null

exit 0
