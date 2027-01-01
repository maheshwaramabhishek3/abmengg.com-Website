# Runtime Verification

## Layer 4 — preview

```bash
npm run preview           # astro preview — serves the PRODUCTION build
```

- Always preview the built output, not `astro dev`. Dev's HMR and dev-only behaviors can mask production issues.
- Exercise every changed path: happy path, invalid input, missing resource, redirect, 404.
- For SSR projects, preview requires the adapter runtime locally (Node adapter runs in-process; edge/serverless adapters need their emulation layer or a deployed check).

## Layer 5 — behavior checks

1. **Rendered HTML.** Inspect structure, classes, data values, conditional branches. Confirm server-rendered content is present in the HTML (SSG) or in the response (SSR) — not injected later by JS.
2. **Server/client boundary.** For SSR/actions/middleware changes, inspect the built client bundle for leaked server-only code or secrets. Grep the `dist/_astro/*.js` output for server-only markers (e.g. database handles, private env keys).
3. **Console.** Browser console must be clean on the changed pages: no hydration errors, no uncaught exceptions, no failed module loads.
4. **Network.** Check the requests tab: correct asset URLs (hashed), no calls to server-only endpoints from static pages, expected API/action calls, no duplicate fetching.
5. **Interactions.** For islands: state updates, re-renders, and client directives (`client:load` vs `client:visible` vs `client:only`) behave as designed; no "server component" leaks in client code.
6. **Images and assets.** Optimized images render (production-only behavior), lazy loading applies, no 404s for processed assets.

## Version-sensitive runtime checks

- Actions, middleware, sessions: behavior differs by Astro major and adapter — confirm against the installed version's docs when anything unexpected appears.
- View transitions: verify navigation between pages, scroll restoration, and any per-page script re-execution semantics.
- Cookies: same-site/secure flags and edge-runtime differences.

## Bug-fix verification pattern

1. Reproduce the bug against the built output (record the failing behavior).
2. Apply the fix.
3. Re-run the same scenario; confirm the failure is gone.
4. Re-run the layer sequence from the failing layer up.
