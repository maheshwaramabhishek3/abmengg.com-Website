# Schemas and Validation

## Why schemas

- Typed `entry.data` everywhere the collection is queried.
- Build-time validation: bad frontmatter fails the build instead of breaking pages at runtime.
- Editor/type hints for content authors.

## Define with zod

```ts
import { defineCollection } from 'astro:content';
import { z } from 'astro/zod';      // canonical import (Astro 7); 'astro:content' z is deprecated

const posts = defineCollection({
  type: 'content',
  schema: z.object({
    title: z.string(),
    pubDate: z.coerce.date(),
    excerpt: z.string().optional(),
    draft: z.boolean().default(false),
    tags: z.array(z.string()).default([]),
  }),
});
```

## Common field rules

| Situation | Rule |
| --- | --- |
| Required title | `z.string()` |
| Optional field | `.optional()` |
| Default value | `.default(...)` |
| Date from string | `z.coerce.date()` |
| Enumerated values | `z.enum(['a', 'b'])` |
| Union (string or object) | `z.union([...])` or `z.discriminatedUnion` |
| Custom validation | `.refine(...)` / `.superRefine(...)` |

## Extending schemas

- `z.object(...).extend(...)` to reuse a base schema across collections.
- Image fields: use the content image helper so `astro:assets` processes images referenced in frontmatter (helper name/location is version-sensitive).
- Data collections (`type: 'data'`) use the same schema mechanism for JSON/YAML.

## Rules

1. Schema every collection that needs typed access — untyped collections forfeit validation.
2. Use `.default()` over optional for fields with a sensible fallback.
3. `.coerce.date()` for dates written as strings in frontmatter.
4. Keep schemas strict enough to catch typos (no `z.any()` for frontmatter).
5. When frontmatter grows a new required field, add it to the schema first — entries without it will fail loudly at build, which is intended.
