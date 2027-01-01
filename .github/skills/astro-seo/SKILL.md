---
name: astro-seo
description: Optimize Astro sites for search engines — meta tags, structured data, canonical URLs, sitemaps, and indexing control. Use when improving page titles and descriptions, adding Open Graph or JSON-LD, configuring canonicals and robots, generating sitemaps, or auditing SEO.
license: Apache-2.0
compatibility: Astro 7.x projects. Sitemap integration options are version-sensitive.
metadata:
  framework: astro
  framework-version: "7.x"
  category: quality
  maturity: L3
  source: official-astro-docs
  source-url: https://docs.astro.build/
  related-skills: astro-routing, astro-i18n, astro-content, astro-assets, astro-verification
---

# Astro SEO

## Purpose

Make Astro sites findable and correctly indexed: per-page meta tags, structured data, canonical URLs, sitemaps, and indexing control — implemented natively in layouts and components.

## When to Use

Activate when the task involves:

- page titles, descriptions, canonical URLs
- Open Graph / Twitter cards, social previews
- structured data (JSON-LD) for rich results
- robots meta / headers, noindex decisions
- sitemap generation and submission
- multilingual SEO (with `astro-i18n`)

## When Not to Use

Do not use this skill for:

- route structure decisions — see `astro-routing`
- performance (which affects ranking) — see `astro-performance`
- localized SEO specifics — see `astro-i18n`

## Core Workflow

1. Build a base layout that renders SEO tags from `Astro.props` (title, description, canonical, OG).
2. Default sensible values; require per-page overrides where they matter (title, description).
3. Add canonical URLs (self-referencing) on every page — the versioned/paramed URL is the canonical one.
4. Add structured data where the content type warrants it (articles, products, FAQs, breadcrumbs).
5. Generate a sitemap (`@astrojs/sitemap` or manual).
6. Control indexing deliberately: `noindex` drafts, staging, and thin pages.
7. Verify with the search console / a crawler; check previews render.

## Decision Rules

- **One `<title>` and one canonical per page** — duplicates split ranking.
- **Canonical always present** — self-referencing for clean pages, explicit target for variants.
- **Description: unique, actionable, ≤ ~160 chars** — write for humans, check truncation.
- **OG tags for social shares** — image + title + description + url + type.
- **JSON-LD for rich results** — Article/Product/FAQ/BreadcrumbList etc.; only real, content-matching data.
- **noindex over blocking** for thin/draft pages — blocking in robots.txt prevents crawling (and discovery of canonicals).
- **Sitemap: current, complete, no drafts** — submit in Search Console; reference it in robots.txt.
- **i18n: hreflang + per-locale canonical** — see `astro-i18n`.

## Native Astro APIs

- layouts + `Astro.props` for structured meta rendering
- `Astro.url` for canonical construction
- `@astrojs/sitemap` integration
- `astro.config.*` `site` (required for absolute URLs/canonicals)
- `set:html` for JSON-LD (trusted, generated data only)

## Common Patterns

- **`BaseHead` component** rendering title/description/canonical/OG from props — used by every page layout.
- **Canonical helper:** `new URL(Astro.url.pathname, Astro.site)` for self-referencing canonicals.
- **Blog post JSON-LD** built from collection data (schema-typed fields — `astro-content`).
- **Dynamic OG images** generated at build (check current ecosystem options).
- **robots.txt** in `public/` or generated (sitemap reference, disallows).

## Anti-Patterns

- Duplicate/missing canonical tags.
- Identical titles/descriptions across pages (thin duplication).
- Blocking pages in robots.txt instead of `noindex` (loses link equity).
- JSON-LD that does not match page content (penalized).
- Sitemaps with drafts, pagination params, or missing locales.
- Client-side rendering of SEO-critical content (server-rendered HTML only).

## Edge Cases

- **`site` config missing** → relative canonical URLs; set `site` in `astro.config.*`.
- **Trailing slash variations** — canonical must match the served URL shape (`astro-routing` trailing slash config).
- **Pagination:** canonical to page 1 or self with prev/next; `noindex` deep pagination where appropriate.
- **AMP/legacy duplicates:** canonical to the preferred version.
- **Draft pages** in collections: filter before sitemap and rendering (`astro-content`).
- **OG image paths** — absolute URLs required for most scrapers.

For details read `references/meta-tags.md`, `references/structured-data.md`, `references/sitemaps.md`.

## Verification

1. Every page: single title, meta description, self-referencing canonical.
2. OG tags present with absolute URLs; preview renders (sharing debugger).
3. JSON-LD validates (validator) and matches content.
4. Sitemap exists, references the site, contains current pages only.
5. Drafts/staging are noindexed or excluded.
6. Search Console: no duplicate-without-canonical issues.
7. i18n pages carry correct hreflang sets (`astro-i18n`).

## Related Skills

- `astro-routing` — URL structure the canonicals describe.
- `astro-i18n` — multilingual SEO.
- `astro-content` — structured page data for meta/JSON-LD.
- `astro-assets` — OG images.
- `astro-verification` — proving output correctness.

## References

- `references/meta-tags.md` — title, description, canonical, OG, robots.
- `references/structured-data.md` — JSON-LD patterns.
- `references/sitemaps.md` — generation, filtering, submission.
