---
name: add-gallery-image
description: Add a user-provided image to the Astro project gallery. Use when asked to add a gallery photo or project image; collect its local file path and gallery category before changing files.
compatibility: Astro 7.x project in this repository
---

# Add a Gallery Image

Use the existing gallery manifest and asset generator. Do not edit the generated gallery data or page markup by hand.

## Required input

Before making changes, use `ask_user` to collect both:

- The local filesystem path to the source image.
- The gallery category. Check the current section IDs and titles in [`frontend/gallery-manifest.json`](../../../frontend/gallery-manifest.json); the current options are:
  - `abmc` — Photos ABMC
  - `abms` — Photos ABMS
  - `elevation` — 3D Elevation Designing
  - `structural` — Structural Designing

Use one focused form with an image-path string field and a single-select category field. If the user already supplied one value, ask only for the missing value. Do not infer the category from the filename.

## Workflow

1. Re-read the manifest and confirm the selected category still exists. Do not create a new category unless the user explicitly asks for one.
2. Verify the source path exists and is a supported image: `.jpg`, `.jpeg`, `.png`, or `.webp`. If the user provided a URL or unsupported format, explain that the gallery generator requires a local supported image and request a suitable file.
3. Choose a unique filename using the category prefix and next available number (for example, `abmc-21.jpg`). Check the complete manifest and thumbnail directory for name collisions, including collisions that differ only by extension. Preserve the source file by copying it; never move, overwrite, or delete it. Store the copy in [`frontend/src/assets/gallery/`](../../../frontend/src/assets/gallery/).
4. Inspect the image to write concise, accurate alt text describing visible content. Do not invent a project, client, location, or people’s identities. If the image content is unclear, ask the user for the alt text instead of using a generic numbered description.
5. Append `{ "file": "<unique filename>", "alt": "<descriptive alt text>" }` to the selected section in [`frontend/gallery-manifest.json`](../../../frontend/gallery-manifest.json). Preserve existing JSON formatting and ordering.
6. Run `npm --prefix frontend run images:generate`. This generates optimized WebP thumbnails under `frontend/public/gallery/thumbnails/` and refreshes `frontend/src/data/gallery.ts`. Do not edit those generated files directly.
7. Verify with `npm --prefix frontend run check` and `npm --prefix frontend run build`. Inspect the gallery page to confirm the new image appears in the requested section, the thumbnail loads, and opening it shows the original image. Report any failed command or rendering issue explicitly.

## Guardrails

- Keep changes limited to the requested image, its manifest entry, and generated gallery assets/data.
- Do not add dependencies or alter gallery layout, category labels, or other images.
- Leave changes uncommitted unless the user explicitly asks for a commit.
