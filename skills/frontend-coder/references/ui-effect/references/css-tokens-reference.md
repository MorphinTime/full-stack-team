# Optional CSS Token Values (Fallback Only)

> **Source policy:** `ui-effect-skill.md` is the single source of truth for all
> rules, effects, and specified timings. Use the values below **only** when a
> concrete easing curve or duration is not specified in `ui-effect-skill.md` and
> you need practical CSS values to implement an effect. These values are
> inspired by the reference project's pure-CSS motion setup and are completely
> generic (no project-specific colors or components).

## Suggested Easing Curves

```css
:root {
  --ease-standard: cubic-bezier(0.22, 1, 0.36, 1);    /* Slow in, slow out */
  --ease-spring: cubic-bezier(0.34, 1.72, 0.56, 1);   /* Expressive spring bounce */
  --ease-spring-soft: cubic-bezier(0.28, 1.48, 0.52, 1); /* Gentle spring settle */
  --ease-press: cubic-bezier(0.2, 0, 0, 1);           /* Snappy impact press */
  --ease-exit: cubic-bezier(0.4, 0, 1, 1);            /* Accelerating exit */
}
```

## Suggested Duration Scale

Lives inside the `100–500ms` guideline from Rule #7 (**Timing**):

```css
:root {
  --dur-instant: 90ms;    /* Press feedback / high-frequency controls */
  --dur-fast: 150ms;      /* Hover / micro state flips */
  --dur-normal: 250ms;    /* Standard UI transitions */
  --dur-emphasis: 340ms;  /* Spring reveals, modals, width morphs */
}
```

## Accessibility Guard (Always Include)

```css
@media (prefers-reduced-motion: reduce) {
  *,
  *::before,
  *::after {
    animation-duration: 0.01ms !important;
    animation-iteration-count: 1 !important;
    transition-duration: 0.01ms !important;
    scroll-behavior: auto !important;
  }
}
```

## Pure-CSS Implementation Notes

- **Use standalone `translate` / `scale` / `rotate`** when an element already has an inline `transform`, so animations never fight positioning or drag transforms.
- **Avoid `animation` name swaps on state toggle**: keep entrance animations on an outer wrapper/slot and selection feedback on the inner element (or on a separate layer) so deselecting an item never replays its entrance animation.
- **Keep animations interruptible**: prefer CSS transitions or cancellable `requestAnimationFrame` loops for scroll/zoom/drag interactions instead of locking users out mid-animation.
- **Prefer a simple fade-in-place** for `prefers-reduced-motion: reduce` users instead of moving/translating content around.
- **Avoid layout jank**: animate `transform` (e.g., `scaleX()` with `transform-origin`) and `opacity` instead of layout properties like `width` so animations stay on the GPU compositor at 60fps.
- **Animate `width` cleanly (only when reflow is required)**: when an intrinsic `width: auto` box must change layout width, measure its inner content with a `ResizeObserver` and transition the outer container's explicit pixel width (skip transition on initial mount) to prevent jumps or clipping.
