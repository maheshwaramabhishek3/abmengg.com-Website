# Content Edge Cases

## Ordering

- `getCollection` order is filename-based, not content-based. Sort explicitly: `posts.sort((a, b) => b.data.pubDate.valueOf() - a.data.pubDate.valueOf())`.
- Never rely on filesystem enumeration order for output.

## Missing entries

- `getEntry('posts', 'nonexistent')` returns `undefined` — check before `.data` access.
- `getStaticPaths` over a collection: entries deleted at authoring time simply stop generating pages; runtime code must still guard.

## Drafts and filtering

- Draft handling is convention, not magic: `draft: true` in the schema; filter in queries (`!entry.data.draft`).
- Decide one canonical filter (per-env or always) and apply it in every query and in `getStaticPaths` — divergent filters produce inconsistent sites.

## Images in content

- Relative image paths in frontmatter resolve relative to the entry file — verify per version.
- For processed images, use the schema image helper; raw string paths bypass `astro:assets`.
- Remote images in content: configure remote patterns or pass through deliberately.

## Large collections

- Thousands of entries × `getStaticPaths` = long builds. Paginate output routes or use on-demand rendering for deep paths (`astro-routing`, `astro-rendering`).
- Content layer caching amortizes remote loads across builds; watch invalidation when sources change.

## API migration hazards

- Mixed-version usage is the top source of content bugs:
  - config in `src/content/config.ts` vs `src/content.config.ts`
  - `entry.render()` vs `glob()`-based rendering
  - collection dirs vs glob loader
- Pick the installed version's API everywhere; migrate wholesale, never per-file (see `astro-migrations`).

## Special characters and IDs

- Filenames become IDs/slugs; spaces and non-ASCII names need explicit slug mapping — normalize slugs in queries (`slug` field or derived IDs).
- Duplicate IDs across files in one collection fail validation — rename files.

## Untrusted content

- Raw HTML passes through by default — sanitize for user-submitted content (`astro-security`).
- MDX executes components — never process untrusted MDX.
