# Source Hierarchy

## Official sources, in priority order

| Priority | Source | Use for |
| --- | --- | --- |
| 1 | https://docs.astro.build/ (guides) | Conceptual and procedural behavior |
| 2 | Official API reference (docs.astro.build API pages) | Exact signatures, options, defaults |
| 3 | Official configuration reference | `astro.config.*` fields, defaults, constraints |
| 4 | https://github.com/withastro/astro | Behavior not yet documented; issues, PRs, changelogs |
| 5 | Official `@astrojs` integration docs | Integration-specific behavior and options |
| 6 | Context7 `/withastro/docs` | Convenience mirror of the official docs for querying |

## What is not authoritative

- Blog posts, tutorials, and newsletters (even from Astro team members) — usable as leads, never as citation.
- Forum and Discord answers.
- AI-generated examples.
- Older-major docs pages applied to newer versions.

## Link patterns

When citing in skill notes or references, capture:

```text
Feature: <API name>
Docs page: <exact URL>
Version noted: <Astro major the page targets, if stated>
Claim: <one-line behavior statement>
Verified: <date>
```

## When the docs are silent

1. Search the official GitHub repo (issues, PRs, changelog) for the feature.
2. Check whether the feature is experimental/deprecated in the docs index.
3. If still unresolved: mark the claim unverified; verify empirically with a minimal repro project before relying on it.
4. Never promote an unverified claim to a skill fact without the empirical check (see `astro-verification`).
