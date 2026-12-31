# Deployment Verification

## Layer 6 — adapter/runtime parity

The production runtime differs from the local preview in ways that matter:

- **Request API surface.** Node vs edge vs serverless runtimes differ in streaming, `Request`/`Response` support, and available globals.
- **Caching.** CDN/edge caching can serve stale static assets or cached SSR responses — check cache headers and invalidation.
- **Cookies and headers.** Set-Cookie behavior, secure flags, and header rewriting differ behind proxies/CDNs.
- **Environment.** Build-time `PUBLIC_*` variables are inlined; server secrets must exist in the runtime environment, not just in the build.

## Checks by adapter

| Adapter family | Verify |
| --- | --- |
| Node (`@astrojs/node`) | Streaming responses, long-running tasks, Node version match (`engines`), graceful shutdown |
| Serverless (Netlify/Vercel/AWS) | Function cold starts, request size limits, static asset serving from the CDN, environment variables in the function runtime |
| Edge (Cloudflare, edge runtimes) | Web-standard APIs only, edge-compatible middleware/actions, no Node-only imports |
| Static hosts (any CDN) | All routes prerendered, redirects/rewrites configured at the host, 404 page served, asset caching headers |

## Deployment checklist

1. Deploy the exact production build (same `npm run build`, same Node version as CI).
2. Verify the full route set on the deployed URL: pages, dynamic routes, redirects, 404.
3. Verify server-rendered routes return correct status codes and headers.
4. Check asset URLs resolve and are served with cache headers.
5. Confirm `PUBLIC_*` inlining and runtime secret availability (no missing-secret crashes).
6. Test cookies/sessions/actions on the deployed origin (cross-origin and secure-flag behavior only shows up there).
7. Confirm middleware runs (auth redirects, header injection, i18n negotiation).
8. Smoke-test performance-critical pages: response time, hydration count, image loading.

## Common deployment-only failures

| Symptom | Likely cause |
| --- | --- |
| Works in preview, 404 in production | Route prerendered as static but host serving differs; or rewrite/redirect missing on the host |
| Missing env var errors at runtime | Server secret not set in the deployed environment |
| SSR page cached stale | CDN caching an on-demand response; adjust cache headers/rules |
| Cookies dropped | Secure flag over HTTPS origin mismatch or proxy stripping Set-Cookie |
| Node-only import crashes on edge | Server code used an unavailable API; boundary check missed it |
