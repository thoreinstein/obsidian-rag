# Release Notes — v1.2.1

## Summary

Bug fix and open-source readiness release. Fixes a LanceDB stale fragment error that broke incremental reindexing, consolidates plugin configuration to prevent development conflicts, moves plugin state to the persistent data directory, and adds auto-installation of native dependencies.

## Bug Fixes

- **LanceDB stale fragment error** — incremental reindex failed with "Not found" errors after a full reindex due to uncompacted data fragments. Now calls `table.optimize()` after both full and single-file indexing to compact fragments and clean up old manifest versions.

## Infrastructure

- **Plugin config consolidation** — `.mcp.json` and `hooks/hooks.json` moved inline into `plugin.json`. Eliminates a conflict where Claude Code misread these as project-level configs when developing inside the plugin repo, blocking the user's global MCP servers.
- **Persistent plugin data** — LanceDB, file hashes, and config now stored in `CLAUDE_PLUGIN_DATA` (persistent across plugin updates). Falls back to `~/` for development and CLI usage.
- **Auto dependency install** — native dependencies (`@lancedb/lancedb`, `onnxruntime-node`, `sharp`) are automatically installed on first session start via a `SessionStart` hook. No more manual `npm install` after plugin installation.
- **Dependency updates** — @lancedb/lancedb 0.23→0.27, esbuild 0.27→0.28, TypeScript 5.9→6.0, sharp 0.32→0.34, vitest 4.0→4.1, @modelcontextprotocol/sdk 1.27→1.29.

## Open Source Readiness

- Comprehensive README rewrite with full documentation of all tools, skills, agents, and hooks
- Added CONTRIBUTING.md, CODE_OF_CONDUCT.md, SECURITY.md
- Added GitHub issue templates (bug report, feature request) and PR template
- Added repository, homepage, and bugs metadata to package.json
