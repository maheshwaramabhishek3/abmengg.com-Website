# Build Verification

## Layer 1 — static checks

```bash
# Type checking (uses tsconfig.json; requires astro in devDependencies)
npm run astro check        # or: npx astro check

# Config sanity
npx astro --version        # confirms runtime version matches package.json
```

- `astro check` must pass with no new errors relative to the change.
- Type errors in `src/content` schemas, `Astro.props` usage, or action/endpoint types are the common failures — fix at the source, never with `any` escapes unless a documented boundary requires it.
- For version-sensitive config: confirm `output`, integrations, and adapter settings against the installed version's configuration reference (`astro-docs-research`).

## Layer 2 — production build

```bash
npm run build             # or the project's build script (astro build)
```

- The build must exit 0.
- Errors worth acting on: unresolved imports, prerender failures (`getStaticPaths` errors), unsupported features for the output mode, integration incompatibilities.
- Warnings are not success — read them; deprecation warnings usually point at version drift.

## Layer 3 — output inspection

```text
dist/                      # configurable via build.outDir
├── index.html
├── <route>.html           # every static route materializes as HTML
├── _astro/                # hashed assets (JS/CSS/images)
└── ...
```

Checks:

- Every expected route has a corresponding output file (or is served dynamically for SSR routes).
- Static routes are truly static: the HTML contains the rendered content, not a client-side shell.
- Hashed asset filenames change when content changes (cache busting works).
- No unexpected files (leaked source, `.map` files that should be disabled, stray public/ copies).

## Common failures and where to look

| Symptom | Likely cause | Fix direction |
| --- | --- | --- |
| Prerender error on a dynamic route | `getStaticPaths` returns invalid params or a runtime error | Fix params/validation; check `fallback`/SSR intent |
| Build succeeds but route missing | Route classified static when it needs on-demand rendering | Revisit `output`/prerender strategy |
| Type errors in content | Schema/collection mismatch | Fix `src/content` config or entry frontmatter |
| Integration error at build | Integration version incompatible with Astro version | `astro-version-awareness` + upgrade guide |
