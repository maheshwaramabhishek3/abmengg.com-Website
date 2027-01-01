---
name: astro-content
description: Work with content in Astro — Markdown, MDX, content collections, the content layer, loaders, and schemas. Use when building content-driven pages, defining collection schemas, querying collections with getCollection or getEntry, rendering Markdown/MDX, adding loaders, or migrating between content APIs.
license: Apache-2.0
compatibility: Astro 7.x projects. Content APIs changed significantly across majors (content layer, config location, rendering API); verify against the installed version.
metadata:
  framework: astro
  framework-version: "7.x"
  category: content
  maturity: L3
  source: official-astro-docs
  source-url: https://docs.astro.build/
  related-skills: astro-routing, astro-core, astro-cms, astro-docs-research, astro-version-awareness
---

# Astro Content

## Purpose

Build content-driven pages with Astro's content system: authoring in Markdown/MDX, typed collections with schemas, querying at build or request time, and the content layer for loaders and external sources.

## When to Use

Activate when the task involves:

- Markdown or MDX pages and components
- content collections: defining, querying, rendering
- schemas and validation for frontmatter
- the content layer: glob loader, custom loaders, caching
- content-driven `getStaticPaths`
- data collections (JSON/YAML)
- migrating between content APIs (older config location vs newer)

## When Not to Use

Do not use this skill for:

- routing and `getStaticPaths` mechanics — see `astro-routing`
- external CMS integration — see `astro-cms`
- database-backed content — see `astro-database`
- component/template syntax — see `astro-core`

## Core Workflow

1. Determine the content source: repo-authored files (collections/content layer) vs external system (CMS/database).
2. Choose the mechanism: content collections (files) or content layer with loaders (files, remote, custom).
3. Define a schema per collection — typed frontmatter validated at build.
4. Author/load entries; query with `getCollection`/`getEntry`.
5. Render entries to pages (`getStaticPaths` + render) or components.
6. Handle images/links inside content (see `astro-assets`).
7. Verify: build validates schemas, pages render, types flow to templates.

## Decision Rules

- **Collections for repo-authored content** (blog posts, docs, products defined in files).
- **Content layer for flexibility:** glob any directory, load remote data, custom loaders; collections are the older, file-based shape — the layer supersedes them for new work (verify the installed version's defaults).
- **Schemas are mandatory for typed access.** Un-schemaed collections lose validation and typing.
- **Frontmatter stays serializable** — strings, numbers, dates, arrays, nested objects; no functions.
- **Render at build time when content is static** (`astro-routing`); load at request time only for volatile content.
- **MDX only when you need components inside content.** Plain Markdown covers most cases with less machinery.
- **Images in content:** use the schema's image helpers or imports so `astro:assets` processes them.

## Native Astro APIs

- `getCollection`, `getEntry`, `getEntries`, `getStaticPaths` integration
- `defineCollection`, `z` (zod) schemas, `type: 'content' | 'data'`
- `render()` / `<Content />` and the newer `glob()` rendering API — version-sensitive
- content layer: `loader`, glob loader, custom loaders, cache, watch mode
- Markdown/MDX config: `markdown` in `astro.config.*`, `@astrojs/mdx`
- `astro:content` types (`CollectionEntry`)

## Common Patterns

- **Blog:** `posts` collection + `src/pages/blog/[slug].astro` with `getStaticPaths`.
- **Docs tree:** nested collection entries + sidebar generated from queries.
- **Data files:** `type: 'data'` collection for JSON/YAML config-like content.
- **Remote content:** content layer custom loader pulling from an API with caching.
- **MDX components:** `components` prop or globals to use components inside MDX.

## Anti-Patterns

- Importing content files directly instead of querying the collection (bypasses schema/typing).
- No schema on collections that need typed frontmatter.
- Re-fetching external content per request when a loader with caching suffices.
- Mixing collection APIs from different majors (render vs glob, config locations) in one codebase.
- Using MDX for plain prose.
- Storing non-serializable data in frontmatter.

## Edge Cases

- **Schema mismatch:** entries failing validation fail the build — that is the feature; fix the entry or the schema.
- **Missing entries:** `getEntry` on a nonexistent slug — handle undefined explicitly.
- **Content ordering:** sort in queries; never rely on filesystem order.
- **Image references in frontmatter:** relative paths resolve relative to the entry — verify.
- **Large collections:** pagination or on-demand rendering for deep paths (`astro-routing`).
- **API migration:** render() → glob(), config relocation — see `references/content-layer.md` and `astro-migrations`.

## Version Notes

This is the most version-sensitive domain in Astro. Key changes across majors: content layer (newer) vs collections (older), config location (`src/content/config.ts` vs `src/content.config.ts`), rendering (`entry.render()` vs standalone `render(entry)` from `astro:content`), zod import (`astro/zod` vs `astro:content`).

**Astro 7 (verified on 7.2.0, Phase 8 test projects):** `src/content.config.ts` + content layer loaders; `render(entry)` from `astro:content`; `z` from `astro/zod`; entries identified by `id` (no `.slug`); `getStaticPaths` is scope-isolated from frontmatter variables (shared query modules are the pattern).

Always run `astro-version-awareness` first, then verify the specific API for the installed version via `astro-docs-research`.

## Verification

1. Type checking passes with collection types flowing into templates.
2. Build succeeds: all entries validate against schemas.
3. Content pages render with correct layout, images, and links.
4. Queries return expected entries; missing entries handled.
5. Content-layer caching behaves (no stale data, watch mode works).
6. The API used matches the installed Astro version (no deprecated calls).

## Related Skills

- `astro-routing` — content-driven routes and `getStaticPaths`.
- `astro-cms` — external content systems.
- `astro-assets` — images inside content.
- `astro-version-awareness` — which content API the project uses.
- `astro-migrations` — crossing content API changes.

## References

- `references/markdown-mdx.md` — Markdown/MDX behavior, config, components.
- `references/content-collections.md` — collections, querying, rendering (classic API).
- `references/content-layer.md` — the newer layer: loaders, cache, watch.
- `references/schema.md` — schemas and validation rules.
- `references/edge-cases.md` — ordering, missing entries, images, migration.
