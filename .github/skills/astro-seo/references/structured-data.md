# Structured Data

## When to use JSON-LD

Content types with structured meaning: articles/blog posts, products, FAQs, breadcrumbs, events, reviews, organizations. Rich results depend on correct, content-matching structured data — never fabricate it.

## Article pattern

```astro
---
import { getEntry } from 'astro:content';
const post = await getEntry('blog', Astro.params.slug);
const jsonLd = {
  '@context': 'https://schema.org',
  '@type': 'Article',
  headline: post.data.title,
  description: post.data.excerpt,
  datePublished: post.data.pubDate.toISOString(),
  author: { '@type': 'Person', name: post.data.author },
  mainEntityOfPage: new URL(Astro.url.pathname, Astro.site),
};
---
<script type="application/ld+json" set:html={JSON.stringify(jsonLd)} />
```

## Common types

| Page | Schema.org type |
| --- | --- |
| Blog post | `Article` / `BlogPosting` |
| Product | `Product` (+ `Offer`, `AggregateRating`) |
| FAQ | `FAQPage` (`mainEntity` Q&A array) |
| Breadcrumbs | `BreadcrumbList` |
| Event | `Event` |

## Rules

1. Structured data must match visible content exactly.
2. Dates: ISO 8601; use schema-typed collection fields (`astro-content`).
3. Absolute URLs everywhere in JSON-LD.
4. Validate with the Rich Results Test / schema validator before release.
5. `set:html` on JSON-LD is fine — it is generated, trusted data; never inject user input there.
