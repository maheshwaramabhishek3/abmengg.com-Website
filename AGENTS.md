# Repository guidance

## Project structure

- The maintained website is the static Astro application in `frontend/`.
- Read [`frontend/README.md`](frontend/README.md) for development, asset, and content workflows.
- For changes inside `frontend/`, also follow [`frontend/AGENTS.md`](frontend/AGENTS.md).
- Legacy URL redirect files live in `frontend/public/`; preserve them unless a redirect change is requested.

## Source of truth

- Gallery entries belong in `frontend/gallery-manifest.json`; originals go in
  `frontend/src/assets/gallery/`. Regenerate gallery data and thumbnails with
  `npm --prefix frontend run images:generate`. Do not edit generated gallery data or
  thumbnails directly.
- Instagram Updates belong in `frontend/src/data/updates.json`. Keep the existing
  embed and loading implementation in `frontend/src/pages/updates.astro`.
- The favicon source is `frontend/src/assets/favicon-source.jpg`. Regenerate favicon
  outputs with `npm --prefix frontend run favicon:generate`; do not edit generated
  icon files directly.
- Use the matching workflow in `.agents/skills/` for gallery-image or Instagram-embed tasks.

## Implementation and verification

- Keep changes focused and follow existing Astro, TypeScript, and CSS patterns. The site
  is statically generated; avoid adding client-side frameworks or dependencies for
  presentation-only behavior.
- For code changes, run `npm --prefix frontend run check` and
  `npm --prefix frontend run build`. For UI changes, also verify the affected route at
  relevant viewport sizes.
- Do not commit, push, or change branches unless explicitly requested.
