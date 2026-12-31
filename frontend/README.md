# ABM Engineering Group frontend

The static Astro website lives in this directory. The legacy HTML pages and
assets at the repository root remain migration sources for now.

## Commands

Run these commands from `frontend/`:

```sh
npm install
npm run dev
npm run check
npm run build
npm run preview
npm run images:generate
```

The production build is static. `public/CNAME` preserves the custom domain in
the generated output.

## Gallery images

`gallery-manifest.json` is the gallery source list, and the original files live
in `src/assets/gallery/`. Add or remove manifest entries and place any new
originals in that directory, then run `npm run images:generate`. The local
generator leaves originals untouched, writes 640-pixel-wide WebP thumbnails to
`public/gallery/thumbnails/`, and regenerates `src/data/gallery.ts`. The site
shows those thumbnails in the gallery and opens originals in a PhotoSwipe
lightbox with zoom and keyboard/touch navigation. Each thumbnail also links
directly to its original if the lightbox is unavailable.
