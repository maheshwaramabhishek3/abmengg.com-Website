# Content Layer (newer API)

## What it is

The content layer generalizes content sources: collections no longer have to live in `src/content/` with a fixed structure. A `loader` defines how entries are produced — from the filesystem (glob loader), a remote API, a database, or custom code — with caching and watch support.

## Loader-driven collections

```ts
// src/content.config.ts  ← current location (older: src/content/config.ts)
import { defineCollection } from 'astro:content';
import { glob, file } from 'astro/loaders';
import { z } from 'astro/zod';        // canonical zod import (Astro 7)

const docs = defineCollection({
  loader: glob({ pattern: '**/*.md', base: './src/docs' }),
  schema: z.object({
    title: z.string(),
    order: z.number().default(0),
  }),
});

const releases = defineCollection({
  loader: file('src/data/releases.json'),   // JSON/CSV data loader
  schema: z.object({ version: z.string() }),
});

export const collections = { docs, releases };
```

## Built-in loaders

| Loader | Source |
| --- | --- |
| `glob` | Markdown/MDX files by pattern |
| `file` | JSON or CSV data files |
| custom | anything: APIs, databases, generated content |

Custom loaders are functions returning entries; they can fetch remote data with `context` support for caching and incremental updates (verify the loader API signature for the installed version).

## Caching and watch

- The layer caches loaded entries (content layer cache) so builds do not re-fetch remote data every time.
- Dev watch mode reloads sources on change; remote loaders may refresh on their own cadence — verify.
- Cache invalidation on schema/config changes is handled by the framework — verify version behavior.

## Rendering

```astro
---
import { getEntry, render } from 'astro:content';
const post = await getEntry('docs', 'intro');
const { Content } = await render(post);   // Astro 7 API
---
<Content />
```

- **Astro 7:** the standalone `render(entry)` function from `astro:content`; `entry.render()` is deprecated and throws a pointer to it.
- Entry identity: `entry.id` = path relative to the loader base (no `.slug` in the content layer).
- Rest-route `getStaticPaths`: `{ params: {} }` for a `[...rest]` base path throws `GetStaticPathsExpectedParams` — use `{ params: { slug: undefined } }` and handle `undefined` explicitly.

## Migration from classic collections

1. Move config to the current location (`src/content.config.ts` — verify).
2. Replace directory-based collections with the `glob` loader (same entries, explicit base).
3. Replace `type: 'data'` collections with the `file` loader where applicable.
4. Update rendering calls to the current API.
5. Verify types: schema and entry typing should be unchanged in usage.

See `astro-migrations` for a full upgrade procedure; never mix APIs from different majors in one codebase.
