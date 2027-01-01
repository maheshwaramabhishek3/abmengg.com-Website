---
name: astro-expert-orchestrator
description: Orchestrate Astro work across the skill suite — recognize the problem, select the right skills, order the work, resolve decision conflicts, and enforce verification. Use as the entry point for any Astro task (architecture design, feature implementation, debugging, audit, or migration).
license: Apache-2.0
compatibility: Astro 7.x projects. Delegates mechanics to the domain skills.
metadata:
  framework: astro
  framework-version: "7.x"
  category: meta
  maturity: L2
  source: official-astro-docs
  source-url: https://docs.astro.build/
  related-skills: astro-architecture, astro-native-first, astro-version-awareness, astro-docs-research, astro-verification, astro-audit, astro-production-readiness
---

# Astro Expert Orchestrator

## Purpose

The entry point of the Astro Expert system. This skill does NOT know all of Astro — it recognizes the problem, selects the specialist skills, orders the work, resolves conflicts between decisions, and enforces verification before anything is called done.

## When to Use

Activate at the start of ANY Astro task:

- designing an architecture or a feature
- implementing pages, routes, content, server logic, islands
- debugging or auditing a project
- planning a migration or launch

## When Not to Use

Do not use this skill for:

- the mechanics of a domain — load the domain skill (routing, rendering, actions, ...)
- post-implementation checks — that is `astro-verification`

## Core Workflow

1. **Recognize.** Classify the task: design, implement, debug, audit, migrate, launch — and its domain(s).
2. **Identify versions.** Run `astro-version-awareness` for any version-sensitive work.
3. **Select skills.** Map the task to the minimal skill set (see `references/routing-table.md`); the entry skill for each domain.
4. **Order.** Sequence dependencies: architecture → rendering → routing/content → server → quality → verification.
5. **Enforce native-first.** Before any dependency decision, run `astro-native-first`.
6. **Resolve conflicts.** When two skills' decisions collide (e.g. rendering mode vs deployment target), the architecture skill owns the tie-break; document the resolution.
7. **Verify.** Close with `astro-verification` (or `astro-audit`/`astro-production-readiness` for whole-project work) — nothing ships unverified.
8. **Record.** Note the version matrix, decisions, and verification evidence in the task output.

## Decision Rules

- **Minimal activation:** load only the skills the task needs — progressive disclosure is the point (`astro-skill-authoring-standard`).
- **Domain skills own their mechanics; the orchestrator owns the sequence and the conflicts.**
- **Version check before version-sensitive work** — always at the start, never after a failure.
- **Native-first before dependencies** — the ladder is a gate, not a suggestion.
- **Verification is mandatory** — a task without `astro-verification` (or the audit/readiness gate) is not complete.
- **When domains overlap, ownership goes to the narrower skill** — e.g. localized routes: `astro-i18n` owns locale decisions, `astro-routing` owns URL mechanics.
- **Scope discipline** — the orchestrator never grows a task; if a new domain appears, add the skill, don't expand the current one.

## Common Orchestration Flows

### Multilingual blog with a headless CMS (SSR)

```text
astro-architecture → astro-rendering → astro-routing → astro-i18n
  → astro-content → astro-cms → astro-seo → astro-performance
  → astro-security → astro-testing → astro-verification
```

### Astro SaaS build

```text
astro-architecture → astro-rendering → astro-routing → astro-server
  → astro-actions → astro-auth → astro-database → astro-security
  → astro-performance → astro-testing → astro-deployment → astro-verification
```

### Full audit before launch

```text
astro-version-awareness → astro-audit (5 domains) → astro-production-readiness → astro-verification
```

## Anti-Patterns

- Trying to know everything in one skill — the orchestrator delegates.
- Skipping the version check.
- Loading every skill for every task (destroys progressive disclosure).
- Letting a domain skill's decision contradict the architecture without resolution.
- Declaring completion without verification evidence.
- Sequence violations: rendering before architecture, deployment before rendering strategy.

## Edge Cases

- **Unfamiliar domain:** the orchestrator should recognize the gap and route through `astro-docs-research` before the domain skill.
- **Conflicting requirements** (static site + auth): resolve at the architecture level, record the tradeoff.
- **Legacy project:** start with `astro-version-awareness` + `astro-core` orientation, then the target work.
- **Multi-domain task:** one skill is primary (owns the outcome); others are supporting — state which.
- **Skill gaps in the suite:** the orchestrator composes the closest skills and flags what is missing.

## Verification

1. Task classified; skill set minimal and mapped.
2. Version matrix recorded before version-sensitive work.
3. Native-first run before any dependency decision.
4. Sequence followed; conflicts resolved with recorded rationale.
5. Closing gate executed (`astro-verification`, `astro-audit`, or `astro-production-readiness`) with evidence.
6. Output records decisions and verification — reproducible by another agent.

## Related Skills

- `astro-architecture` — owns design decisions and conflict resolution.
- `astro-native-first` — the dependency gate.
- `astro-version-awareness` — the version gate.
- `astro-verification` — the closing gate.
- `astro-audit` / `astro-production-readiness` — whole-project gates.
- `astro-skill-authoring-standard` — the suite's own rules.

## References

- `references/routing-table.md` — task type → skill set mapping.
- `references/orchestration-flows.md` — worked example flows.
