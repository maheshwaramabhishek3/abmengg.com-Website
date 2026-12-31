# Meta Tags

## The base head component

```astro
---
interface Props {
  title: string;
  description?: string;
  canonicalURL?: string;
  image?: string;
  noindex?: boolean;
  type?: string;
}
const { title, description = 'Default description', canonicalURL = new URL(Astro.url.pathname, Astro.site), image, noindex, type = 'website' } = Astro.props;
---
<title>{title}</title>
<meta name="description" content={description} />
<link rel="canonical" href={canonicalURL} />
{noindex && <meta name="robots" content="noindex, nofollow" />}

<meta property="og:title" content={title} />
<meta property="og:description" content={description} />
<meta property="og:type" content={type} />
<meta property="og:url" content={canonicalURL} />
{image && <meta property="og:image" content={image} />}
<meta name="twitter:card" content={image ? 'summary_large_image' : 'summary'} />
```

## Rules per tag

| Tag | Rule |
| --- | --- |
| `<title>` | unique per page; ≤ ~60 chars displays fully |
| `meta description` | unique, ≤ ~160 chars, actionable |
| `link canonical` | always present; self-referencing by default |
| `og:*` | absolute URLs; image ≥ 1200×630 for large cards |
| `robots` | `noindex` for drafts/thin pages; not for blocks |
| `lang` | set on `<html>` (see `astro-i18n`) |

## Canonical construction

- `new URL(Astro.url.pathname, Astro.site)` — needs `site` set in config.
- Trailing-slash shape must match the served URL (`astro-routing`).
- Query params: canonical to the clean URL unless the params define content (pagination, facets).

## Indexing control

- `noindex` (meta or header) beats robots.txt disallow for pages you still want crawled for link equity.
- Robots.txt: disallow non-content areas, reference the sitemap.
- Staging/preview: noindex by default.
