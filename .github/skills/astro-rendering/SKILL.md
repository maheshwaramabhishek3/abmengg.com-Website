---
name: astro-rendering
description: Choose and implement Astro rendering modes — static, server, and hybrid — plus prerendering, on-demand rendering, and server islands. Use when deciding how a page or route renders, configuring output mode, adding an adapter, opting pages into static or on-demand rendering, or diagnosing static-vs-server behavior differences.
license: Apache-2.0
compatibility: Astro 7.x projects. Output mode semantics changed across majors; verify against the installed version.
metadata:
  framework: astro
  framework-version: "7.x"
  category: rendering
  maturity: L3
  source: official-astro-docs
  source-url: https://docs.astro.build/
  related-skills: astro-architecture, astro-routing, astro-deployment, astro-verification
---

# Astro Rendering

## Purpose

Select and implement the rendering strategy for an Astro site: fully static, fully server-rendered, or hybrid — and understand prerendering, on-demand rendering, and server islands well enough to place every route correctly.

## When to Use

Activate when the task involves:

- choosing between static, server, or hybrid output
- configuring `output` or per-route `prerender`
- adding or replacing an adapter
- deciding whether a route is built at build time or rendered on demand
- server islands (`server:load` components)
- diagnosing why a route renders differently in dev vs production
- caching on-demand responses

## When Not to Use

Do not use this skill for:

- routing mechanics (URLs, params, precedence) — see `astro-routing`
- island hydration on the client — see `astro-islands`
- architecture-level strategy selection — see `astro-architecture`
- deployment specifics — see `astro-deployment`

## Core Workflow

1. Classify each route: build-time content vs request-time content (see `astro-architecture`).
2. Choose the output mode: `static` (default) or `server`.
3. Install the adapter matching the deployment target when server rendering is used.
4. Set per-route `prerender` where mixed rendering applies (Astro 7: no `'hybrid'` output — `prerender = false` under static, `prerender = true` under server).
5. For static dynamic routes, provide `getStaticPaths()` (`astro-routing`).
6. For on-demand routes, resolve request-time data and handle caching per adapter.
7. Use server islands (`server:defer`) for request-time components embedded in otherwise static pages.
8. Verify: build output, preview, and the specific static/on-demand paths (`astro-verification`).

## Decision Rules

- **Static is the default and the preference.** Prerender everything that does not need per-request data.
- **Server rendering needs an adapter.** `output: 'server'` without an adapter fails the build.
- **Mixing is per-route, and the spelling is version-sensitive.** Astro 7 removed `output: 'hybrid'`: use `output: 'static'` + `prerender = false` (or `output: 'server'` + `prerender = true`). Verify the installed version's mode semantics (see `references/rendering-modes.md`).
- **Request-time data → on-demand rendering** (auth, personalization, search, user state). Build-time data → prerender.
- **Small interactive pieces → client islands** (`astro-islands`). Server-dependent interactive pieces → server islands (`server:defer` in Astro 7).
- **Adapter constrains everything.** Node, serverless, and edge runtimes differ in caching, streaming, and API surface — decide the target before locking the strategy.
- **Caching is the on-demand performance lever.** Static is cached everywhere by default; on-demand pages need deliberate caching (adapter/CDN) to approach static performance.

## Native Astro APIs

- `output: 'static' | 'server'` in `astro.config.*` (no `'hybrid'` in Astro 7)
- per-route `export const prerender = true | false`
- adapters: `@astrojs/node`, `@astrojs/vercel`, `@astrojs/netlify`, `@astrojs/cloudflare`, etc.
- `server:defer` directive for server islands (Astro 7; older versions: `server:load`)
- adapter-specific caching (e.g. on-demand response caching)

## Common Patterns

- **Marketing site:** static, no adapter, zero request-time code.
- **Blog with comments:** hybrid — content static, comment section on demand or a server island.
- **SaaS dashboard:** server output; adapter runtime; on-demand everywhere data is personal.
- **Docs with search:** static + client search island; on-demand only if search needs server indexing.
- **Paywalled/personalized widget on a static page:** server island (`server:defer`) — static page shell, on-demand island content.

## Anti-Patterns

- Global SSR for a mostly static site (cost, cache loss, complexity).
- Static output with request-time expectations (auth, personalization) — it silently fails or leaks.
- Forgetting the adapter: configuring `output: 'server'` and wondering why the build fails.
- Prerendering pages that need request-time data "because it built" — behavior differs at runtime.
- Treating dev-server behavior as production truth; dev renders many things on demand.

## Edge Cases

- **Dynamic routes in static mode** without `getStaticPaths` → build error (verify exact per-version error).
- **Hybrid semantics drift:** which pages default to prerendered, and whether `prerender = false` is required or optional, changed across majors.
- **On-demand + CDN caching:** stale personal data or missing cache headers; set cache rules deliberately.
- **Server islands with auth:** the island request carries its own cookies/headers — verify identity propagation.
- **Node vs edge:** Node-only imports (fs, process) crash edge runtimes; verify server code portability.

## Version Notes

`output`/`prerender` semantics are the most version-sensitive surface in Astro. **Astro 7 (verified on 7.2.0):** `output: 'hybrid'` is removed — mixes are expressed per route (`prerender = false` under static, `prerender = true` under server, both honored); server islands use `server:defer` (older: `server:load`, which silently inlines on Astro 7); prerendered pages bypass middleware at runtime under the Node standalone adapter. Always verify against the installed version before locking a strategy.

## Verification

1. Config matches the intended mode for the installed version.
2. Build succeeds with the adapter installed when server rendering is used.
3. Static routes exist as files; on-demand routes respond per request.
4. A route needing request-time data fails or misbehaves correctly under static output (it should not be static).
5. Server islands render and hydrate correctly in production output.
6. On-demand caching behaves as designed (no stale personal data, correct headers).
7. Version-sensitive semantics cross-checked against official docs.

## Related Skills

- `astro-architecture` — strategy selection before this skill's mechanics.
- `astro-routing` — params, `getStaticPaths`, 404 behavior per mode.
- `astro-deployment` — adapters and target runtimes.
- `astro-islands` — client-side hydration.
- `astro-verification` — proving static/on-demand behavior.

## References

- `references/rendering-modes.md` — static/server/hybrid semantics per version.
- `references/prerendering.md` — prerendering and on-demand rendering mechanics.
- `references/server-islands.md` — `server:load` islands, caching, use cases.
