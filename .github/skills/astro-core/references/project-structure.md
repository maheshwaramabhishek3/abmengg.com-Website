# Project Structure

## Canonical layout

```text
project/
├── src/
│   ├── pages/            # file-based routing: each file is a route
│   │   └── index.astro
│   ├── layouts/          # shared layout components (convention)
│   ├── components/       # reusable components (convention)
│   ├── content/          # content collections (when using collections)
│   │   └── config.ts     # content collection schemas (location varies by version)
│   ├── styles/           # global styles (convention)
│   ├── middleware.ts     # request middleware (server rendering)
│   ├── actions/          # Astro Actions (server rendering)
│   └── ...
├── public/               # served as-is at site root; not processed by the build
│   ├── favicon.svg
│   └── ...
├── astro.config.mjs      # Astro configuration (also .ts/.js)
├── package.json
├── tsconfig.json
└── ...
```

## File roles

| Path | Role |
| --- | --- |
| `src/pages/**` | Route source. `.astro`, `.md`, `.mdx` files become pages at their URL path. |
| `src/components/**` | Reusable `.astro` (and framework) components; not routes. |
| `src/layouts/**` | Layout components wrapping page content via `<slot />`. Convention, not enforced. |
| `public/**` | Copied verbatim to the output root; referenced by absolute URL (`/favicon.svg`). Never imported. |
| `src/content/**` | Content collections: `config.ts`/`config.js` defines collection schemas; collection dirs hold entries. Version-sensitive — location and loaders changed across major versions. |
| `src/middleware.ts` | Runs on every request when the adapter supports SSR; `onRequest` handler. |
| `src/actions/**` | Astro Actions: typed server functions callable from client code. Requires server rendering. |
| `astro.config.*` | Site, integrations, output mode, adapter, image service, markdown config, etc. |
| `tsconfig.json` | TypeScript settings; `astro check` uses it. Path aliases here are honored by imports. |
| `package.json` | Astro version, dependencies, scripts. The first file to read for version awareness. |

## Rules of thumb

- `public/` assets are NOT processed: no hashing, no optimization, no imports.
- Importable assets (images, fonts, JSON, CSS) live in `src/` and go through the bundler — `astro:assets` handles images.
- `src/pages` files must export a default component (`.astro`) or frontmatter (`.md`/`.mdx`) to become pages.
- Everything in `src/` that is not a page/component/content still compiles as part of the module graph — keep dead files out.

## Version-sensitive locations

- Content collection config: historically `src/content/config.ts`; newer versions support alternative locations and a content layer with loaders. Verify against the project's actual Astro version.
- `astro.config.*` supported extensions and fields evolve per major version.
- Adapter + `output` config interplay changes between versions (static / server / hybrid).

Always confirm actual project versions with `astro-version-awareness` before relying on a version-sensitive location or config field.
