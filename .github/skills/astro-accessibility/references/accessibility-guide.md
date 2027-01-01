# Accessibility Guide

## Semantic structure

- Landmarks: `<header>`, `<nav>`, `<main>`, `<footer>` (one `main` per page).
- One `h1` per page; heading levels descend without skipping.
- Lists for list content (`ul`/`ol`); tables only for tabular data with headers.

## Images

- Meaningful: descriptive `alt` ("Diagram of the request flow", not "image123.png").
- Decorative: `alt=""` (empty) — the attribute must exist.
- Complex (charts): summarize in `alt` and provide the data another way.
- SVG: `role="img"` + `aria-label`; decorative icons `aria-hidden="true"`.

## Forms

- Every input has a label (visible preferred): `<label for="id">` or wrapping.
- Errors: text + `aria-describedby`; summary with `role="alert"`.
- Required/format hints announced; not color-only.
- Buttons describe action; icon-only buttons get `aria-label`.

## Keyboard and focus

- All interactive elements reachable and operable by keyboard (native elements do this for free).
- Visible focus indicator; never `outline: none` without replacement.
- Logical tab order (source order by default — don't fight it).
- Modals/dialogs: use `<dialog>` or trap focus + restore on close; Escape closes.
- Focus moves after navigation (view transitions: to the new `h1`).

## ARIA

- Default to native semantics; add ARIA only for custom widgets (tabs, comboboxes, accordions).
- `role` changes semantics — use only when the native element does not exist.
- Live regions (`aria-live="polite"`) for dynamic updates; do not over-announce.

## Motion

```css
@media (prefers-reduced-motion: reduce) {
  * { animation-duration: 0.01ms !important; transition-duration: 0.01ms !important; }
}
```

- View transitions: provide a reduced-motion variant (verify the version's API — `astro-navigation`).
- Auto-playing media: `prefers-reduced-motion` + user control.

## Contrast and typography

- Text 4.5:1; large text 3:1; UI components 3:1 (WCAG AA).
- No font sizes below ~16px for body text; readable line lengths.

## Testing

1. Automated: axe via Lighthouse/extension.
2. Keyboard-only pass on every page.
3. Screen reader spot pass (VoiceOver/NVDA) on key flows.
4. Zoom to 200% and 400% — no content loss.
5. Focus visible through the whole flow.
