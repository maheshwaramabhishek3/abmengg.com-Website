---
name: astro-verification
description: Verify Astro implementations end to end — type checking, builds, preview, runtime behavior, server/client boundaries, and deployment checks. Use after implementing any Astro feature or fix, when a build or runtime result must be proven, when reviewing whether a change actually works, or before declaring work complete.
license: Apache-2.0
compatibility: Astro 7.x projects; applies to any Astro project regardless of version.
metadata:
  framework: astro
  framework-version: "7.x"
  category: meta
  maturity: L3
  source: official-astro-docs
  source-url: https://docs.astro.build/
  related-skills: astro-version-awareness, astro-docs-research, astro-testing, astro-debugging
---

# Astro Verification

## Purpose

Define the post-implementation verification procedure: prove that a change builds, type-checks, renders correctly, respects server/client boundaries, and behaves identically after deployment. Verification is a mandatory phase of every implementation task in this suite — implementation without verification is not done.

## When to Use

Activate after implementing or fixing anything in an Astro project:

- a new page, component, route, or endpoint
- a rendering mode change (SSG/SSR/hybrid)
- middleware, actions, sessions, or cookies
- content collections or content layer changes
- image or asset pipeline changes
- integration or adapter changes
- a bug fix
- before declaring a task complete

## When Not to Use

Do not use this skill for:

- writing the tests themselves (that is `astro-testing`)
- diagnosing a failing build (that is `astro-debugging`)
- auditing an existing project (that is `astro-audit`)

## Core Workflow

Run the layers in order; stop and fix at the first failing layer, then re-run from that layer up.

1. **Static checks.** Type checking (`astro check`), config sanity, dependency consistency (`astro-version-awareness`).
2. **Build.** Production build must succeed cleanly; inspect output for expected routes and assets.
3. **Preview/runtime.** Serve the production output; exercise the changed paths.
4. **Behavior checks.** Verify rendering output, server/client boundaries, console, and network behavior.
5. **Deployment checks.** Confirm behavior under the target adapter/runtime (see `references/deployment-verification.md`).
6. **Record.** Note what was verified, with commands and observed results.

## Decision Rules

- **Type checking first.** A change that fails `astro check` is not ready for runtime work.
- **Build is not proof of runtime.** A clean build proves compilation, not behavior — always run preview and exercise the paths.
- **Server/client boundary is a first-class check.** Server-only code must never ship to the client; client-only behavior must never be assumed server-side. Inspect the built output for leaked imports or secrets.
- **Match the environment.** Verify against the same adapter/runtime/Node version as production, not just the dev server.
- **Version-sensitive behavior gets a docs cross-check.** If the feature is version-sensitive, verify it against official docs for the installed version (`astro-docs-research`) as part of the runtime layer.
- **Repeat after fixes.** After any fix, re-run from the layer that failed — never jump straight to the end.

## Common Patterns

- Type → build → preview → exercise: the standard sequence for page/component changes.
- Boundary inspection after SSR work: grep the built client bundle for server-only markers.
- Adapter parity check after deployment-target changes: same code, adapter runtime, verified behavior.
- Repro-driven verification for bug fixes: reproduce the failure, apply the fix, confirm the failure is gone.

## Anti-Patterns

- Declaring completion after a successful build alone.
- Only testing in `astro dev` and skipping the production build/runtime.
- Verifying on a different Node version or adapter than production.
- Skipping boundary checks for server-rendered features.
- Ignoring browser console errors because "the page renders".

## Edge Cases

- Static vs SSR path differences: a route that works in dev (SSR dev server) may behave differently when statically prerendered — verify the built output.
- Adapter runtime differences: Node vs edge vs serverless change request APIs, caching, and cookie behavior.
- `astro dev` HMR hiding real errors: always run the production build.
- Image optimization only happens in production builds — verify images there, not just in dev.
- Middleware ordering and redirects are only fully exercised against the built output.

## Verification Checklist

For a typical implementation:

1. `astro check` passes with no new errors.
2. Production build succeeds.
3. Expected routes/endpoints exist in the output.
4. Preview serves the changed paths correctly.
5. Rendered HTML matches expectations (structure, classes, data).
6. Browser console is clean on the changed pages.
7. Network requests are correct (no leaks of server-only endpoints, correct asset URLs).
8. Server/client boundary verified (no server code or secrets in client bundles).
9. Performance implications checked (bundle sizes, hydration count).
10. Version-sensitive behavior verified against official docs for the installed version.
11. Deployment target behavior verified where adapter-specific.

## Related Skills

- `astro-testing` — automated tests for contracts this skill verifies manually.
- `astro-debugging` — when a verification layer fails and the cause is unclear.
- `astro-audit` — systematic verification of a whole project rather than a change.
- `astro-version-awareness` — versions that scope verification.
- `astro-docs-research` — confirming version-sensitive behavior.

## References

- `references/build-verification.md` — type checking, build, output inspection.
- `references/runtime-verification.md` — preview, behavior, boundary, console, network.
- `references/deployment-verification.md` — adapter/runtime-specific checks.
