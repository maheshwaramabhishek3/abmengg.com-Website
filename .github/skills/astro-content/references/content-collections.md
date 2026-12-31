# Content Collections (classic API)

## Structure

```text
src/content/
├── config.ts          # or src/content.config.ts — location is version-sensitive
└── posts/
    ├── hello.md
    └── world.md
```

## Defining a collection

```ts
// src/content.config.ts   ← current location (older: src/content/config.ts)
import { defineCollection } from 'astro:content';
import { glob } from 'astro/loaders';        // content layer loader
import { z } from 'astro/zod';               // canonical zod import (Astro 7)

const posts = defineCollection({
  type: 'content',               // 'content' | 'data'
  schema: z.object({
    title: z.string(),
    pubDate: z.coerce.date(),
    draft: z.boolean().default(false),
    tags: z.array(z.string()).default([]),
  }),
});

export const collections = { posts };
```

- `z` from `astro:content` is deprecated in Astro 7 — import from `astro/zod`.
- `glob` loader base must point at the collection directory; entry `id` = path relative to the base (there is no `.slug` in the content layer).

## Querying

```astro
---
import { getCollection, getEntry } from 'astro:content';

const posts = await getCollection('posts');                       // all entries
const published = (await getCollection('posts')).filter((p) => !p.data.draft);
const one = await getEntry('posts', 'hello');                     // by slug
const related = await getEntries([ref1, ref2]);                   // by reference
---
```

- `getCollection` returns entries sorted by filename; sort explicitly in queries.
- `entry.data` is typed by the schema; `entry.id`/`entry.slug` identify the entry.
- For static pages: `getStaticPaths` over `getCollection` results (`astro-routing`).

## Rendering entries

```astro
---
import { getEntry, render } from 'astro:content';
const post = await getEntry('posts', 'hello');
const { Content } = await render(post);   // Astro 7 API
---
<Content />
```

- **Astro 7:** the standalone `render(entry)` function from `astro:content` is the API; the older `entry.render()` method throws a deprecation error pointing to it.
- `glob()` from `astro/loaders` is a content-layer LOADER, not a rendering API — do not use it to render entries.
- Rendering an MDX entry with the `components` prop maps HTML elements to components (verify the option name for the installed version).

## References between entries

- Schema fields can hold entry references (a `related` field pointing at other entries) — `getEntries` resolves them.
- Reference types differ between the classic and layer APIs; verify.

## Rules

1. Every entry must validate against its schema or the build fails.
2. `type: 'data'` collections hold JSON/YAML (no body); `type: 'content'` holds Markdown/MDX with bodies.
3. Query results are readonly — copy before transforming.
4. Keep queries near the data: frontmatter for pages, loaders/collections for shared content.
