# Release Notes — v1.2.0

## Summary

Major expansion of vault management capabilities. Adds six new skills for vault-wide knowledge workflows (cross-linking, linting, ingestion, compounding, MOC updates, and link auditing), two new MCP tools, frontmatter validation hooks, and incremental reindexing on session start.

## New Features

### Skills
- **cross-linker** — discovers unlinked mentions of vault concepts and inserts wikilinks
- **vault-lint** — audits frontmatter compliance, provenance drift, stale content, and MOC coverage
- **wiki-ingest** — distills external sources into vault-native notes with deduplication and provenance tracking
- **compound** — promotes cross-project knowledge to the global Engineering/ folder
- **moc-update** — suggests MOC placements for new Engineering/ notes
- **link-audit** — audits vault link health: broken wikilinks, orphaned notes, semantic clusters

### Tools
- **obsidian_replace_in_note** — find-and-replace within a note's body
- **obsidian_get_broken_links** — detect broken wikilinks across the vault

### Hooks
- **PreToolUse frontmatter validation** — blocks note creation missing required frontmatter fields (type, project, status, tags, created)
- **SessionStart incremental reindex** — automatically reindexes changed notes on session start

## Bug Fixes

- Guard against prototype pollution in `applyFrontmatterUpdate`
- Propagate node exit code in `validate-frontmatter.sh` so the PreToolUse hook actually blocks

## Infrastructure

- Added vitest and test infrastructure
- GitHub Actions CI workflow (type-check, test, build)
- MIT license and package metadata
