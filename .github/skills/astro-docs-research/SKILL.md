---
name: astro-docs-research
description: Research official Astro documentation to verify facts before implementing or authoring skills. Use when an Astro API behavior is uncertain, when documentation examples conflict, when version-specific behavior must be confirmed, when a skill claim needs a source, or before applying anything learned from a blog or tutorial.
license: Apache-2.0
compatibility: Astro 7.x projects; applies to any Astro version being researched.
metadata:
  framework: astro
  framework-version: "7.x"
  category: meta
  maturity: L2
  source: official-astro-docs
  source-url: https://docs.astro.build/
  related-skills: astro-version-awareness, astro-skill-authoring-standard
---

# Astro Docs Research

## Purpose

Define the research procedure for verifying Astro behavior against official sources. Every factual claim in this suite — and every version-sensitive implementation decision — traces through this procedure. Official docs always win over blogs, tutorials, and memory.

## When to Use

Activate when the task involves:

- an uncertain Astro API or config behavior
- conflicting examples from docs, blogs, or tutorials
- verifying a version-sensitive behavior before implementation
- writing or updating a skill that makes factual claims about Astro
- an error that suggests the docs and the project disagree

## When Not to Use

Do not use this skill for:

- implementing already-verified behavior (use the domain skill)
- version detection (use `astro-version-awareness`)
- debugging a specific project failure (use `astro-debugging`)

## Core Workflow

1. Identify the project's Astro version (`astro-version-awareness`).
2. Identify the exact feature or API under question.
3. Query the official Astro documentation (docs.astro.build) for the current version of the docs; use versioned docs when the project is on an older major.
4. Check the relevant section in this order: guide docs → API reference → configuration reference → integration docs.
5. If the API changed across versions, read the official upgrade guide for the bridge between the project version and the current one.
6. Extract the behavior as a short, citable statement with the source URL.
7. Only then formulate implementation guidance — never the reverse.
8. Record the version-sensitive finding in the task notes or in the skill's `references/` as appropriate.

## Source Hierarchy

Official sources in priority order:

1. Official Astro docs (docs.astro.build) — guides and references.
2. Official Astro API reference.
3. Official Astro configuration reference.
4. Official Astro GitHub repository (issues, PRs, changelogs) — for behavior not yet documented.
5. Official `@astrojs` integration documentation.
6. Context7 `/withastro/docs` representation of the official docs (convenience mirror, same content).

Anything else — blogs, tutorials, forum posts, AI-generated examples — is not authoritative. When a blog disagrees with official docs, the official docs win. When the official docs are silent, the Astro GitHub repo is the next source; note the uncertainty.

## Decision Rules

- **Version first.** Research the version the project runs, not the latest docs headline.
- **Exact feature.** Name the API precisely; a fuzzy query produces fuzzy answers.
- **Cite the source.** Every extracted fact keeps its URL so verification is repeatable.
- **Do not infer.** If the docs do not state the behavior, do not guess — mark it unverified and, if needed, verify empirically (build a minimal repro) before relying on it.
- **Upgrade guide is the truth bridge.** Behavior differences between majors are documented there; read it before applying old examples.

## Common Patterns

- Verify-then-implement: research produces a one-line decision, implementation follows in the domain skill.
- Minimal repro: for an ambiguous runtime behavior, a tiny Astro project is ground truth when docs are inconclusive.
- Skill authoring: each claim in a new skill carries its source URL in the authoring notes; version-sensitive claims carry a Version Notes marker.

## Anti-Patterns

- Copying a blog's example because it looks like the current API.
- Researching the latest docs when the project runs an older Astro major.
- Trusting memory over the docs for any API that changed majors.
- Treating Context7 output as authoritative independently of the docs it mirrors.
- Writing implementation guidance before the research step completes.

## Edge Cases

- Docs and project behavior disagree: the project (with its versions) is the observed truth; file the discrepancy, prefer documented behavior where reproducible, and flag it.
- Feature marked experimental in the docs: do not use in production without explicit acceptance; note the flag.
- Deprecated API: locate the replacement in the same docs page or the upgrade guide; never keep using the deprecated form silently.
- Docs offline/unavailable: fall back to the official GitHub repo; if neither is available, mark the claim unverified rather than guessing.

## Verification

1. Every factual claim used has a source from the hierarchy above.
2. The researched version matches the project version (or the gap is explicitly bridged via the upgrade guide).
3. Uncertain behavior was either documented, empirically verified, or marked unverified.
4. Findings are recorded with URLs for later audits.

## Related Skills

- `astro-version-awareness` — the version matrix that scopes research.
- `astro-skill-authoring-standard` — how research becomes skill content.
- `astro-verification` — empirical verification when docs are inconclusive.

## References

- `references/source-hierarchy.md` — the full official-source ordering with link patterns.
