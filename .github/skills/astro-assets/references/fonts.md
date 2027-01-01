# Fonts

## Self-host vs CDN

| | Self-hosted (local or npm) | CDN (Google Fonts etc.) |
| --- | --- | --- |
| Privacy | full control | third-party requests |
| Performance | same-origin, precise control | extra DNS/connection |
| Versioning | pinned | may drift |
| Offline | yes | no |

Default: self-host. CDN only when the tradeoff is accepted.

## Self-hosting options

### @fontsource (npm)

```js
// in a layout
import '@fontsource/inter/400.css';
import '@fontsource/inter/700.css';
```

- CSS imports handled by the bundler; subset per weight.
- Only import the weights used.

### Local files

```css
@font-face {
  font-family: 'Brand';
  src: url('/fonts/brand.woff2') format('woff2');
  font-weight: 400;
  font-display: swap;
}
```

- WOFF2 covers modern browsers; add WOFF only if legacy support is required.
- Files in `public/fonts/` (as-is) or imported from `src/` (hashed).

## Loading strategy

1. **Subset** to the glyphs used (or use variable fonts with `font-weight` ranges).
2. **`font-display: swap`** so text is never invisible; consider `optional` for critical text where fallback is acceptable.
3. **Preload** the font(s) used by above-the-fold text: `<link rel="preload" as="font" type="font/woff2" crossorigin href="/fonts/...">`.
4. **Limit weights/styles** — each weight is a separate file.
5. **Unicode-range splitting** for multi-script sites.

## Rules

1. Verify the font actually loads (Network tab) in production preview.
2. Match `font-family` names across `@font-face` and CSS usage exactly.
3. Do not preload every weight — preload only what first paint needs.
4. Test with `font-display` variations for CLS impact (`astro-performance`).
