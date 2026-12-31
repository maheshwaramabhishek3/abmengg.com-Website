---
name: astro-version-awareness
description: Detect the exact versions in an Astro project — Astro, adapter, integrations, UI frameworks, Node, package manager — and prevent stale or version-incompatible API usage. Use when starting work on an existing project, before applying version-sensitive Astro APIs, when upgrading, when an integration may not match the Astro version, or when documentation examples conflict with the project.
license: Apache-2.0
compatibility: Astro 7.x projects and projects on older Astro versions being upgraded or diagnosed.
metadata:
  framework: astro
  framework-version: "7.x"
  category: meta
  maturity: L3
  source: official-astro-docs
  source-url: https://docs.astro.build/
  related-skills: astro-docs-research, astro-skill-authoring-standard, astro-migrations
---

# Astro Version Awareness

## Purpose

Establish the exact version matrix of a project before any version-sensitive work, and keep API usage aligned with the installed versions. Version drift is the most common source of "docs said X, but it fails" — this skill eliminates that class of error.

## When to Use

Activate when the task involves:

- starting work on an existing Astro project
- applying an API that changed across Astro majors (content config, actions, middleware, output/prerender, image service)
- upgrading Astro, an adapter, or an integration
- diagnosing failures caused by version mismatches
- deciding whether an example from docs or a blog applies to this project
- authoring or updating skills in this suite

## When Not to Use

Do not use this skill for:

- researching what a version's behavior is (that is `astro-docs-research`)
- the actual upgrade procedure (that is `astro-migrations`)

## Core Workflow

1. Read `package.json`: record `astro`, adapter (`@astrojs/*`), integrations, and UI framework versions.
2. Read the lockfile to confirm resolved versions (`npm`/`pnpm`/`yarn`/`bun` — match the lockfile type to the package manager).
3. Record the Node version (`node --version`) and package manager (`corepack`, `.nvmrc`, `engines`).
4. Check `astro.config.*` for `output`, integrations, and adapter wiring.
5. Determine which loaded APIs are version-sensitive (see below) and verify their behavior for the installed Astro version via `astro-docs-research`.
6. Check the official upgrade guide when the installed version differs from the suite target (Astro 7.x) — never infer behavior from older examples.
7. Record the version matrix in the task notes so later decisions reference it.

## Version-sensitive surfaces

These change across Astro majors — always verify for the installed version:

- content collection configuration location and content layer loaders
- Astro Actions (introduced in a recent major; API evolved)
- middleware and `onRequest` semantics
- `output` / `prerender` configuration and hybrid rendering
- image service configuration and `astro:assets` defaults
- client directives and hydration behavior
- view transitions and the experimental→stable history
- `astro check` and TypeScript integration behavior

## Decision Rules

- **The installed version wins.** If the project runs Astro 6 and the suite targets 7.x, use project-correct behavior; flag the mismatch.
- **Never infer from older examples.** A blog post for Astro 3 does not describe Astro 7 behavior.
- **Upgrade guides are the bridge.** When crossing majors, read the official upgrade guide before applying API changes.
- **Adapters and integrations must match the Astro major** — an integration built for an older major may silently misbehave or break the build; check its peer range.
- **Node version gates modern features** — server rendering features and build tooling may require a minimum Node; check `engines` and the docs.

## Common Patterns

- Version matrix as a comment block in the task notes: `astro 7.x · adapter 5.x · node 22 · pnpm`.
- `npx astro --version` and `npx astro check` as runtime ground truth when `package.json` is ambiguous.
- Lockfile consistency check: `package.json` ranges vs resolved lockfile versions.

## Anti-Patterns

- Applying current-docs behavior to an older project without checking the installed version.
- Upgrading an integration without checking adapter/peer compatibility.
- Trusting a blog example over the official docs for the installed version.
- Silently "fixing" a version mismatch by upgrading Astro mid-task (scope creep and risk — flag it instead).

## Edge Cases

- Multiple package managers in the team: use the lockfile present (`pnpm-lock.yaml`, `package-lock.json`, `yarn.lock`, `bun.lockb`/`bun.lock`) as the source of truth.
- Workspaces/monorepos: each package has its own `package.json`; the app package is the one that matters for Astro version.
- `astro` hoisted at the workspace root but used by an app package: check the resolved path (`npm ls astro`).
- An integration's peer range allows multiple Astro majors: prefer the behavior matching the installed major.

## Verification

1. The version matrix is recorded and accurate (package.json + lockfile + runtime command agreement).
2. Every version-sensitive API used in the task is verified for the installed Astro version.
3. No example or reference was applied without checking its target version.
4. Version mismatches are flagged in the task output, not silently adapted.

## Related Skills

- `astro-docs-research` — verifying behavior for a specific version.
- `astro-migrations` — crossing major versions deliberately.
- `astro-skill-authoring-standard` — version notes in skills.
- `astro-verification` — confirming version-sensitive behavior at runtime.

## References

- `references/version-sources.md` — where to read each version from, file by file.
