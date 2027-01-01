# Prerendering and On-Demand Rendering

## Prerendering (build time)

- Every static route is built to HTML files at `astro build`.
- Dynamic routes need `getStaticPaths()` to enumerate paths (see `astro-routing`).
- Build-time code runs once per page during the build: data fetching, collection reads, environment variables (`import.meta.env.*`), image optimization.
- No runtime server exists for static output — anything request-dependent is impossible or client-side.

## On-demand rendering (request time)

- The route executes per request in the adapter runtime.
- Request-dependent APIs become available: `Astro.request`, cookies, sessions, middleware, actions.
- Data fetching happens per request — cache deliberately or pay per request.

## Caching on-demand responses

Static pages are cached by every CDN automatically. On-demand pages are not — that is the main performance gap. Options:

1. **Adapter-level caching.** Node/serverless adapters expose caching/TTL hooks (e.g. Vercel `revalidate`, Netlify cache headers). Configure per-route TTL when content changes rarely.
2. **CDN rules.** Set cache headers (`Cache-Control`) for public, time-bounded content; never cache authenticated/personal content.
3. **Server-side caches.** In-memory or external caches for expensive data (databases, APIs) within the runtime.

Check the installed adapter's docs — the caching API differs per adapter and Astro version.

## Rules

- Prerender unless a route needs: request data, auth, cookies, personalization, or user state.
- Never put secrets in build-time code paths that also run client-side.
- On-demand + auth: cache nothing unless the response is explicitly public.
- Verify caching behavior in the deployed environment — dev server caching is not representative.
