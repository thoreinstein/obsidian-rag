# Contributing

Thanks for your interest in contributing to obsidian-rag.

## Getting started

```bash
git clone https://github.com/thoreinstein/obsidian-rag.git
cd obsidian-rag
npm install
npm test
```

## Development workflow

1. Create a branch for your change
2. Make your changes in `src/`
3. Run `npm run type-check` and `npm test` to verify
4. Run `npm run build` to rebuild `dist/index.js`
5. Commit both source changes and the rebuilt `dist/index.js`
6. Open a pull request against `main`

## Key things to know

- **dist/ is committed** — always rebuild and include `dist/index.js` in your PR so the plugin works without a build step
- **onnxruntime-node is pinned to 1.14.0** — this is required by `@xenova/transformers 2.17.x` and must not be upgraded
- **Native deps are externalized** — `@lancedb/lancedb`, `onnxruntime-node`, and `sharp` are excluded from the esbuild bundle. They go in `dependencies`, not `devDependencies`
- **Bundled deps go in devDependencies** — esbuild bakes them into the bundle, so they don't need to be in `dependencies`

## Code style

- TypeScript strict mode
- No unnecessary abstractions — prefer simple, direct code
- Only add comments where the logic isn't self-evident
- Tests go in `test/` using vitest

## Commit messages

- Use imperative mood ("Add feature", not "Added feature")
- Keep the first line under 72 characters
- Focus on why, not what — the diff shows what changed

## Reporting bugs

Open an issue at https://github.com/thoreinstein/obsidian-rag/issues with:
- What you expected to happen
- What actually happened
- Steps to reproduce
- Your Node.js version and OS
