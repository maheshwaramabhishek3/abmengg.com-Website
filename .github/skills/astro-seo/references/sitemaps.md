# Sitemaps

## With @astrojs/sitemap

```bash
npx astro add sitemap
```

```js
// astro.config.mjs
export default defineConfig({
  site: 'https://example.com',   // required — sitemap needs absolute URLs
  integrations: [sitemap()],
});
```

- Generates `sitemap-index.xml` (+ per-page sitemaps for large sites) into the build output.
- Filters/`i18n` options are version-sensitive — verify the integration's current options.
- Customize included/excluded routes via integration options where supported.

## Manual sitemap

For full control (or no integration): generate `sitemap.xml` into `public/` at build from route knowledge:

```ts
// scripts/generate-sitemap.mjs — build step
const urls = [...];   // from content queries / route table
const xml = `<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
${urls.map((u) => `<url><loc>${u}</loc></url>`).join('\n')}
</urlset>`;
```

## Rules

1. `site` must be set; sitemap URLs are absolute.
2. Exclude drafts, noindexed pages, and technical pages (search, filters, auth).
3. Reference the sitemap in robots.txt:

```text
Sitemap: https://example.com/sitemap-index.xml
```

4. i18n: include all locales with alternates (`astro-i18n`).
5. Submit in Search Console; keep it current with every release.
6. Verify the sitemap URL list matches the built site (a stale sitemap is worse than none for discovery of new pages).
