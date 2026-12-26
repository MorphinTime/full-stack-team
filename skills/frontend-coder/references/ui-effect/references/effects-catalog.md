# UI Effects & Micro-Interactions Catalog (Single Source of Truth)

Every effect, timing, and behavior below comes directly from `ui-effect-skill.md`.

---

## 20 UI Effects

1. **Toggle Squash** – Toggle knob stretches mid-flight, then lands with a spring bounce.
2. **Hold to Confirm** – Holding a destructive action fills a progress bar; release early and it drains back.
3. **Magnetic Button** – Button leans toward your cursor, with the label leaning slightly further.
4. **Tap Pill Glide** – Navigation pill's leading edge moves first, trailing edge catches up smoothly.
5. **Skeleton Handoff** – Loading shimmer dissolves directly into real content without a visual jump.
6. **Button to Progress** – Button morphs into a progress bar and returns to normal when done.
7. **Origin-Aware Menu** – Context menu expands directly from the click point.
8. **Search Expand** – Search icon unrolls into an input field while shifting neighboring items aside.
9. **Velocity Tilt** – Draggable element tilts proportionally to how fast you drag it.
10. **Liquid Heart** – Like icon fills with sloshing liquid before settling, with the count updating.
11. **Shared-Element Morph** – Compact card expands seamlessly into a full detail view.
12. **Rubber-Band Overscroll** – Scrolling past the edge stretches with damped resistance, then snaps back.
13. **Staggered List Cascade** – List rows enter with a crisp 50ms directional offset delay.
14. **Spring Detent Scrubber** – Timeline gently pulses and ticks at chapter snap points.
15. **Directional Tab Slide** – Content slides left or right to match the tab navigation order.
16. **Toast Swipe & Stack** – Stacked toasts scale with depth and fly off with swipe velocity.
17. **Accordion Reveal** – Accordion height opens smoothly while inner text fades in after a delay to prevent clipping.
18. **Copy-to-Check Morph** – Copy button flips into a checkmark before reverting back.
19. **Parallax Header Collapse** – Hero image scales, blurs, and moves slower than the scrolling content.
20. **Undo Countdown Ring** – Snackbar shows a radial countdown ring for the exact undo window.

---

## 10 High-Craft UI Animations

1. **Toggle Squash** – The toggle knob stretches while it's moving, then snaps back to a round shape when it stops.
2. **Hold to Confirm** – You have to hold down the delete button to confirm. If you release early, nothing gets deleted.
3. **Magnetic Button** – The button subtly pulls itself toward your cursor as you move it closer.
4. **Tab Pill Glide** – The pill-shaped indicator slides smoothly between tabs like Day → Week → Month → Year, with the leading edge moving first and the trailing edge catching up.
5. **Skeleton Handoff** – Loading skeleton blocks morph directly into the actual content card without a visual jump.
6. **Button to Progress** – The same button morphs from "Upload" into a progress bar, then changes to "Open file" when it's done.
7. **Origin-Aware Menu** – The context menu opens from the exact point where you clicked, instead of appearing from nowhere.
8. **Search Expand** – The small search icon expands into a full search bar while shifting other nav items aside.
9. **Velocity Tilt** – The slider tilts more the faster you drag it, giving a sense of momentum.
10. **Liquid Heart** – The heart icon fills up with liquid that sloshes slightly before settling at 100%.

---

## 6 Premium UI Motion Details

1. **Button Press – "Sink, then spring"** – Button scales down to 95% when pressed, then springs back to 100% for tactile feedback.
2. **Pull to Refresh – "Resist the pull"** – Finger drags 100%, but the list only moves 35% to create a sense of resistance.
3. **Rolling Number – "Roll, don't jump"** – Digits animate sequentially with a 100ms stagger instead of jumping instantly. Example: $486 → $529.
4. **Drag to Reorder – "Lift, then make room"** – Dragged item lifts to 105% scale, while other items slide out of the way after a 200ms delay.
5. **Card Expand – "Fast, then slow"** – Uses an ease-out curve over 350ms — starts fast, then slows down at the end for a natural feel.
6. **Success Tick – "Draw the win"** – Circle draws first, then the checkmark appears. Total animation is 470ms to signal completion.

---

## 6 Micro-Interactions That Make Apps Feel Smooth

1. **Add to Cart – "Show where it went"** – The product icon flies in an arc from the button to the cart icon over 500ms, and the badge bumps up to +1.
2. **Submit Button – "Morph, don't swap"** – The button smoothly morphs from a 260px "Send" pill → spinner → checkmark, shrinking to 64px width in 270ms instead of swapping elements.
3. **List Load – "Cascade, don't dump"** – List rows appear one after another with a 70ms stagger between each row, creating a cascading reveal over 633ms.
4. **Swipe Away – "Follow, then fling"** – The card follows your finger, tilts 12°, then flicks off-screen with accelerating motion over 767ms.
5. **Card Flip – "Flip with depth"** – The card rotates 180° from Spanish to English, lifting 8% mid-flip to simulate physical depth over 600ms.
6. **Notification Bell – "Swing, then settle"** – The bell icon swings ±24° when tapped and settles in 760ms with a damped oscillation, while the red badge appears.

---

## 6 Small Motions That Make an App Feel Finished

1. **Copy Button – "Morph, don't swap"** – The icon morphs from a copy symbol to a checkmark while the button widens by 36px over 800ms instead of swapping elements.
2. **Text Field – "Float, don't vanish"** – The placeholder text floats up into a smaller label (20px → 14px) when you start typing, with the underline drawing out from the center.
3. **Checkout Steps – "Draw, fill, wake"** – The progress line fills in 400ms, the checkmark draws on the completed step, and the next step "wakes up" to show it's active.
4. **Map Pin – "Drop, then bounce"** – The pin drops onto the map in 200ms with two small bounces and a ripple effect, then the "Pickup here" tooltip appears.
5. **Delete – "Fly into the bin"** – The deleted row flies into the trash icon over 400ms, and the rest of the list smoothly closes the gap.
6. **Photo Viewer – "Follow, then return"** – The photo follows your finger 1:1 as you drag it down, then springs back to its original thumbnail position when you release.
