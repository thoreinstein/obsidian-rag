# obsidian-rag

Claude Code plugin providing Obsidian vault integration with local RAG (Retrieval Augmented Generation).

## Architecture

- **MCP Server** (`src/index.ts`): Exposes 16 tools via the Model Context Protocol over stdio. Also supports one-shot CLI mode for hook scripts.
- **Embedder** (`src/rag/embedder.ts`): Local embedding via `@xenova/transformers` (all-MiniLM-L6-v2). Singleton pattern.
- **Vector Store** (`src/rag/store.ts`): LanceDB-backed vector store with incremental indexing and md5-based change detection.

## Build

```bash
npm install
npm run build
```

The build uses esbuild to bundle into `dist/index.js` (committed to the repo). Native dependencies (`@lancedb/lancedb`, `onnxruntime-node`, `sharp`) are externalized.

## Key Constraints

- **onnxruntime-node pinned to 1.14.0**: Required by `@xenova/transformers 2.17.x`. Do not upgrade.
- **Native deps externalized**: The esbuild bundle excludes `@lancedb/lancedb`, `onnxruntime-node`, and `sharp` — they load from `node_modules` at runtime.
- **sharp is required**: Transitive runtime dependency of `@xenova/transformers` (imported at top-level in `utils/image.js`). Must stay in `dependencies` since esbuild externalizes it.
- **Dependency placement is intentional**: Bundled deps (MCP SDK, transformers, glob, gray-matter, md5) are in `devDependencies` because esbuild bakes them into `dist/index.js`. Externalized native deps are in `dependencies` because they load from `node_modules` at runtime.
- **dist/ is committed**: The built artifact is checked in so the plugin works without a build step after clone + `npm install`.

## Data Paths

When running as an installed plugin, all state is stored in `${CLAUDE_PLUGIN_DATA}/` (persistent across plugin updates). Falls back to `~/` for development/CLI usage.

- Config: `.obsidian-rag.config.json`
- LanceDB: `.obsidian-rag-lancedb/`
- File hashes: `.obsidian-rag-file-hashes.json`

## Environment Variables

- `OBSIDIAN_VAULT_PATH`: Default vault path (overrides config file)
- `OBSIDIAN_RAG_MIN_CHUNK_CHARS`: Minimum chunk size (default 40)
- `OBSIDIAN_RAG_MAX_CHUNK_CHARS`: Maximum chunk size (default 1800)
- `OBSIDIAN_RAG_TARGET_CHUNK_CHARS`: Target chunk size for merging (default 700)
- `OBSIDIAN_RAG_EMBED_BATCH_SIZE`: Embedding batch size (default 48)

## Plugin Structure

```
.claude-plugin/plugin.json   # Plugin manifest (includes MCP server config and hooks)
skills/                      # 7 skills (obsidian-companion, research, journal, index, vault, search, links)
agents/                      # 2 agents (researcher, librarian)
scripts/                     # Hook shell scripts
```
