---
name: astro-accessibility
description: Make Astro sites accessible — semantic HTML, alt text, focus management, ARIA, forms, and reduced motion. Use when building components and pages, reviewing markup for accessibility, fixing keyboard or screen-reader issues, or auditing accessibility.
license: Apache-2.0
compatibility: Astro 7.x projects. Framework-specific a11y behavior applies to islands.
metadata:
  framework: astro
  framework-version: "7.x"
  category: quality
  maturity: L2
  source: official-astro-docs
  source-url: https://docs.astro.build/
  related-skills: astro-core, astro-islands, astro-assets, astro-navigation, astro-seo
---

# Astro Accessibility

## Purpose

Build Astro sites everyone can use: correct semantic structure, keyboard and screen-reader support, accessible forms and media, and motion preferences — as a design constraint, not an afterthought.

## When to Use

Activate when the task involves:

- building pages or components with forms, navigation, images, or interactive elements
- fixing keyboard navigation or focus issues
- screen-reader semantics (landmarks, labels, ARIA)
- images and alt text (`astro-assets` interaction)
- reduced-motion and view-transition accessibility
- accessibility auditing

## When Not to Use

Do not use this skill for:

- SEO meta (but a11y and SEO share ground rules) — see `astro-seo`
- image optimization — see `astro-assets`
- framework-specific component internals — see the framework skills

## Core Workflow

1. Write semantic HTML first: landmarks (`header`, `nav`, `main`, `footer`), headings in order, native elements for the job.
2. Add text alternatives: `alt` on meaningful images, labels on inputs, `aria-label` only where no visible label exists.
3. Ensure keyboard operability: focusable interactive elements, visible focus, logical tab order, focus management after navigation.
4. Use ARIA sparingly — only where native semantics cannot express the behavior.
5. Handle motion: respect `prefers-reduced-motion` for transitions/animations.
6. Verify with tooling and manual keyboard/screen-reader passes.

## Decision Rules

- **Native elements first** — `<button>`, `<a>`, `<input>`, `<select>`, `<dialog>`, `<details>`; ARIA adds what native semantics lack, never replaces them.
- **`alt` is mandatory on meaningful images; empty string on decorative** — never omit the attribute entirely (`astro-assets`).
- **Labels for every input** — visible labels beat placeholders.
- **Focus is visible** — never `outline: none` without a replacement.
- **Headings describe structure** — one `h1` per page, no skipped levels.
- **Reduced motion is a requirement, not a nicety** — gate animations behind the media query.
- **Contrast ≥ WCAG AA** (4.5:1 text, 3:1 large) — verify with a contrast checker.
- **Islands inherit these rules** — framework components must meet the same bar (framework a11y warnings are errors).

## Common Patterns

- **Skip link** — "Skip to content" link as the first focusable element.
- **Form error summaries** — `aria-describedby` + `role="alert"` for errors, not just color.
- **Focus trap for modals** — or use native `<dialog>`.
- **Icon buttons** — `aria-label` (e.g. `aria-label="Close"`).
- **View transitions + focus** — move focus to the new page's heading after navigation (`astro-navigation`).
- **Landmark layout** — `header`/`nav`/`main`/`footer` in the base layout.

## Anti-Patterns

- `<div>` click handlers where `<button>` belongs.
- Decorative images with long alt text (or missing `alt=""`).
- Color alone conveying state (errors, required fields).
- Removing focus outlines.
- Auto-playing media without controls.
- Motion-heavy transitions ignoring `prefers-reduced-motion`.
- Keyboard traps (unreachable or unescapable focus).

## Edge Cases

- **View transitions:** focus and scroll after client-side navigation; reduced-motion variant of transition animations (`astro-navigation`).
- **Shadow DOM (Lit):** semantics and focus must be handled inside the element (`astro-lit`).
- **Dynamic content:** announce updates (live regions) without disrupting the reading position.
- **SVG:** `role="img"` + `aria-label` for meaningful icons; `aria-hidden` for decorative.
- **i18n:** `lang`/`dir` per locale (`astro-i18n`), localized labels.
- **Client-rendered content (`client:only`):** must still be accessible — no-JS fallback is a separate concern.

For details read `references/accessibility-guide.md`.

## Verification

1. Automated scan (axe/Lighthouse) passes on key pages.
2. Keyboard pass: full tab order, visible focus, no traps, dialogs escape.
3. Screen reader pass: landmarks, headings, labels announced correctly.
4. Alt text correct on all meaningful images; decorative ones empty.
5. Contrast checked on text and UI states.
6. Reduced-motion preference disables non-essential animation.
7. Forms: labels, errors, and success states announced.

## Related Skills

- `astro-core` — semantic component authoring.
- `astro-assets` — alt text and media.
- `astro-navigation` — transitions and focus.
- `astro-islands` — accessible interactive components.
- `astro-audit` — systematic accessibility auditing.

## References

- `references/accessibility-guide.md` — the detailed checklist and patterns.
