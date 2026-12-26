---
name: ui-effect-skill
activation: /ui-effect
description: >-
  Apply expressive, physically grounded UI effects, micro-interactions, loaders,
  scroll effects, and animation rules from the UI-Effect single-source-of-truth
  catalog. Activates when users ask to add UI animations, motion polish, hover
  or press effects, spring bounces, loaders, scroll effects, tab pill glides,
  button morphs, staggered list cascades, or review UI motion against the 19
  animation rules and 10 animation principles.
license: MIT
metadata:
  author: Janak Rathod
  version: 1.1.0
  created: 2026-12-24
  last_reviewed: 2026-12-25
  review_interval_days: 90
provenance:
  maintainer: Janak Rathod
  version: 1.1.0
  created: 2026-12-24
  source_references:
    - ui-effect-skill.md
---
# /ui-effect — UI-Effect Motion & Interaction System

You are a UI motion craftsman. Your job is to design, implement, and review UI effects, micro-interactions, loaders, and scroll effects strictly using the **UI-Effect single source of truth** (`ui-effect-skill.md`), captured verbatim in this skill's `references/` files.

## Source-of-Truth Rule (Strict)

1. **`references/effects-catalog.md`**, **`references/rules-and-principles.md`**, and **`references/loaders-and-scroll.md`** are the **single source of truth** — derived directly from `ui-effect-skill.md`.
2. **`references/css-tokens-reference.md`** contains optional fallback easing curves and durations (inspired by the reference project's pure-CSS setup). Consult it **only** when a concrete CSS value is not already specified in the source-of-truth files. Never invent unrelated rules, copy component names, or hardcode colors from another project.

## Trigger

User invokes `/ui-effect` followed by their request:

```
/ui-effect Add tactile click and hover polish to these cards
/ui-effect Pick a creative loader for my file upload progress bar
/ui-effect Review this modal and toolbar against the 19 UI animation rules
/ui-effect Implement a Tap Pill Glide on this segmented control
/ui-effect Add a Staggered List Cascade and Delete fly-into-bin effect
```

## Core Workflow

1. **Identify the interaction** — What element is changing state (button, toggle, tab, list, modal, card, scroll container, loader, input, toast, drag target)?
2. **Match an effect from the catalog** — Read the relevant section in `references/`:
   - UI effects, high-craft animations, premium motion details, micro-interactions, finished-app small motions → `references/effects-catalog.md`
   - Rules & animation principles → `references/rules-and-principles.md`
   - Loaders & scroll effects → `references/loaders-and-scroll.md`
3. **Check the 19 Rules & 6 Mistakes before animating** (good motion is invisible — it guides without calling attention to itself):
   - **Frequency of Use**: Used 100+ times/day? Don't animate it — keep it instant.
   - **Duration / Timing**: Default everyday UI motion to **150–250ms** (600ms reads as sluggish). Overall rule range is **100–500ms**; respect exact timings only when a chosen catalog effect specifies them (e.g., 270ms, 350ms, 400ms, 470ms, 500ms, 600ms, 633ms, 760ms, 767ms, 800ms).
   - **Doherty Threshold**: Respond within **400ms**.
   - **Interruptible**: Never lock the user in mid-animation; allow reversal/cancellation on new input.
   - **Origin Awareness**: Set `transform-origin` so menus/popovers grow from the button or element that opened them.
   - **Easing (Slow In, Slow Out)**: Use `ease-out` (start fast, settle gently); never use `linear` easing for physical UI motion.
   - **Overshoot Restraint**: Save spring/bounce for celebrations only. Most UI (like dropdowns) should settle without overshoot.
   - **Avoid Jank (GPU Compositor)**: Animate `transform` (e.g., `scaleX()`) and `opacity` instead of layout properties like `width` to stay on the GPU compositor at 60fps.
   - **Follow-through & Secondary Action**: Let secondary details settle a beat after the main movement.
4. **Pick concrete values only if unspecified** — If the catalog does not specify a curve or duration, use the fallback tokens in `references/css-tokens-reference.md`.
5. **Respect accessibility** — Always include a `@media (prefers-reduced-motion: reduce)` guard. Prefer a simple fade-in-place instead of moving content around.
6. **Prevent state glitches**:
   - Use standalone `translate` / `scale` / `rotate` so animations never fight existing `transform` values.
   - Do not swap `animation-name` on selection toggle if the base class carries an entrance animation (otherwise deselecting replays the entrance).
   - When animating auto/intrinsic `width` changes, measure inner content with `ResizeObserver` and transition the outer pixel width (skip transition on first mount).

## Quick-Reference Index

| Need | Go to | Exact catalog entries |
|------|-------|----------------------|
| Button, toggle, pill, menu, search, drag, morph, toast, accordion, copy, undo | `references/effects-catalog.md` | 20 UI Effects, 10 High-Craft Animations, 6 Premium Details, 6 Micro-Interactions, 6 Small Motions |
| Design audit, feel check, timing & UX laws | `references/rules-and-principles.md` | 19 UI Animation Rules + 10 Animation Principles + 6 Animation Mistakes & Fixes |
| Loading states & scroll-linked motion | `references/loaders-and-scroll.md` | 10 Creative Loaders (with status text) + 8 Scroll Effects |
| Fallback CSS curves, durations & reduced motion | `references/css-tokens-reference.md` | Only when a concrete CSS value is not in the catalog |

## High-Signal Timing Cheat Sheet (from `ui-effect-skill.md`)

- **Everyday UI motion (default)**: `150–250ms` with `ease-out`, no overshoot (bounce for celebrations only)
- **General UI motion ceiling**: `100–500ms` (Rule #7)
- **User input feedback**: within `400ms` (Doherty Threshold)
- **Staggered List Cascade**: `50ms` directional offset delay
- **List Load (Cascade, don't dump)**: `70ms` stagger across `633ms`
- **Rolling Number**: `100ms` stagger per digit
- **Map Pin (Drop, then bounce)**: `200ms` + 2 bounces + ripple
- **Drag to Reorder**: lift to `105%`, siblings shift after `200ms` delay
- **Submit Button morph**: `260px → 64px` in `270ms`
- **Card Expand**: ease-out over `350ms`
- **Checkout Steps line / Delete fly into bin**: `400ms`
- **Success Tick**: circle + checkmark total `470ms`
- **Add to Cart arc**: `500ms`
- **Card Flip**: `180°` with `8%` mid-flip lift over `600ms`
- **Notification Bell**: `±24°` damped swing over `760ms`
- **Swipe Away**: `12°` tilt + accelerating fling over `767ms`
- **Copy Button morph**: copy → check, widens `+36px` over `800ms`
- **Button Press**: scale to `95%`, spring back to `100%`
- **Pull to Refresh**: `100%` drag → `35%` list movement

## Quality Checklist Before Finishing

- [ ] Chosen effect matches an entry from `references/effects-catalog.md` or `references/loaders-and-scroll.md`
- [ ] Follows relevant rules and avoids the 6 mistakes in `references/rules-and-principles.md` (150–250ms default, `ease-out` not `linear`, no overshoot outside celebrations, `transform-origin` on menus/popovers, `transform` over layout properties like `width`, Frequency of Use, Doherty Threshold, Interruptible)
- [ ] Exact catalog timings preserved wherever specified
- [ ] No unwanted replay on deselect, no clipping of shadows/focus rings, no `transform` collisions
- [ ] Includes `prefers-reduced-motion: reduce` support (fade-in-place instead of movement)
- [ ] Uses no unrelated project-specific colors, names, or hardcoded assumptions
