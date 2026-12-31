---
name: astro-assets
description: Manage assets in Astro — images with astro:assets (Image, Picture, getImage, image services), fonts, and static files. Use when adding or optimizing images, choosing image formats and sizes, configuring image services or remote image patterns, self-hosting fonts, or deciding public/ vs imported assets.
license: Apache-2.0
compatibility: Astro 7.x projects. Image service and asset API details vary by version.
metadata:
  framework: astro
  framework-version: "7.x"
  category: assets
  maturity: L3
  source: official-astro-docs
  source-url: https://docs.astro.build/
  related-skills: astro-performance, astro-core, astro-security
---

# Astro Assets

## Purpose

Handle every asset in an Astro project correctly: images optimized and served at the right size/format, fonts loaded efficiently, static files placed where the build treats them right.

## When to Use

Activate when the task involves:

- adding or optimizing images
- `astro:assets`: `<Image>`, `<Picture>`, `getImage`
- choosing formats, sizes, or responsive image config (`widths`, `sizes`, `densities`)
- configuring the image service or remote image access
- fonts: self-hosting, `@fontsource`, loading strategy
- deciding between `public/` and `src/` for a file
- favicons, robots.txt, and other static files

## When Not to Use

Do not use this skill for:

- general performance auditing — see `astro-performance`
- third-party image CDNs or services configuration outside Astro — see `astro-integrations`
- SVG icon systems as components — see `astro-core` / framework skills

## Core Workflow

1. Classify the asset: build-processed (imported from `src/`) or copied verbatim (`public/`).
2. For images: import (or reference) and render with `<Image>`/`<Picture>`; provide `alt` always.
3. Configure optimization: widths/sizes for responsive, format/quality per use.
4. Set up the image service (default service or custom) and remote patterns if remote images are optimized.
5. For fonts: self-host (local or `@fontsource`), declare `@font-face`, set loading strategy.
6. Verify: production build optimizes images (dev does not), fonts load correctly, asset URLs resolve.

## Decision Rules

- **`public/` for files served as-is** at an absolute path: favicons, `robots.txt`, manifests, downloads. Never for files that need processing.
- **`src/` imports for anything the build should handle:** images (optimization, hashing), fonts (bundling), CSS, JSON.
- **`<Image>` from `astro:assets` is the default for images** — it optimizes, sizes, and requires `alt`.
- **Remote images need configuration** (`image.remotePatterns` or service config) before optimization applies; otherwise they pass through.
- **Alt text is mandatory** for meaningful images (`astro-accessibility`).
- **Format by content:** WebP/AVIF for photos, SVG for logos/icons/diagrams, PNG for transparency-critical raster.
- **Fonts: self-host over CDN** when performance/privacy matters; subset and preload what is used above the fold.

## Native Astro APIs

- `astro:assets`: `Image`, `Picture`, `getImage`, `image` config (`service`, `domains`/`remotePatterns` — field names vary by version)
- asset imports: `import img from '../assets/photo.png'` → hashed URL + metadata
- `public/` passthrough
- CSS `@font-face`, `font-family`

## Common Patterns

- **Responsive hero:** `<Picture>` with sources per breakpoint, `sizes` set.
- **Content images:** `<Image>` with `widths`/`densities`, lazy loading below the fold.
- **Local fonts:** `@fontsource` packages imported in a layout, or local files with `@font-face`.
- **Logos/icons:** SVG inline (component) or imported — not rasterized.
- **Downloads:** `public/` files linked directly.

## Anti-Patterns

- Importing from `public/` (does not work as a module) or referencing `src/` assets by string path in markup (breaks hashing).
- `<img>` without optimization where `<Image>` applies.
- Missing `alt` on meaningful images.
- Huge unoptimized raster uploads (serving 4K originals for thumbnails).
- Loading every font weight/format when two suffice.
- Remote images hot-linked without configuration or a copy strategy.

## Edge Cases

- **Dev vs production:** dev serves images unoptimized; always verify optimization in the production build.
- **Dynamic image paths:** string URLs cannot be statically analyzed — use `getImage` or an explicit import list.
- **`public/` name collisions:** a `public/photo.png` and imported `photo.png` can clash in output — keep names distinct.
- **SVG in `<Image>`:** raster SVG processing is wasteful; inline or reference SVGs directly.
- **Remote image errors:** misconfigured remote patterns silently skip optimization — verify remote images actually optimize.

## Version Notes

The image service API, `image` config fields (`domains` vs `remotePatterns`), and default service behavior changed across majors. Verify the installed version's configuration reference before relying on a field name or default.

## Verification

1. Production build: images are optimized, hashed, and sized per config.
2. `<Image>` renders correct `srcset`/`sizes`; `alt` present on all meaningful images.
3. Remote images either optimize or are deliberately passed through.
4. Fonts: correct `@font-face`, no render-blocking excess, preload for critical text.
5. `public/` files resolve at their absolute paths in the built site.
6. Asset-related console/network errors absent in preview.

## Related Skills

- `astro-performance` — image and font impact on Core Web Vitals.
- `astro-core` — imports, project structure, `public/` vs `src/`.
- `astro-accessibility` — alt text, contrast, media queries.
- `astro-security` — remote image allow-listing and SVG sanitization.

## References

- `references/images.md` — `astro:assets` components and configuration in detail.
- `references/fonts.md` — self-hosting, loading strategy, performance.
- `references/static-files.md` — `public/` semantics and edge cases.
