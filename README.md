# obsidian-rag

[![CI](https://github.com/thoreinstein/obsidian-rag/actions/workflows/ci.yml/badge.svg)](https://github.com/thoreinstein/obsidian-rag/actions/workflows/ci.yml)

Obsidian vault integration with local RAG capabilities for Claude Code.

## What it does

A [Claude Code](https://claude.com/claude-code) plugin that exposes your [Obsidian](https://obsidian.md) vault through 16 MCP tools. It provides full read/write access to your notes, semantic search powered by local embeddings (all-MiniLM-L6-v2), and a LanceDB-backed vector store — all running locally with no external API calls.

## Installation

### From the marketplace

In Claude Code, run:

```
/plugin marketplace add thoreinstein/claude-plugins
/plugin install obsidian-rag@thoreinstein-plugins
```

### Manual

```bash
git clone https://github.com/thoreinstein/obsidian-rag.git ~/.claude/plugins/obsidian-rag
cd ~/.claude/plugins/obsidian-rag
npm install
```

The built artifact (`dist/index.js`) is committed to the repo, so no build step is needed after install.

## Quick Start

1. **Set your vault path:**
   Use the `obsidian_set_vault` tool or set `OBSIDIAN_VAULT_PATH` in your environment.

2. **Build the index:**
   Run `/index` or call `obsidian_rag_index` to build the vector index.

3. **Query your vault:**
   Use `obsidian_rag_query` to ask semantic questions across your notes.

## Available Tools

| Goal | Tool |
|------|------|
| Read a specific note | `obsidian_read_note` |
| Find notes by keyword or filename | `obsidian_search_notes` |
| Answer a question across the vault | `obsidian_rag_query` |
| List files in a folder | `obsidian_list_notes` |
| Today's daily note | `obsidian_get_daily_note` |
| Create a new note | `obsidian_create_note` |
| Append to a note | `obsidian_append_note` |
| Log under a daily heading | `obsidian_append_daily_log` |
| Replace a section body | `obsidian_replace_section` |
| Insert under a heading | `obsidian_insert_at_heading` |
| Update frontmatter | `obsidian_update_frontmatter` |
| Move or rename | `obsidian_move_note` |
| Find who links to a note | `obsidian_get_backlinks` |
| Find outgoing links | `obsidian_get_links` |
| Build/rebuild the index | `obsidian_rag_index` |
| Set vault path | `obsidian_set_vault` |

## Skills & Agents

**Skills** (invoke with `/skill-name`):
- `obsidian-companion` — Tool selection and writing strategy guide
- `research` — Deep vault research with semantic search chaining
- `journal` — Daily note workflows
- `index` — Vector index management
- `vault` — Vault path configuration
- `search` — Keyword and filename search
- `links` — Note connection exploration

**Agents** (launched automatically when needed):
- `researcher` — Multi-step vault research with link traversal
- `librarian` — Vault organization and maintenance

## Configuration

### Environment Variables

| Variable | Default | Description |
|----------|---------|-------------|
| `OBSIDIAN_VAULT_PATH` | — | Default vault path (overrides config file) |
| `OBSIDIAN_RAG_MIN_CHUNK_CHARS` | `40` | Minimum chunk size |
| `OBSIDIAN_RAG_MAX_CHUNK_CHARS` | `1800` | Maximum chunk size |
| `OBSIDIAN_RAG_TARGET_CHUNK_CHARS` | `700` | Target chunk size for merging |
| `OBSIDIAN_RAG_EMBED_BATCH_SIZE` | `48` | Embedding batch size |

### Data Paths

| Path | Purpose |
|------|---------|
| `~/.obsidian-rag.config.json` | Configuration |
| `~/.obsidian-rag-lancedb/` | Vector store |
| `~/.obsidian-rag-file-hashes.json` | File change detection |

## Development

```bash
npm run build        # Bundle with esbuild
npm run type-check   # TypeScript type checking
npm test             # Run tests with vitest
```

**Notes:**
- `onnxruntime-node` is pinned to `1.14.0` (required by `@xenova/transformers 2.17.x`).
- `dist/index.js` is committed so the plugin works after `clone + npm install` with no build step.
- Native dependencies (`@lancedb/lancedb`, `onnxruntime-node`, `sharp`) are externalized from the esbuild bundle and load from `node_modules` at runtime.

## License

[MIT](LICENSE)
