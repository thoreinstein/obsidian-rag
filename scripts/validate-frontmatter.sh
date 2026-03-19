#!/usr/bin/env bash
# PreToolUse hook: validate frontmatter fields against vault schema.
# Schema file: {vault}/.obsidian-rag-schema.json
# Blocking: exits 2 when required fields are missing, 0 otherwise.

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PLUGIN_ROOT="$(dirname "$SCRIPT_DIR")"

node "$PLUGIN_ROOT/dist/index.js" validate_frontmatter --hook </dev/stdin
exit $?
