# Components

## Anatomy of an `.astro` component

```astro
---
// 1. FRONTMATTER SCRIPT — runs on the server only
import Base from '../layouts/Base.astro';
const { title, items = [] } = Astro.props;
const visible = items.filter((i) => i.published);
---

<!-- 2. TEMPLATE — rendered markup -->
<section>
  <h1>{title}</h1>
  <ul>
    {visible.map((item) => <li>{item.name}</li>)}
  </ul>
  <slot name="footer">Fallback footer</slot>
</section>

<style>
  /* 3. STYLES — scoped to this component by default */
  h1 { color: var(--accent); }
</style>

<script>
  // 4. CLIENT SCRIPT — bundled, type=module; runs in the browser
  console.log('hydrated behavior');
</script>
```

## Props

- Declared and typed via `Astro.props`; no runtime declaration needed, but TypeScript interfaces give `astro check` full power.
- Destructure with defaults at the top of the frontmatter.
- `Astro.props` is the only way data enters a component; do not read files or globals inside the template.

## Slots

- `<slot />` renders children passed to the component.
- Named slots: `<slot name="footer" />` matches `<div slot="footer">…</div>` in the parent.
- Fallback content renders when the slot is empty.
- `Astro.slots.has('name')` / `Astro.slots.render('name')` for conditional or transformed slot content (e.g. rendering a slot into a string).

## Template syntax

- JSX-like expressions `{expr}` — values, arrays (`map`), ternaries, `&&` conditionals.
- Comments: `<!-- HTML comment -->` (rendered) vs `{/* JS comment */}` (not rendered).
- Attributes: dynamic `attr={value}`, spread `{...props}`, boolean `disabled={flag}`.
- `class:list` — conditional classes: `class:list={['card', { active }]}`.
- `set:html={content}` — inject raw HTML (trusted content only).
- `set:text={content}` — inject escaped text.
- `define:vars={...}` — pass frontmatter values to `<style>` and `<script>` blocks.
- Fragments: `<>…</>` to return multiple top-level elements.

## Styles

- `<style>` is scoped automatically: the compiler adds a class to selectors.
- `<style is:global>` opts out of scoping.
- `<style lang="scss">` / `lang="stylus"` etc. work when the preprocessor is installed.
- Global CSS imports in frontmatter: `import '../styles/base.css';`.
- CSS custom properties flow across component boundaries; class-based styling does not.

## Scripts

- Default `<script>`: bundled, deduped, `type="module"`, imports resolved, runs after HTML parse (deferred).
- `<script is:inline>`: emitted raw — use for inline event handlers (`onclick` attributes) or third-party snippets that must not be transformed.
- `<script hoist>` is the historical opt-in form of bundling; current versions bundle by default.

## Data loading

- `Astro.glob('./posts/*.md')` imports all matching modules; results are typed when schemas are available.
- Direct imports: `import data from '../data.json'`.
- Server-side fetch belongs in the frontmatter, not in a client script.
