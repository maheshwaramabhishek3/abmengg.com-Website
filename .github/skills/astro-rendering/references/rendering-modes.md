# Rendering Modes

## The modes

| Mode | `output` | What renders | Adapter needed | Use for |
| --- | --- | --- | --- | --- |
| Static | `'static'` (default) | everything at build time | no | content sites, docs, marketing |
| Server | `'server'` | every route on demand (per-page `prerender = true` opts into build-time) | yes | apps with request-time data |
| Hybrid | `'hybrid'` | **removed in Astro 7** — see below | — | — |

## Version-sensitive semantics (critical)

The exact meaning of each mode has changed across Astro majors:

- **Astro 7 (verified on 7.2.0):** `output: 'hybrid'` no longer exists (config warning/error; removed from the schema). The mix is expressed per route: `output: 'static'` + `export const prerender = false` on the routes that render on demand, or `output: 'server'` + `export const prerender = true` on the routes that build. Both are honored (verified: `prerender = false` under static output produces an on-demand route served by the adapter; `prerender = true` under server output produces static files).
- Older versions: `output: 'server'` allowed per-page `prerender = true` (de-facto hybrid); some versions had an explicit `'hybrid'` value.
- Whether dynamic routes without `getStaticPaths` are a build error or fall back to on-demand rendering depends on mode and version.

**Rule: verify the installed version's documentation before committing to a mode's behavior.**

## Setting the mode

```js
// astro.config.mjs — Astro 7: static + per-route opt-out (or server + per-route opt-in)
export default defineConfig({
  output: 'static',   // 'static' | 'server'
  adapter: nodejs(),  // required for server output and for on-demand routes under static
});
```

## Per-route opt-out/in

```astro
---
// static output: this page renders on demand (Astro 7 pattern)
export const prerender = false;
---
```

```astro
---
// server output: this page is prerendered at build time (Astro 7 pattern)
export const prerender = true;
---
```

`getStaticPaths()` also implies prerendering for dynamic routes; a dynamic route without it renders on demand where the mode allows (verify).

## Adapter requirements

- `output: 'static'` — no adapter; output is plain files.
- `output: 'server'` / `'hybrid'` — adapter for the target runtime (Node, Vercel, Netlify, Cloudflare, Deno, etc.).
- The adapter decides: where on-demand code runs, streaming support, caching hooks, and available APIs.
- Adapter versions are tied to Astro majors — check peer compatibility (`astro-version-awareness`).

## How to choose

1. Everything build-time → `static`.
2. Everything request-time → `server`.
3. Mostly build-time with islands of request-time behavior:
   - per-route on-demand via `prerender = false` in `hybrid`, or
   - server islands when the request-time piece is a component, not a whole route.
