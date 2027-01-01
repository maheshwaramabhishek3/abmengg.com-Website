# Server Islands

## Concept

A server island is a component rendered on demand at request time, embedded inside an otherwise static page. The page shell is prerendered; the island's content is fetched from the server when the page loads in the browser.

```astro
---
import Paywall from '../components/Paywall.astro';
---
<!-- static content -->
<Paywall server:defer>
  <div slot="fallback">Loading…</div>
</Paywall>
```

## Requirements

- An adapter/runtime that can serve the island sub-request (server output, or static output with on-demand routes).
- The island component is a `.astro` component (framework islands supported — verify per framework).
- **Directive name is version-sensitive:** Astro 7 uses `server:defer` (with a `slot="fallback"` child for the loading state); older versions used `server:load`. On Astro 7, `server:load` silently inlines the component instead of erroring — verify the installed version's directive.

## Transport details (Astro 7, verified on 7.2.0)

- Island props are encrypted into the sub-request URL (`?e=&p=&s=`); small props go via GET, larger payloads fall back to POST (threshold ~2048 chars).
- The island request carries cookies/headers, so auth context is available to the island's server code.
- A component that reads cookies inside a prerendered page gets empty cookies — read cookie-dependent state in the server island or an on-demand route instead.

## When to use

- A widget whose content depends on request-time data (auth state, user-specific prices, live data) inside an otherwise static page.
- Content that changes frequently but is isolated to one component (news ticker, live score).
- Personalization on marketing pages without making the whole page on-demand.

## When not to use

- Static content — just render it at build time.
- Interactivity that only needs the client (use a client island instead, see `astro-islands`).
- Whole-page request-time needs — make the route on-demand instead.

## Behavior notes

- The island is fetched after page load via its own request; it carries cookies/headers, so auth context is available to the island's server code.
- Loading and fallback states are part of the pattern — the page renders a placeholder/skeleton until the island loads.
- Each server island is an extra request; use sparingly.
- Error behavior of a failing island should be designed (fallback content), not left to a broken widget.

## Caching

- The static page is cached everywhere; the island request is a separate, cacheable (or uncacheable, for personalized content) request.
- Public islands (live scores) can be cached with short TTLs; personalized islands must not be cached.
- Verify adapter/CDN behavior for island sub-requests in production.

## Version notes

Server islands were experimental before stabilizing; directive syntax, framework support, and caching semantics have evolved. Verify against the installed Astro version's docs before relying on a specific behavior.
