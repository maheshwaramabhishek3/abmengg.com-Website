# Vishwakarma ABM Engineering Group website

The active website is a statically generated Astro application in [`frontend/`](frontend/).
It uses Astro 7, TypeScript, and PhotoSwipe for the project gallery.

## Get started

Requirements: Node.js `>=22.23.4` and npm.

```sh
cd frontend
npm ci
npm run dev
```

Useful checks and production commands, also run from `frontend/`:

```sh
npm run check
npm run build
npm run preview
```

The static production output is written to `frontend/dist/`.

## Project map

- `frontend/src/pages/` — website routes.
- `frontend/src/components/` and `frontend/src/layouts/` — shared UI and page shell.
- `frontend/src/data/` — gallery and Updates feed data.
- `frontend/src/assets/` — source images processed by Astro.
- `frontend/public/` — static files and legacy-URL redirect pages.
- `.agents/skills/` — task-specific workflows for adding gallery images and Instagram updates.
- `.github/workflows/deploy-astro-pages.yml` — GitHub Pages build and deployment workflow.
- `REBUILD-CHECKLIST.md` — website rebuild checklist.

## Content and assets

For gallery image and Instagram Updates procedures, see [`frontend/README.md`](frontend/README.md)
and the matching skills in [`.agents/skills/`](.agents/skills/).

## Deployment

The GitHub Pages workflow runs on pushes to the `astro-pages` branch and can also be
started manually. The workflow sets the site URL and base path for the Pages target;
update those values and its staging steps if the deployment target changes.

## Contributor and agent guidance

Read [`AGENTS.md`](AGENTS.md) for repository-wide guidance and
[`frontend/AGENTS.md`](frontend/AGENTS.md) for Astro-specific instructions.
