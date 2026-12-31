---
name: astro-native-first
description: Enforce the native-Astro-first decision ladder before any dependency is added to an Astro project. Use when choosing libraries, when a feature seems to need a third-party package, when reviewing dependencies, or when an architecture decision is about to introduce React, a router, a fetch layer, or any new dependency.
license: Apache-2.0
compatibility: Astro 7.x projects. The ladder is version-independent; the API checks are not.
metadata:
  framework: astro
  framework-version: "7.x"
  category: architecture
  maturity: L2
  source: official-astro-docs
  source-url: https://docs.astro.build/
  related-skills: astro-architecture, astro-core, astro-docs-research, astro-version-awareness
---

# Astro Native First

## Purpose

This is the overriding architectural rule of the suite: before any dependency enters an Astro project, walk the native-first ladder. Every level of the ladder is checked before the next. The default answer is "native Astro" until proven otherwise.

## When to Use

Activate whenever the task involves:

- proposing or installing any npm package
- choosing between a library and a native mechanism
- React/Vue/Svelte for something that might be HTML/CSS
- a client-side router, fetch layer, state library, or utility belt
- reviewing an existing dependency list
- an architecture discussion where a dependency is on the table

## When Not to Use

Do not use this skill for:

- implementing a feature after the dependency decision is settled
- auditing (the ladder feeds `astro-audit`, which runs it systematically)
- non-Astro projects

## Core Workflow

```text
Problem
  ↓
Native Astro API?          → use it
  ↓ NO
Official Astro integration?  → use it
  ↓ NO
Vite capability?           → use it
  ↓ NO
Existing dependency?       → reuse it
  ↓ NO
Third-party dependency     → justify, document, add
```

## The Ladder

1. **Native Astro API.** File-based routing, `Astro.props`/slots, scoped styles, `class:list`, `set:html`, `Astro.glob`, content collections, content layer, actions, middleware, cookies, sessions, view transitions, `astro:assets` images, prefetch. If Astro does it, Astro does it.
2. **Official Astro integration.** `@astrojs/*` packages: React/Vue/Svelte/Solid/Preact/Lit, MDX, Tailwind, sitemap, partytown, compress, etc. Official integrations are maintained with Astro's release cycle.
3. **Vite capability.** Astro is built on Vite: environment variables, import aliases, CSS preprocessing, JSON imports, worker imports, HMR. Check Vite before a bundler-adjacent package.
4. **Existing dependency.** If the project already has a package that covers the need (same major version family), reuse it before adding a near-duplicate.
5. **Third-party dependency.** Only now consider a new package. It must clear the gates below.

## Gates for a third-party dependency

- It solves a problem none of the four ladder levels solve.
- It is actively maintained and compatible with the project's Astro/Node versions (`astro-version-awareness`).
- It does not duplicate a native API that exists but is merely unfamiliar — check `astro-docs-research` first.
- Its runtime cost (client JS, server bundle, build time) is acceptable for the feature it provides.
- Its license is compatible with the project.

## Decision Rules

- Static markup stays native HTML/CSS — no framework needed.
- Only interactive regions become islands; the framework choice is a separate decision (see UI framework skills).
- Client-side routers are almost never justified: Astro's file-based routing and view transitions cover multi-page apps; SPA behavior must be justified by a concrete requirement.
- Fetch layers (TanStack Query, SWR, axios) are for runtime data; build-time data uses collections/CMS/fetch-in-frontmatter.
- State libraries are for island-scale problems; shared state across islands is a design smell (see `astro-islands`).
- Secrets never go into `PUBLIC_*` variables regardless of the ladder outcome.

## Anti-Patterns

- Adding a package before checking native Astro APIs.
- Using React for static markup Astro renders natively.
- Installing a router when file-based routing works.
- Client-side fetching when server rendering suffices.
- Utility-belt packages when the standard library or one small function covers it.
- Adding a second package that overlaps an existing dependency's feature set.

## Edge Cases

- The native API exists but is version-gated (e.g. features introduced in a specific Astro major): check the project version; the ladder still holds — the native path is preferred once available.
- The official integration is deprecated or superseded: prefer the documented replacement, then the next ladder level.
- An integration brings an unwanted framework by default: configure it to scope where it applies.
- The "existing dependency" is abandoned: treat it as absent and walk the ladder from level 1 again.

## Verification

1. For every dependency in the project, record which ladder level it occupies and why.
2. Every native-level solution is implemented with native Astro APIs, not a wrapper library.
3. Every third-party dependency passes all five gates.
4. No `PUBLIC_*` variables contain secrets.
5. The dependency list is stable: no duplicate-feature packages.

## Related Skills

- `astro-architecture` — where the ladder's decisions land.
- `astro-docs-research` — confirming a native API exists before concluding the ladder.
- `astro-version-awareness` — compatibility checks for integrations and packages.
- `astro-audit` — systematic dependency auditing.
