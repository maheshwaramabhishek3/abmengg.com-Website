# Version Sources

Where to read each version from, in priority order.

## Astro version

1. `package.json` → `dependencies.astro` (declared range).
2. Lockfile (`pnpm-lock.yaml` / `package-lock.json` / `yarn.lock` / `bun.lock`) → resolved version.
3. `npx astro --version` → runtime truth.
4. `node_modules/astro/package.json` → resolved version when lockfile is unavailable.

## Adapter and integrations

1. `package.json` → `dependencies["@astrojs/*"]`.
2. Lockfile → resolved versions.
3. The integration's own `peerDependencies` → the Astro major range it supports.
4. `astro.config.*` → which integrations are actually loaded (installed ≠ configured).

## UI frameworks

- `package.json` → `react`, `vue`, `svelte`, `solid-js`, `preact`, `lit`, plus their `@types/*` peers.
- Framework versions matter for island rendering and client directive behavior.

## Node version

1. `.nvmrc` / `.node-version` / `engines.node` in `package.json`.
2. `node --version` at runtime.
3. CI config (`.github/workflows`, etc.) for the deployed Node version — may differ from local.

## Package manager

- Lockfile type decides it: `pnpm-lock.yaml` → pnpm, `package-lock.json` → npm, `yarn.lock` → yarn, `bun.lock`/`bun.lockb` → bun.
- `corepack` may pin the manager version via `packageManager` in `package.json`.

## Cross-checks

- `npm ls astro @astrojs/react` (or the equivalent for the active manager) shows the resolved dependency tree and duplicate/hoisting problems.
- Workspaces: run version checks from the app package directory, not the workspace root.
