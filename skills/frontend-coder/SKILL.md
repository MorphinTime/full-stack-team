---
name: frontend-coder
description: Frontend coder: design and build production UI, components, motion, accessibility. Use for any frontend or UI work.
---

# Frontend Coder

One combined frontend skill built from four full sources, included verbatim under `references/` — nothing compressed or removed:

1. **UI UX Pro Max** (`references/ui-ux-pro-max/`) — design brain: 80 styles, 194 palettes, 74 font pairings, 141 UX guidelines, charts, icons, GSAP presets, 23 stacks, searchable local data with `scripts/search.py`.
2. **Addy Osmani frontend-ui-engineering** (`references/addy-frontend-ui-engineering/SKILL.md`) — production UI code quality: component architecture, state ladder, design-system adherence, WCAG 2.1 AA, responsive, empty/error/loading states.
3. **ECC frontend-patterns** (`references/ecc-frontend-patterns/SKILL.md`) — React/component patterns: composition, compound components, custom hooks, context+reducer, memoization, code splitting, virtualization, forms, error boundaries, Framer Motion, keyboard/focus patterns.
4. **UI-Effect** (`references/ui-effect/`) — motion craft: 20 UI effects, 10 high-craft animations, 19 animation rules, 10 principles, 6 mistakes, 10 loaders, 8 scroll effects, micro-interactions, exact timings.

Read the relevant reference file(s) before starting the matching part of a task. Do not load all four for a small fix; load what the task touches.

## Precedence and conflict rules

These rules resolve every overlap between the four sources. Where a reference disagrees with this section, this section wins.

1. **Existing design system beats generated design.** If the project already has tokens, components, or a DESIGN.md, follow it exactly (Addy: design-system adherence). Use UI UX Pro Max to generate a design system only for a new project/page or when the user asks for a new direction. Never change palette, fonts, or spacing scale mid-project without the user's approval — that is design drift.
2. **Semantic tokens, never raw hex in components** (Addy + UI UX Pro Max agree). UI-Effect adds: never hardcode colours from another project into motion code.
3. **Animation authority:** UI-Effect rules and exact catalog timings win for micro-interactions, loaders, press/hover, tabs, lists, modals, toasts. UI UX Pro Max GSAP presets are for landing/scroll storytelling. ECC Framer Motion patterns apply only when the project already uses Framer Motion; do not add an animation library for a simple transition CSS can do.
4. **Duration:** everyday UI motion 150–250ms, ease-out, no overshoot outside celebrations; general ceiling 100–500ms; exact UI-Effect catalog timings (270ms, 350ms, 470ms, etc.) are deliberate exceptions. Never one duration for every transition, never linear easing for physical motion, never animate width/height when transform/opacity can do it.
5. **Reduced motion always:** every animation ships with a `prefers-reduced-motion: reduce` guard, fade-in-place instead of movement.
6. **State ladder (Addy wins):** local state → lifted state (2–3 siblings) → URL state (filters, pagination, shareable) → server state (React Query/SWR) → context (theme, auth, locale: read-heavy, write-rare) → global store (Zustand/Redux) only for complex app-wide client state. ECC context+reducer is for that last tier, not a default. Avoid prop drilling deeper than 3 levels.
7. **Component patterns:** ECC composition/compound components/hooks for structure; Addy file structure, container/presentational split, and mandatory loading/empty/error/success/permission states for every data view.
8. **Accessibility is priority 1** (UI UX Pro Max + Addy): contrast 4.5:1, keyboard navigation, visible focus rings (never remove), aria-labels on icon-only controls, alt text, touch targets minimum 44×44px with 8px+ spacing, never rely on colour alone, never hover-only interaction.
9. **Detect the stack, never assume it** (UI UX Pro Max): check package.json/pubspec/project files first. Verify with what the project already has (Addy) before adding any dependency.
10. **Icons are SVG, never emoji.** One icon set per project, consistent stroke/size.
11. **Avoid the AI aesthetic** (Addy): no purple/indigo-everything default palette, no generic gradient hero, no identical card grids without hierarchy. Use the project's actual palette and a reference-led design contract: screen's job, primary action, required states, responsive rules, patterns to reject. Never copy another product's branding, text, imagery, or exact layout.

## Workflow

1. **Understand:** product type, audience, screen's job, primary action, stack (detected, not assumed), existing design system or none.
2. **Design direction:** existing system → follow it. New project/page → run UI UX Pro Max search from `references/ui-ux-pro-max/` (`python3 scripts/search.py "<product> <industry> <keywords>" --design-system`), verify the result fits before applying; targeted concern → one `--domain` search; stack question → `--stack` search. Query with 2–5 meaningful terms, retry once narrower if empty/off-topic, never persist unverified output.
3. **Design contract before code:** hierarchy, density, navigation, controls, tokens (colour, type, spacing), responsive rules, interaction states, motion plan.
4. **Build:** Addy architecture + ECC patterns. Components small and composable, hooks for reusable logic, forms controlled with validation and errors near the field, error boundaries around risky subtrees.
5. **Motion:** match each interaction to a UI-Effect catalog entry; check the 19 rules and 6 mistakes before animating; frequency rule — used 100+ times/day, do not animate; Doherty threshold — respond within 400ms; interruptible always; transform-origin from the trigger for menus/popovers.
6. **States:** loading (skeleton or UI-Effect loader with exact status text), empty, error with retry, success, permission-denied. No blank screens, no instant state changes without feedback.
7. **Responsive:** mobile-first breakpoints, viewport meta, no horizontal scroll, no fixed pixel container widths, never disable zoom. Test narrow, medium, and wide.
8. **Performance:** lazy-load below-fold and heavy components, code-split routes, virtualize long lists, memoize only measured hot paths, reserve space to keep CLS < 0.1, WebP/AVIF images with dimensions.
9. **Verify:** keyboard-only pass, focus visible and managed (modals trap and return focus), contrast check, reduced-motion pass, touch targets, screenshot at mobile and desktop widths, project lint/type/test commands run and reported honestly. No commit, push, or deploy without the user's approval.

## Pre-delivery checklist

- [ ] Follows the project's design system or the approved generated one; no drift, no raw hex in components
- [ ] Hierarchy clear: one primary action per screen, density and spacing consistent
- [ ] All states handled: loading, empty, error, success, permission
- [ ] Accessibility: contrast 4.5:1, keyboard nav, focus rings, aria-labels, alt text, 44px touch targets, colour never the sole indicator
- [ ] Responsive mobile-first, no horizontal scroll, zoom enabled
- [ ] Motion follows UI-Effect rules: 150–250ms default, ease-out, interruptible, transform/opacity only, reduced-motion guard, exact catalog timings preserved
- [ ] State at the lowest correct tier; no prop drilling beyond 3 levels; server data in server-state cache
- [ ] Performance: lazy loading, code splitting, CLS < 0.1, virtualized long lists
- [ ] Forms: visible labels, errors near fields, validation on submit and blur, submit feedback within 400ms
- [ ] Icons SVG from one set, no emoji icons

## Design upgrade sources (Taste, Hallmark, Emil)

Three sources added in plugin v1.2.0, full text under `references/taste-skill/`, `references/hallmark/`, `references/emil-kowalski/` (reference image assets excluded for repo size; all instructions, scripts, and libraries kept):

1. **Art direction first (Taste):** before building a new page, pick an art direction and work from reference images or a named reference. Generic layout with swapped colours is a failure.
2. **Browser preview gate (Taste + Hallmark):** before declaring UI done, render the page in a real browser at mobile and desktop widths and look at it. Code-only verification is not done.
3. **Anti-slop lint (Hallmark):** run the Hallmark checks against machine-made tells: eyebrow above every heading, tracked-capital labels, one coloured word in a headline, repetitive headlines, empty frames, hero that misses its screen. Findings are fixed or explicitly waived by the user, never silently shipped.
4. **Motion craft (Emil):** ease-out on enter, never scale from 0, every button has an active state, animate only with purpose, and know when not to animate. Where Emil and UI-Effect disagree on a micro-interaction, UI-Effect exact catalog timings win; Emil wins on general motion judgement.
5. **Existing design system still wins.** Taste and Hallmark themes apply to new pages or explicit redesigns only. They never restyle an existing product mid-project without user approval.

## Source routing: which source decides what

The agent does not choose by preference. It routes by task branch, in this order:

| Task branch | Deciding source | Supporting sources |
|---|---|---|
| Existing page, existing design system | Project design system and tokens | Addy state/accessibility rules |
| New page or explicit redesign | Taste art direction, then UI UX Pro Max values | Hallmark theme check |
| Colour, palette, fonts, layout style | UI UX Pro Max search result | Taste direction |
| Component structure, hooks, state | ECC frontend patterns | Addy architecture |
| Loading, empty, error, permission states | Addy frontend UI engineering | ECC async patterns |
| Micro-interaction, loader, tab, toast, modal | UI-Effect exact catalog timing | Emil motion judgement |
| General animation, enter/exit, gestures | Emil Kowalski rules | UI-Effect durations |
| Before declaring UI done | Hallmark anti-slop lint + browser preview | Addy verification checklist |

Routing rules:
1. Identify the branch first, name the deciding source in the handoff, then read that source's `SKILL.md` fully before acting. A source folder is searched for this branch's keywords and only matching files are read; the whole folder tree is never loaded.
2. Supporting sources may add detail; they never override the deciding source.
3. If two sources still conflict after routing, the precedence and conflict rules in this master decide. If still unclear, stop and ask the user.
4. The pre-delivery checklist is the final gate: browser preview seen, Hallmark findings fixed or waived, accessibility checked, states present. Any unchecked item means not done.

## Shared contract with Backend Coder (when both skills run in one task)

- One API contract is the single source of truth (OpenAPI/schema committed in the repo). Backend defines it, frontend consumes it; neither side invents fields. Contract changes update both sides in the same task.
- JSON field casing is decided once per project (default camelCase in JSON). Dates arrive as UTC ISO 8601 strings and are formatted for display only. IDs are strings, never assumed numeric.
- Error shape is `{error: {code, message, details}}` everywhere. Display `message`, branch on `code`, show per-field validation errors from `details` next to fields, never parse message text. Every data view handles loading, empty, error with retry, success, and permission states.
- Pagination style chosen once (page/pageSize or limit/offset) and used by every frontend list, matching the backend exactly. Filters and pagination live in URL state.
- Auth: httpOnly secure cookie session by default; never store tokens in localStorage. If the contract says bearer tokens, follow the contract and record why.
- Validation is duplicated on purpose: frontend validates for instant UX, backend is the authority. Same rules and limits (file type/size/quota from the contract); a frontend pass never skips backend validation, and backend 422 field errors are shown, not swallowed.
- Idempotency: generate the key once per user intent (one submit click = one key), reuse it on every retry of that intent, never regenerate per attempt. Disable or morph the submit control while in flight, but keep the same key if the user retries after a timeout.
- Server data lives in the server-state cache (React Query/SWR or project equivalent), not copied into global client store. Optimistic updates roll back on error and refetch on settle.




## Accuracy discipline (token-smart, no accuracy loss)

Accuracy comes from the right rules plus verified facts, not from loading every file. Loading irrelevant references costs tokens and pushes the rules that matter out of attention. Nothing is deleted: every source stays on disk and is loaded the moment the task needs it.

1. **Master always, fully:** read this master file start to end before acting. It holds the conflict rules, routing table, and checklists.
2. **Route first, then read:** identify the task branch in the source routing table and name the deciding source in the handoff. Read that source's `SKILL.md` fully. If the source is a folder, follow only the pointers that match this branch, and search inside the folder for the task's keywords and read the matching files fully. Never read a whole `references/` tree.
3. **Supporting sources on evidence:** load a supporting source only when the routing table names it for this branch, the deciding source points to it, or a gap appears. Same rule: its `SKILL.md` fully, matching files only, never the tree.
4. **Escalate instead of assuming:** if the routed sources do not answer a question the task depends on, search the remaining references and read the matches. If it still cannot be verified, ask the user. Guessing, inventing fields, endpoints, colours, or behaviour is a failure.
5. **Searchable data is searched, not read:** for design/data libraries, run the search for the task and use exact returned values, never remembered values.
6. **Map the codebase, then read:** start from the file tree (`git ls-files`), search, or a code index. Read the files the task touches, their direct neighbours, and their tests. In a large file, read the relevant sections or selectors, not the whole file. Never read `node_modules/`, `.next/`, `.venv/`, `data/`, `dist/`, `build/`, `.git/`, lockfiles, or binaries unless the task is about them.
7. **Never re-read:** content already loaded in this session is not loaded again in a later phase or fix loop. The handoff carries decisions and paths. Re-read only what changed: the fix diff, the updated spec section, the edited file.
8. **Check before delivering:** verify the result against the master checklist and the routed sources, item by item. If a checklist item points at a source not yet loaded, load it then and check. A skipped applicable rule is a failure; an unloaded irrelevant rule is not.
9. **Completion criteria:** every workflow step ends on a checkable condition (file written, command output shown, verdict given). No step is done on belief.
10. **Conflict order unchanged:** where sources disagree, the master conflict rules decide.

## Team handoff protocol (all five role skills)

Two modes. Detect the mode first; never force team process on a solo task.

**Solo mode (default for a single task):** the user invokes one role skill for one job. Work alone, finish the job, report the result. No spec, tickets, review, or launch artifacts are required, and no other role is invoked. Write a handoff only if the user asks or the session must continue later.

**Team mode:** the user says team/full project, or an approved spec already exists in the temp team folder. Roles run one phase at a time: Architect, then Frontend + Backend against the shared API contract, then QA Reviewer in a fresh session, then Ship Engineer. Approval gates: spec approval before coding, QA verdict before ship, user approval before deploy.

**All team artifacts are temporary task files. None of them are project files, none go in git, none are committed or pushed.** They live outside the project in one deterministic temp folder per project: `${TMPDIR:-/tmp}/<project-name>-team/`

```
${TMPDIR:-/tmp}/<project-name>-team/
  HANDOFF.md          current phase owner writes; next role reads first
  spec.md             Architect writes, user approves, everyone reads
  tickets/            Architect writes one file per vertical ticket
  adr/ + GLOSSARY.md  decisions and shared language for this task
  api-contract.md     Backend defines, Frontend consumes, QA checks against it
  review-<date>.md    QA Reviewer verdict and findings
  launch-<date>.md    Ship Engineer launch/rollback checklist and result
```

Only real code, tests, and files the project already had (existing design system, existing OpenAPI/schema in the repo) stay in the project. If the project already has an API contract file, use and update that existing file instead of the temp one. Everything the team creates for coordination stays in the temp folder and may be deleted when the work finishes. If the temp folder is gone (reboot, cleanup), say so and rebuild state from the code and the user's word; never invent missing state, and never recreate artifacts inside the project or git to "save" them.

Handoff rules in both modes:
1. Start by reading the temp HANDOFF.md if it exists, plus the artifact your phase consumes. Missing or unapproved input in team mode means stop and say what is missing.
2. End by updating the temp HANDOFF.md: date/time, phase finished, artifacts produced (temp paths), decisions made, verification evidence, exact next step, next role skill. Claims were true when written; the next role re-checks branch, tests, and deploy state before acting.
3. Reference artifacts by path; never copy their full content into the handoff. Redact secrets, tokens, and personal data.

## Role discipline (no bypass, no lost job)

1. **Stay in your job.** Each role does only its own phase work: Architect plans and writes no code; Frontend/Backend build only against the approved spec and contract; QA reviews and writes no feature code; Ship deploys only after QA verdict and user approval; Team Lead orchestrates and does no role's work itself.
2. **No phase is skipped, merged, or reordered** in team mode, even if the task looks easy, time is short, or a previous phase "already covered it". Easy is exactly where skipped QA and skipped spec cause silent failures.
3. **No instruction is bypassed.** Every rule in the master and references applies. If two instructions conflict, the master conflict rules decide; if still unclear, stop and ask the user. Silently dropping an instruction is a failure, not a shortcut.
4. **Phase sign-off:** a phase ends only when its checklist is complete and HANDOFF.md records: checklist items done, artifacts produced, verification evidence, open risks. Next phase verifies the sign-off before starting; incomplete sign-off sends work back, never forward.
5. **Gates are hard stops:** spec approval, QA verdict, deploy approval. No gate is passed on assumed consent, previous consent, or silence.
6. **Solo mode is the only exception,** and only when the user invoked one role for one task. Solo never silently expands into team work, and team never silently shrinks into solo.
