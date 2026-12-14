# Release Notes — v1.2.2

## Summary

Security release. Updates the `sharp` runtime dependency to a build with patched libvips/librsvg, and refreshes the dependency tree to clear open Dependabot advisories.

## Security

- **sharp 0.34.5 → 0.35.6**: fixes the high-severity libvips/librsvg advisories (GHSA-f88m-g3jw-g9cj, CVE-2026-33327, CVE-2026-33328, CVE-2026-35590, CVE-2026-35591, and the librsvg CVE-2026-96889 advisory). An npm `overrides` entry forces `@xenova/transformers` onto the same patched version.
- **Dev/bundled dependencies**: lockfile regenerated so `@modelcontextprotocol/sdk` (1.32.2), `hono`, `@hono/node-server`, `vite`, `vitest`, `fast-uri`, `cross-spawn`, `proxy-addr`, `postcss`, `js-yaml`, `glob`/`minimatch`, and other transitive packages resolve to patched versions. `dist/index.js` rebuilt.

## Upgrading

Existing installs pick this up automatically: the `SessionStart` hook detects the changed `package.json` and reinstalls native dependencies in the plugin data directory.

## Known Issues

- `protobufjs@6`, pulled in by `@xenova/transformers` → `onnxruntime-web` → `onnx-proto`, is still flagged by `npm audit`. It is not part of the shipped bundle. Clearing it requires migrating to `@huggingface/transformers` v3, which is out of scope for this patch release.
