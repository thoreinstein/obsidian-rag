# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.2.1] - 2026-04-11

### Fixed

- LanceDB stale fragment error on incremental reindex — call `table.optimize()` after indexing to compact fragments and prevent missing data file references

### Changed

- Consolidated `.mcp.json` and `hooks/hooks.json` into `plugin.json` — eliminates conflicts when developing inside the plugin repo
- Plugin state (LanceDB, file hashes, config) now stored in `CLAUDE_PLUGIN_DATA` with fallback to `~/` for development
- Native dependencies auto-install on first session start via `SessionStart` hook
- Updated dependencies: @lancedb/lancedb 0.27, esbuild 0.28, TypeScript 6.0, sharp 0.34, vitest 4.1, @modelcontextprotocol/sdk 1.29

### Added

- CONTRIBUTING.md, CODE_OF_CONDUCT.md, SECURITY.md
- GitHub issue templates (bug report, feature request) and PR template
- Repository metadata in package.json (repository, homepage, bugs)
- Comprehensive README with full tool, skill, agent, and hook documentation

## [1.2.0] - 2026-04-07

### Added

- **Skills**: cross-linker, vault-lint, wiki-ingest, compound, moc-update, link-audit
- **Tools**: `obsidian_replace_in_note`, `obsidian_get_broken_links`
- **Hooks**: PreToolUse frontmatter validation (blocks missing fields), SessionStart incremental reindex
- Chunking module extracted from VaultIndexer for reuse
- `obsidian_replace_section` and `obsidian_insert_at_heading` tools
- Vitest test infrastructure and GitHub Actions CI
- MIT license and package metadata
- README

### Fixed

- Prototype pollution guard in `applyFrontmatterUpdate`
- Exit code propagation in `validate-frontmatter.sh`

### Changed

- `list_notes` now supports recursive subfolder listing
- Frontmatter batch operations via pure helper functions

## [1.0.0] - 2026-02-28

### Added

- MCP server exposing 16 tools for Obsidian vault interaction over stdio
- Local RAG pipeline with all-MiniLM-L6-v2 embeddings via `@xenova/transformers`
- LanceDB-backed vector store with incremental indexing and md5-based change detection
- Full vault CRUD: read, create, append, replace section, insert at heading, move/rename
- Daily note support with structured daily log appending
- Semantic search (`obsidian_rag_query`) and keyword search (`obsidian_search_notes`)
- Link graph traversal (outgoing links and backlinks)
- Frontmatter reading and updating
- One-shot CLI mode for hook scripts
- 7 skills: obsidian-companion, research, journal, index, vault, search, links
- 2 agents: researcher (deep vault research), librarian (vault organization)
- SessionStart hook for vault status reporting
- PostToolUse hook for automatic reindexing
- Configurable chunking via environment variables

[1.2.1]: https://github.com/thoreinstein/obsidian-rag/releases/tag/v1.2.1
[1.2.0]: https://github.com/thoreinstein/obsidian-rag/releases/tag/v1.2.0
[1.0.0]: https://github.com/thoreinstein/obsidian-rag/releases/tag/v1.0.0
