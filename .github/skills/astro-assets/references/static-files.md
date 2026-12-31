# Static Files (public/)

## Semantics

- Everything in `public/` is copied verbatim to the output root.
- Files are referenced by absolute URL: `/favicon.svg`, `/robots.txt`.
- No processing: no hashing, no minification, no optimization, no imports.

## Typical contents

- `favicon.*`, `apple-touch-icon.png`, site manifests
- `robots.txt`, `sitemap.xml` (or generate via integration — see `astro-seo`)
- `og-image.*` / social cards (static ones)
- downloadable files (PDFs, zip archives)
- `.well-known/` files (verification tokens, security.txt)
- old-style assets that must keep exact names/paths

## Rules

1. Never import from `public/` — imports resolve from `src/`.
2. Never reference `src/` files by string path in markup — they are not served at source paths.
3. Keep names collision-free with built output (e.g. a `public/logo.png` alongside an imported `logo.png`).
4. `public/` assets are not optimized — an image in `public/` is served as-is; use `src/` + `<Image>` when optimization matters.
5. Respect `.gitignore`-style hygiene: no secrets, no generated files that the build regenerates.

## Edge cases

- **Base path:** if `base` is configured, `public/` files are served under the base path too; absolute references must include it (or use `import.meta.env.BASE_URL`).
- **Overrides:** a `public/` file can shadow generated output paths — verify no conflicts after build.
- **Trailing slashes:** static file URLs are exact; hosts may redirect `/favicon.svg` variants — test.
