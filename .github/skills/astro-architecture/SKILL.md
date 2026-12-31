---
name: astro-architecture
description: Translate requirements into an Astro architecture — rendering strategy, data flow, server needs, content architecture, islands, and deployment target. Use when designing a new Astro project or feature, choosing between static and server rendering, deciding where data is fetched, planning content collections, or reviewing an architecture for correctness.
license: Apache-2.0
compatibility: Astro 7.x projects. Version-sensitive behavior must be verified against official Astro docs.
metadata:
  framework: astro
  framework-version: "7.x"
  category: architecture
  maturity: L3
  source: official-astro-docs
  source-url: https://docs.astro.build/
  related-skills: astro-native-first, astro-rendering, astro-content, astro-server, astro-actions, astro-deployment
---

# Astro Architecture

## Purpose

Turn requirements into a concrete Astro architecture: which pages render how, where data comes from, what runs on the server, what content infrastructure is needed, and where the app deploys. The output of this skill is a design — implementation happens in the domain skills.

## When to Use

Activate when the task involves:

- designing a new Astro project or a major feature
- choosing static, server, or hybrid rendering
- deciding where and how data is fetched
- planning content architecture (collections, content layer, CMS, database)
- deciding what needs an island vs plain HTML
- choosing the deployment target and adapter
- reviewing an existing architecture for soundness

## When Not to Use

Do not use this skill for:

- implementing a specific mechanism (routing, actions, middleware) — use the domain skill
- auditing an existing project — use `astro-audit`
- checking whether a dependency is needed — use `astro-native-first`

## Core Workflow

1. Inventory the requirements: content types, dynamic data, user interaction, auth, personalization, update frequency, traffic, team skills.
2. Classify every route: static content, content-derived dynamic URLs, request-time dynamic pages, API-like endpoints, mutations.
3. Choose the rendering strategy per route (static by default; SSR/hybrid only where request-time data or interactivity demands it).
4. Decide data architecture: content collections/content layer vs CMS vs database; fetching at build vs request time.
5. Identify server needs: middleware, cookies/sessions, actions, endpoints.
6. Identify islands: interactive regions only — pick frameworks deliberately (see UI framework skills).
7. Choose the deployment target and adapter; confirm `output` mode matches.
8. Record the architecture decisions with rationale; verify version-sensitive choices (see `astro-version-awareness`).

## Decision Rules

- **Static first.** Pre-render everything that does not require per-request data. Content that changes rarely is built, not fetched.
- **Hybrid over global SSR.** Enable server rendering for the routes that need it, keep the rest static. Check the project's `output`/prerender configuration semantics for the target version.
- **Islands over whole-page frameworks.** If one section needs interaction, hydrate that section — not the page.
- **Build-time data by default.** Collection content and CMS content render at build; request-time data (auth, user state, search, personalization) renders on demand.
- **Mutations → Astro Actions** when the client is the caller; public HTTP APIs → endpoints; shared request logic → middleware.
- **Content-first sites → content collections/content layer.** Only introduce a CMS or database when content is authored outside the repo, needs auth workflows, or is too large/volatile for the repo.
- **Deployment target decides the adapter**, and the adapter constrains rendering (server rendering needs a runtime; static output needs none).

## Native Astro APIs

- Rendering: `output` config, `prerender`, adapters, server islands
- Content: content collections, content layer, loaders, schemas
- Server: `Astro.request`, middleware, cookies, sessions, actions, endpoints
- Client: islands, client directives, view transitions

## Common Patterns

- **Marketing/content site:** full static, content collections, zero islands or a few.
- **Documentation site:** static, content layer, client-side search island, view transitions.
- **Headless CMS site:** static with `getStaticPaths` per entry; CMS webhooks trigger rebuilds.
- **SaaS dashboard:** SSR/hybrid, middleware for auth, actions for mutations, database via adapter runtime.
- **E-commerce:** hybrid — catalog pages static, cart/checkout on demand, server islands for personalization.

## Anti-Patterns

- Global SSR for a mostly static site (wasted cost, lost edge caching).
- Hydrating entire pages for one interactive widget.
- Fetching data client-side when build-time rendering suffices.
- Building a database-backed architecture for repo-authored content.
- Choosing the adapter after the architecture instead of before (adapter constrains rendering).
- Introducing a UI framework before checking native Astro + HTML/CSS (see `astro-native-first`).

## Edge Cases

- A route needs request-time data but the site is statically deployed: consider static + client fetch only where acceptable, or move to hybrid.
- Content that changes hourly: content layer loaders or CMS caching instead of build-time only.
- Auth on static pages: middleware-based redirects on SSR routes; client-side guards elsewhere (weaker — flag it).
- Large catalogs: `getStaticPaths` limits, pagination, or on-demand rendering for deep paths.
- Version drift: `output`/`prerender` semantics changed across Astro versions — verify before locking the strategy.

## Verification

1. Every route is classified (static / on-demand / endpoint) and the classification matches the requirement.
2. The `output`/prerender configuration matches the chosen strategy for the project's Astro version.
3. Every interactive region has a hydration decision; every island has a reason.
4. Data sources are identified per route with fetch-time semantics (build vs request).
5. The deployment target and adapter are selected and compatible with the strategy.
6. Version-sensitive choices are marked and verified via `astro-docs-research`.
7. The design minimizes dependencies — no third-party package where native Astro suffices.

## Related Skills

- `astro-native-first` — run before proposing any dependency.
- `astro-rendering` — details of static/SSR/hybrid/server islands.
- `astro-content` — collections, content layer, schemas.
- `astro-server` — middleware, sessions, cookies, endpoints.
- `astro-actions` — typed server mutations.
- `astro-deployment` — adapters and targets.
