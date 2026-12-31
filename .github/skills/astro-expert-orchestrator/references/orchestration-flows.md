# Orchestration Flows

Worked examples showing ordering and verification.

## 1. Multilingual blog with Sanity (SSR) — from the plan

```text
User: "Zrób wielojęzyczny blog SSR z Sanity"

1. astro-architecture        requirements → hybrid/SSR blog design, CMS decision
2. astro-version-awareness   version matrix (astro, adapter, node)
3. astro-rendering           server/hybrid output, adapter
4. astro-routing             routes: [locale]/[slug], redirects, 404
5. astro-i18n                locale negotiation, hreflang, localized content model
6. astro-content             typed collections (via CMS loader), schemas
7. astro-cms                 Sanity integration, preview, webhook rebuilds
8. astro-seo                 per-locale meta/canonical/sitemap
9. astro-performance         caching on-demand pages, images
10. astro-security           secrets, headers, sanitized content
11. astro-testing            action/endpoint + E2E flows
12. astro-verification       build + preview + deployed smoke
```

## 2. Astro SaaS — from the plan

```text
1. astro-architecture        SaaS design: rendering, data, server needs
2. astro-rendering           server/hybrid + adapter selection
3. astro-routing             app routes + protected paths
4. astro-server              middleware (auth), endpoints
5. astro-actions             typed mutations (register, CRUD)
6. astro-auth                sessions, protected routes
7. astro-database            ORM, migrations, pooling
8. astro-security            input/output, secrets, CSRF, headers
9. astro-performance         bundles, caching, CWV
10. astro-testing            unit + integration + E2E
11. astro-deployment         target + CI/CD
12. astro-verification       end-to-end proof
```

## 3. Static marketing site (fastest path)

```text
1. astro-architecture        static design
2. astro-core                components/layouts
3. astro-content             content collections (if any)
4. astro-assets              images/fonts
5. astro-seo                 meta/canonical/sitemap
6. astro-performance         bundles/Lighthouse
7. astro-verification        build + preview
```

## 4. Pre-launch gate

```text
1. astro-version-awareness   matrix check
2. astro-audit               five-domain audit
3. astro-production-readiness launch checklist
4. astro-verification        final evidence pass
```

## Rules for the flows

- Order follows data dependencies: strategy → structure → mechanics → quality.
- Verification is the last step of every flow, never optional.
- Any flow touching version-sensitive APIs starts with `astro-version-awareness`.
- Any flow proposing a dependency passes `astro-native-first` first.
