---
name: add-instagram-embed
description: Add an Instagram post or Reel to this site's Updates feed. Use when asked to embed a new Instagram post; collect its permalink, publish date, and post type before editing.
compatibility: Astro 7.x project in this repository
---

# Add an Instagram Embed

The Updates page reads post records from [`frontend/src/data/updates.json`](../../../frontend/src/data/updates.json) and renders them through the existing Instagram embed loader. Add data only; do not hand-write embed markup or add another Instagram script.

## Required input

Before editing, use `ask_user` to collect:

- The full Instagram post or Reel permalink.
- Its publish date in `YYYY-MM-DD` format.
- Whether it is a regular post or a Reel.

Use one focused form with a permalink string field, a date string field, and a single-select type field (`Post` or `Reel`). If the user already supplied some values, ask only for what is missing. Do not guess the publish date.

## Workflow

1. Read the existing records in [`frontend/src/data/updates.json`](../../../frontend/src/data/updates.json) and the rendering/embedding logic in [`frontend/src/pages/updates.astro`](../../../frontend/src/pages/updates.astro).
2. Validate that the permalink is an HTTPS URL on `instagram.com` or `www.instagram.com` with a post path shaped like `/p/<shortcode>/` or `/reel/<shortcode>/`. Reject profile, story, shortened, or non-Instagram URLs and ask for the post permalink instead. Confirm that the selected type matches the path (`/p/` is `Instagram`; `/reel/` is `Instagram Reel`).
3. Validate the date as a real calendar date in `YYYY-MM-DD` format. Normalize the post URL to its canonical post path, removing share-tracking query parameters and fragments while preserving a meaningful carousel selector such as `img_index`.
4. Check for an existing record with the same canonical permalink. Do not add a duplicate; explain that it already exists and ask whether the user wants its date or label corrected.
5. Add an object with `date`, `label`, and `permalink` string fields to `updates.json`. Set `label` to exactly `Instagram` for a post or `Instagram Reel` for a Reel. Keep records newest-first and preserve the file's formatting.
6. Run `npm --prefix frontend run check` and `npm --prefix frontend run build`. Verify the Updates page renders the new card and its fallback link. When the browser can reach Instagram, also confirm the embed renders; if Instagram blocks it, report that limitation without removing the fallback.

## Guardrails

- Do not alter Instagram embed loading, infinite-scroll behavior, profile cards, page layout, or other records unless explicitly requested.
- Do not add dependencies, manually insert iframes, or copy Instagram post media into the repository.
- Keep the change limited to `updates.json` unless a related bug must be fixed to make the new entry work.
- Leave changes uncommitted unless the user explicitly asks for a commit.
