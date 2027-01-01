---
name: astro-core
description: Orient in and build with core Astro concepts — project structure, .astro components, template syntax, props and slots, scoped styles, frontmatter scripts, and client scripts. Use when starting work in an Astro project, creating or editing components and pages, understanding src/ and public/ conventions, or reviewing basic Astro code.
license: Apache-2.0
compatibility: Astro 7.x projects. Version-sensitive API details must be verified against official Astro docs.
metadata:
  framework: astro
  framework-version: "7.x"
  category: core
  maturity: L3
  source: official-astro-docs
  source-url: https://docs.astro.build/
  related-skills: astro-architecture, astro-native-first, astro-version-awareness, astro-docs-research
---

# Astro Core

## Purpose

Establish the mental model and mechanics of an Astro project: how the project is laid out, how `.astro` components work, and how template, style, and script code behave. This is the entry skill for any work inside an existing Astro codebase.

## When to Use

Activate when the task involves:

- understanding or explaining an Astro project structure
- creating or editing `.astro` components, pages, or layouts
- props, slots, or component composition
- scoped styles, global styles, or CSS imports
- frontmatter (server) scripts vs client scripts
- imports, aliases, or asset handling basics
- reviewing unfamiliar Astro code

## When Not to Use

Do not use this skill as the primary skill for:

- routing and dynamic routes — see `astro-routing`
- rendering mode decisions (SSG/SSR/hybrid) — see `astro-rendering`
- islands and hydration — see `astro-islands`
- content collections and content layer — see `astro-content`
- UI framework components (React, Vue, Svelte) — see the framework skills
- configuration — see `astro-configuration`

## Core Workflow

When working with an Astro project:

1. Map the project: `src/` layout, `public/` assets, `astro.config.*`, `package.json`, `tsconfig.json`.
2. Determine the rendering context of the file you are touching (static by default; SSR if the project is server-rendered).
3. Locate the page or component; read its frontmatter script first.
4. Identify data flow: `Astro.props` in, `<slot />` composition, global data via imports or content collections.
5. Determine what belongs in the server script vs the template vs a client script.
6. Apply the native mechanism (scoped styles, `class:list`, `set:html`, directives) before reaching for a framework.
7. Verify with type checking and a build (see `astro-verification`).

## Decision Rules

- **Server by default.** Frontmatter (`---`) code runs only on the server, for both SSG and SSR. Anything in the template between `---` and the closing is rendered markup.
- **Component = props + template + optional styles/scripts.** If a UI unit has no props and no slots, it may be a fragment, not a component.
- **Scoped styles by default.** `<style>` in a component is scoped automatically; use `is:global` only for deliberate global CSS.
- **Scripts are processed by default.** `<script>` is bundled and its imports resolved; use `is:inline` when you need the raw script (inline event handlers or third-party snippets).
- **HTML over components.** If plain HTML + CSS + a little script does the job, do not introduce a component framework.
- **`set:html` is a controlled escape hatch.** It injects raw HTML — only use it with sanitized or trusted content, never with unescaped user input.

## Native Astro APIs

- `Astro.props`, `Astro.slots`, `Astro.glob`, `Astro.url`, `Astro.request`, `Astro.cookies`, `Astro.redirect`
- `<slot />`, named slots, slot fallbacks
- `class:list`, `set:html`, `set:text`, `define:vars`, `is:global`, `is:inline`
- `<style>`, `<script>` in `.astro` files
- imports of `.astro`, `.md`, `.mdx`, `.json`, and any Vite-supported module

## Implementation Rules

1. Component names: PascalCase file names (`Card.astro`), lower-kebab or camel for utility files.
2. Keep frontmatter scripts declarative: derive values, then render. No side effects on import where avoidable.
3. Slots with fallback content where a component must render something sensible by default.
4. Pass only the props a component needs — avoid prop drilling through several layers (use composition instead).
5. Use CSS custom properties for theming across component boundaries rather than reaching into another component's DOM.
6. Import components with explicit extensions (`.astro`) or the configured alias; let the bundler resolve the rest.

## Common Patterns

- **Layout pattern:** `BaseLayout.astro` provides `<slot />` and shared `<head>`; pages render into it.
- **Composition over inheritance:** build small components and compose them via props + slots.
- **`class:list`** for conditional class names — cleaner than string concatenation.
- **`Astro.glob`** to import a directory of modules (e.g. all posts) without a manifest file.
- **Fragment pattern:** a component that renders a group of elements with no wrapper for layout flexibility.

## Anti-Patterns

- Putting logic in the template that belongs in the frontmatter script.
- Using a client framework for static markup Astro renders natively (see `astro-native-first`).
- `set:html` on unescaped user content (XSS vector).
- Global `<style>` where scoped styling suffices.
- Heavy client-side state for what is presentational markup.
- Importing a `.astro` component into a framework component unless the integration path is deliberate.

## Edge Cases

- **Scoped style conflicts:** two components with the same class name get distinct compiled classes — rely on it, do not fight it.
- **`set:html` vs `set:text`:** `set:text` escapes; `set:html` does not.
- **Script hoisting:** module scripts are loaded with `type="module"` semantics (deferred); inline handlers need `is:inline`.
- **`define:vars`** serializes frontmatter variables into client scripts/styles — values must be JSON-serializable.
- **Empty frontmatter:** `---` with nothing between is valid and common for pure template components.
- **CSS ordering:** component styles are injected per component; global styles define cross-component defaults.

For details on structure and component authoring, read `references/project-structure.md` and `references/components.md`.

## Version Notes

The concepts above are stable core Astro behavior. Where an API changed across major versions (e.g. content configuration location, Actions availability), the target project's actual version must be checked first via `astro-version-awareness`, and any version-sensitive claim verified via `astro-docs-research`.

## Verification

1. Run Astro type checking (`astro check`).
2. Build the project and confirm the affected pages render.
3. Inspect the rendered HTML for expected markup, classes, and script output.
4. Check the browser console for script errors.
5. Confirm styles apply to the intended components and leak nowhere unintended.
6. Verify any `set:html` content is trusted/sanitized.

## Related Skills

- `astro-architecture` — deciding what the project structure should be.
- `astro-native-first` — checking native Astro before adding dependencies.
- `astro-rendering` — when component behavior depends on SSG/SSR.
- `astro-routing` — pages and URL structure.
- `astro-verification` — post-implementation checks.

## References

- `references/project-structure.md` — full directory layout with file roles.
- `references/components.md` — component authoring: props, slots, styles, scripts, template syntax.
