# Markdown and MDX

## Markdown pages

`src/pages/**/*.md` files become pages:

```markdown
---
title: Hello
layout: ../layouts/BlogLayout.astro
---
# Hello
```

- Frontmatter is YAML; `layout` (a `.astro`/`.mdx` component with `<slot />`) wraps the content.
- The page URL follows the file path; frontmatter fields are available as `frontmatter.*`.

## Markdown config

```js
// astro.config.mjs
markdown: {
  syntaxHighlight: 'shiki',          // 'shiki' | 'prism' | false
  shikiConfig: { theme: 'github-dark' },
  remarkPlugins: [...],
  rehypePlugins: [...],
  gfm: true,
  smartypants: true,                 // verify option name per version
}
```

- Syntax highlighting is built-in; themes configurable.
- `remarkPlugins`/`rehypePlugins` extend parsing/HTML processing (npm plugins or local functions).
- Config surface has changed across majors — verify field names for the installed version.

## MDX

Requires `@astrojs/mdx` integration.

```js
import mdx from '@astrojs/mdx';
export default defineConfig({ integrations: [mdx()] });
```

- `.mdx` files: Markdown + JSX + frontmatter; can import components and use them inline.
- Layouts: `layout` frontmatter or the `components` prop when rendering MDX via a component.
- `components` mapping lets you replace HTML elements with components (e.g. custom `a`, `img`).
- MDX pages and collection entries are supported; collection MDX entries render with the same APIs as Markdown entries.

## When MDX vs Markdown

| Need | Use |
| --- | --- |
| Plain prose, code, lists | Markdown |
| Interactive/component content inside the document | MDX |
| Trusted-ish authoring (public contributors) | Markdown (MDX executes components — treat untrusted MDX as code) |

## Rendering content

- For pages: the file itself renders.
- For collection entries and MDX content: use the collection rendering API (`references/content-collections.md`).

## Security

- Raw HTML in Markdown is allowed by default; `rehype-sanitize` or similar is required to make untrusted content safe (`astro-security`).
- MDX executes imported components — never render untrusted MDX.
