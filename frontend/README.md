# ABM Engineering Group frontend

The maintained static Astro website lives in this directory. Legacy URL
redirect pages are in `public/`; the deployment workflow builds the site from
this app.

## Commands

Requirements: Node.js `>=22.23.4` and npm. Run these commands from `frontend/`:

```sh
npm ci
npm run dev
npm run check
npm run build
npm run preview
npm run images:generate
npm run favicon:generate
npm run social-card:generate
```

The production build is static and writes to `dist/`. The GitHub Pages
workflow configures its site URL and base path; it also prepares the artifact
for the project-site deployment by removing `CNAME` and `sitemap.xml` and
writing a Pages-specific `robots.txt`.

## Gallery images

`gallery-manifest.json` is the gallery source list, and the original files live
in `src/assets/gallery/`. Add or remove manifest entries and place any new
originals in that directory, then run `npm run images:generate`. The
[`add-gallery-image` skill](../.agents/skills/add-gallery-image/SKILL.md)
documents the workflow and required inputs. The local
generator leaves originals untouched, writes 640-pixel-wide WebP thumbnails to
`public/gallery/thumbnails/`, and regenerates `src/data/gallery.ts`. The site
shows those thumbnails in the gallery and opens originals in a PhotoSwipe
lightbox with zoom and keyboard/touch navigation. Each thumbnail also links
directly to its original if the lightbox is unavailable.

## Instagram Updates

Post records live in `src/data/updates.json`; the Updates page renders and embeds
them using the existing Instagram embed loader. Use the
[`add-instagram-embed` skill](../.agents/skills/add-instagram-embed/SKILL.md)
for the required permalink, publish date, and post type, and for validation.
Do not add manual iframe markup or another embed script.

## Favicon

`src/assets/favicon-source.jpg` is the full-resolution source image. After
changing it, run `npm run favicon:generate` to produce the circular white
background ICO entries (16–256 px) and the 180 px Apple touch icon in `public/`.
Do not edit those generated files directly.
