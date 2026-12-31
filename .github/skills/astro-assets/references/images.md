# Images (astro:assets)

## Importing

```astro
---
import { Image, Picture } from 'astro:assets';
import hero from '../assets/hero.png';   // build-processed: hashed URL + metadata
---
<Image src={hero} alt="Hero" />
```

- Imports return the processed asset reference; the build emits a hashed file.
- String paths do not get processed or hashed — only imported assets (or configured remote patterns).

## Image component

```astro
<Image
  src={hero}
  alt="Hero image"
  widths={[640, 1024, 1920]}
  sizes="(max-width: 1024px) 100vw, 1024px"
  format="webp"
  quality="high"
  loading="lazy"
  densities={[1, 2]}
/>
```

- `alt` is required.
- `widths` + `sizes` produce a responsive `srcset` (use one of `widths` or `densities`).
- `format` allows conversion (`webp`, `avif`); `quality` tunes it.
- `loading="lazy"` below the fold; `eager` above.

## Picture component

Art direction: different crops per breakpoint.

```astro
<Picture
  src={hero}
  alt="Hero"
  sources={[
    { media: '(max-width: 767px)', srcset: [heroMobile], sizes: '100vw' },
  ]}
/>
```

## getImage

Programmatic optimization (dynamic or repeated use):

```astro
---
import { getImage } from 'astro:assets';
const optimized = await getImage({ src: hero, format: 'webp', width: 800 });
---
<img src={optimized.src} width={optimized.width} height={optimized.height} alt="" />
```

## Configuration

```js
// astro.config.mjs
image: {
  service: ...,                    // default service or custom (e.g. cloudinary, squoosh-era options — verify)
  remotePatterns: [{ protocol: 'https', hostname: 'cdn.example.com' }],
}
```

- Remote images are optimized only when the host is allowed (config field name/behavior varies by version — check `domains` vs `remotePatterns`).
- Custom image services change the optimizer and its supported formats.

## Rules

1. Always `alt`; empty string for decorative images.
2. Prefer `widths`/`sizes` over fixed single sizes for content images.
3. Optimize in production only — verify with `astro build && astro preview`.
4. Keep originals reasonable; do not upload multi-MB images for tiny renders.
5. Cache: hashed filenames give free cache busting; keep CDN caching defaults.
6. SVG imports type as `SvgComponent & ImageMetadata` in Astro 7 — use `.src` (`logo.src`) for `<img>` usage instead of passing the import straight to `src`.
