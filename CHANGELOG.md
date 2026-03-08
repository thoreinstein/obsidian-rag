# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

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

[1.0.0]: https://github.com/thoreinstein/obsidian-rag/releases/tag/v1.0.0
