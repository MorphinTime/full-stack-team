# UI Animation Rules & Principles (Single Source of Truth)

All rules and principles below come directly from `ui-effect-skill.md`.

---

## 19 UI Animation Rules

1. **Exaggeration** – Push motion past real life. Example: A declined card shakes the whole card.
2. **Squash & Stretch** – Objects compress on impact and expand after. Example: Like button squishes when tapped.
3. **Anticipation** – Add a tiny wind-up before the main action starts.
4. **Slow In, Slow Out** – Nothing in real life starts or stops at full speed. Use easing curves.
5. **Follow-through** – Secondary details settle a beat after the main movement.
6. **Arcs** – Objects should move in curved paths, not straight lines.
7. **Timing** – Most UI motion should live between 100–500ms. Too fast feels jarring, too slow feels laggy.
8. **Secondary Action** – Add a small flourish that supports the main action.
9. **Solid Drawing** – Give flat UI elements depth with shadows and perspective.
10. **Origin Awareness** – Menus and elements should grow out from where you tapped, not appear from nowhere.
11. **Staggering** – List items should appear one after another, not all at once.
12. **Frequency of Use** – If something is used 100+ times a day, don't animate it. Keep it instant.
13. **Doherty Threshold (IBM, 1982)** – Respond to user input within 400ms to keep them in flow.
14. **Fitts's Law (1954)** – Bigger and closer targets are easier and faster to hit.
15. **Hick's Law (1952)** – Fewer choices = faster decisions. Reduce options to speed up selection.
16. **Von Restorff Effect (1933)** – The odd one out gets noticed. Highlight the important option.
17. **Peak-End Rule (Kahneman et al., 1993)** – People remember the best moment and the final moment of an experience.
18. **Rubber Banding (Apple iPhone, 2007)** – When you scroll past the end, it stretches and springs back.
19. **Interruptible (Apple WWDC 2018)** – Let users change their mind mid-animation instead of locking them in.

---

## 10 Animation Principles

1. **Squash & Stretch** – Objects compress on impact and expand after, like an "Add to Cart" button that squishes when clicked.
2. **Anticipation / Wind-up** – Add a tiny preparatory movement before the main action. Example: Send button winds up before the message goes out.
3. **Staging the Focus** – Direct the user's attention to the most important element by highlighting it while dimming or de-emphasizing others.
4. **Pose to Pose** – Define clear start and end states, then animate between them. Example: Hover states on furniture cards that shift cleanly between poses.
5. **Follow Through** – Secondary elements keep moving a bit after the main action stops. Example: Cart panel slides in and items settle a beat later.
6. **Slow In, Slow Out** – Objects don't start or stop at full speed. Use easing so motion feels natural instead of robotic.
7. **Moving in Arcs** – Things should travel in curved paths, not straight lines. Example: Product image arcs into the cart icon.
8. **Secondary Action** – Add a small supporting motion that backs up the main one. Example: Vinyl record spins while the play button is pressed.
9. **Snappy Timing** – Make transitions feel responsive by using quicker, tighter timing for feedback and data updates.
10. **Exaggerated Feedback** – Push the response slightly beyond reality to make it noticeable. Example: Heart icon pops with extra scale when liked.

---

## 6 Animation Mistakes & Fixes

> Good motion is invisible — it guides the user without calling attention to itself.

1. **Duration**
   - **Mistake:** 600ms animations feel broken and sluggish.
   - **Fix:** Keep UI motion in the **150–250ms** range. Anything longer reads as slow.
2. **Easing**
   - **Mistake:** Using `linear` easing makes motion look mechanical and unnatural.
   - **Fix:** Use `ease-out` — start fast, settle gently. Nothing in real life moves at a constant speed.
3. **Overshoot**
   - **Mistake:** Adding a spring/bounce to everything, like a dropdown that wobbles +25%. It's playful the first time, annoying by the tenth.
   - **Fix:** Save bounce for celebrations only. Most UI should settle without overshoot.
4. **Origin**
   - **Mistake:** Menus or popovers fade in from the center "out of nowhere."
   - **Fix:** Set `transform-origin` so the element grows from the button or element that opened it.
5. **Reduced Motion**
   - **Mistake:** Ignoring the user's "Reduce Motion" accessibility setting and still flying content around.
   - **Fix:** Honor it — give them a simple fade-in-place instead of a moving animation.
6. **The Jank**
   - **Mistake:** Animating `width` from `12%` → `100%` forces the browser to recalculate layout every frame = 12fps stutter.
   - **Fix:** Animate `transform` instead (`scaleX()`). It stays on the GPU compositor and runs at 60fps.

*Note on duration:* Default everyday UI motion to **150–250ms**. Only exceed it (still within Rule #7's 100–500ms or an exact catalog timing) when a specific catalog effect calls for it (e.g., Card Flip, Notification Bell, Copy Button morph).
