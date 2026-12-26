---
name: frontend-coder
description: Frontend coder: design and build production UI, components, motion, accessibility, solo, or as Frontend phase in team.
---

# Frontend Coder

One combined frontend skill built from seven full sources, included verbatim under `references/` — nothing compressed or removed:

1. **UI UX Pro Max** (`references/ui-ux-pro-max/`) — design brain: 80 styles, 194 palettes, 74 font pairings, 141 UX guidelines, charts, icons, GSAP presets, 23 stacks, searchable local data with `scripts/search.py`.
2. **Addy Osmani frontend-ui-engineering** (`references/addy-frontend-ui-engineering/SKILL.md`) — production UI code quality: component architecture, state ladder, design-system adherence, WCAG 2.1 AA, responsive, empty/error/loading states.
3. **ECC frontend-patterns** (`references/ecc-frontend-patterns/SKILL.md`) — React/component patterns: composition, compound components, custom hooks, context+reducer, memoization, code splitting, virtualization, forms, error boundaries, Framer Motion, keyboard/focus patterns.
4. **UI-Effect** (`references/ui-effect/`) — motion craft: 20 UI effects, 10 high-craft animations, 19 animation rules, 10 principles, 6 mistakes, 10 loaders, 8 scroll effects, micro-interactions, exact timings.

5. **Taste Skill** (`references/taste-skill/SKILL.md`) — art direction first, reference-led design, browser preview gate.
6. **Hallmark** (`references/hallmark/SKILL.md`) — anti-AI-slop lint and theme discipline.
7. **Emil Kowalski** (`references/emil-kowalski/`, sub-skills only, no root file) — motion craft. Route inside it: general motion judgement `emil-design-eng/SKILL.md`, gestures `gestures/SKILL.md`, performance `animation-performance/SKILL.md`, vocabulary `animation-vocabulary/SKILL.md`, review `review-animations/SKILL.md`, native `mobile-native/SKILL.md` / `write-swift/SKILL.md`.

Route first using the source routing table below. Never load all seven; load the deciding source for the branch you are on.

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

1. **Art direction first (Taste):** before building a new page, pick an art direction and work from reference images or a named reference. Reference image assets are excluded from this pack: use a user-supplied image, a named reference, or Taste library search; if none is available, state that limitation and proceed from the named direction, never invent a reference. Generic layout with swapped colours is a failure.
2. **Browser preview gate (Taste + Hallmark):** before declaring UI done, render the page in a real browser at mobile and desktop widths and look at it. Code-only verification is not done.
3. **Anti-slop lint (Hallmark):** single-component exemption: a change to one component or property with no layout, headline, theme, or section change (colour, spacing, icon, motion timing) does not load Hallmark; master pre-delivery checklist plus browser/screenshot check decides, and Hallmark is marked `n/a: single-component change` in the report. Existing page with layout/headline/section change, including adding a form or a new page region: lint only, Hallmark `SKILL.md` plus its gates section, not the full build flow. A new element inside an existing section with no layout/headline/theme change stays under the single-component exemption. Hallmark precedence: this master wins over Hallmark's own existing-design refusal; lint findings that require a stamp, theme, or restyle of an existing system are waived automatically and recorded `waived: existing system wins`, never fixed by drifting the design. New page or explicit redesign: full flow. Run the Hallmark checks against machine-made tells: eyebrow above every heading, tracked-capital labels, one coloured word in a headline, repetitive headlines, empty frames, hero that misses its screen. Findings are fixed or explicitly waived by the user, never silently shipped.
4. **Motion craft (Emil):** ease-out on enter, never scale from 0, every button has an active state, animate only with purpose, and know when not to animate. Where Emil and UI-Effect disagree on a micro-interaction, UI-Effect exact catalog timings win; Emil wins on general motion judgement.
5. **Existing design system still wins.** Taste and Hallmark themes apply to new pages or explicit redesigns only. They never restyle an existing product mid-project without user approval.

## Source routing: which source decides what

The agent does not choose by preference. It routes by task branch. A task may match several rows: route each part separately, one branch source at a time.

| Task branch | Deciding source | Supporting source (pointer, load on evidence) |
|---|---|---|
| Existing page, existing design system | Project design system and tokens | `references/addy-frontend-ui-engineering/SKILL.md` |
| New page or explicit redesign | `references/taste-skill/SKILL.md`, then UI UX Pro Max values | `references/hallmark/SKILL.md` theme check |
| Colour, palette, fonts, layout style | `references/ui-ux-pro-max/SKILL.md` search result | `references/taste-skill/SKILL.md` |
| Component structure, hooks, state | `references/ecc-frontend-patterns/SKILL.md` | `references/addy-frontend-ui-engineering/SKILL.md` |
| Loading, empty, error, permission states | `references/addy-frontend-ui-engineering/SKILL.md` | `references/ecc-frontend-patterns/SKILL.md` |
| Forms and validation UX | `references/addy-frontend-ui-engineering/SKILL.md` | `references/ecc-frontend-patterns/SKILL.md` |
| Accessibility-only fix | `references/addy-frontend-ui-engineering/SKILL.md` | Project design system |
| Responsive / mobile-only | `references/addy-frontend-ui-engineering/SKILL.md` | `references/ui-ux-pro-max/SKILL.md` |
| Performance (CLS, bundle, images) | `references/addy-frontend-ui-engineering/SKILL.md` | `references/ecc-frontend-patterns/SKILL.md` |
| Charts / data visualisation | `references/ui-ux-pro-max/SKILL.md` search result | `references/addy-frontend-ui-engineering/SKILL.md` |
| i18n / RTL / SEO / meta | `references/addy-frontend-ui-engineering/SKILL.md` | `references/ui-ux-pro-max/SKILL.md` |
| Frontend tests | `references/ecc-frontend-patterns/SKILL.md` | `references/addy-frontend-ui-engineering/SKILL.md` |
| Design audit of existing page | `references/hallmark/SKILL.md` lint only | `references/taste-skill/SKILL.md` |
| Micro-interaction, loader, tab, toast, modal | `references/ui-effect/SKILL.md` exact catalog timing | `references/emil-kowalski/emil-design-eng/SKILL.md` |
| General animation, enter/exit | `references/emil-kowalski/emil-design-eng/SKILL.md` | `references/ui-effect/SKILL.md` durations |
| Gestures | `references/emil-kowalski/gestures/SKILL.md` | `references/emil-kowalski/emil-design-eng/SKILL.md` |
| Animation performance | `references/emil-kowalski/animation-performance/SKILL.md` | `references/ui-effect/SKILL.md` |
| Native / Swift UI | `references/emil-kowalski/mobile-native/SKILL.md` or `references/emil-kowalski/write-swift/SKILL.md` | `references/addy-frontend-ui-engineering/SKILL.md` |
| Before declaring UI done, single-component change (one component/property, no layout/headline/theme change) | Master pre-delivery checklist + browser/screenshot; Hallmark `n/a: single-component change` | none |
| Before declaring UI done, layout/headline/section/new page | `references/hallmark/SKILL.md` anti-slop lint (lint only for existing page) + browser preview | Master pre-delivery checklist |
| No row matches | Master precedence rules decide; search references by task keyword | Record branch as `unrouted:<keyword>` in load manifest |

Routing rules:
1. Identify the branch first, name the deciding source in the handoff (team) or final report (solo), then read that source's `SKILL.md` fully before acting. A source folder is searched by filename and heading, at most 5 matching files read; the whole folder tree is never loaded.
2. Supporting sources are pointers, not load instructions: load only on evidence (deciding source points there, task touches that branch, or a named gap). They never override the deciding source.
3. If two sources still conflict after routing, the precedence and conflict rules in this master decide. If still unclear, stop and ask the user.
4. The pre-delivery checklist is the final gate for the routed branch: browser preview seen (or unavailable in this environment: stated plainly, marked `waived-by-environment`, visual check listed as outstanding; never claimed), Hallmark findings fixed or waived where Hallmark applies (single-component exemption above), accessibility checked, states present. Mark non-applicable items `n/a: <reason>`. Never invent a CTA, button, or feature the project and user request do not contain; an empty state with no create flow is a message only. Any applicable unchecked item means not done.

## Shared contract with Backend Coder (when both skills run in one task)

- One API contract is the single source of truth. Existing repo contract file: use and update it in the repo. New project: create the contract as a real project file in the repo during build (temp `api-contract.md` is only the working draft until then); local-only exception only when the user says so, recorded in the handoff. Backend defines it, frontend consumes it; neither side invents fields. Contract changes update both sides in the same task.
- JSON field casing is decided once per project (default camelCase in JSON). Dates arrive as UTC ISO 8601 strings and are formatted for display only. IDs are strings, never assumed numeric.
- Error shape is `{error: {code, message, details}}` everywhere. Display `message`, branch on `code`, show per-field validation errors from `details` next to fields, never parse message text. Every data view handles loading, empty, error with retry, success, and permission states.
- Pagination style chosen once (page/pageSize or limit/offset) and used by every frontend list, matching the backend exactly. Filters and pagination live in URL state.
- Auth: httpOnly secure cookie session by default; never store tokens in localStorage. If the contract says bearer tokens, follow the contract and record why.
- Validation is duplicated on purpose: frontend validates for instant UX, backend is the authority. Same rules and limits (file type/size/quota from the contract); a frontend pass never skips backend validation, and backend 422 field errors are shown, not swallowed.
- Idempotency: generate the key once per user intent (one submit click = one key), reuse it on every retry of that intent, never regenerate per attempt. Disable or morph the submit control while in flight, but keep the same key if the user retries after a timeout.
- Server data lives in the server-state cache (React Query/SWR or project equivalent), not copied into global client store. Optimistic updates roll back on error and refetch on settle.




## Accuracy discipline (token-smart, no accuracy loss)

**Work mode, ask before the task begins.** Invoking this skill directly already chose the direction: this role alone. Never ask direction A/B/C/D here; the skill choice was the direction choice. Only if the user's own words ask for the full team, team no deploy, or spec only, hand the task to Team Lead instead of forcing solo. Token efficiency is subjective; it changes person to person and task to task, so no mode is hardcoded and no mode is assumed. Unless the user already named a mode in the invoke (`mode 1/2/3`, `token efficiency`, `balance`, `task accuracy`) or set a standing preference in project instructions, ask exactly this, then wait for the reply:

> Before I start, pick mode. Reply `1`, `2`, or `3`.
> Mode: 1 Token efficiency · 2 Balance · 3 Task accuracy

- **1 Token efficiency:** routed deciding source only; supporting sources only on an evidence gap; light spec when eligible; objective exemptions apply; reference search cap 5 files; codebase neighbours depth 1; concise reports.
- **2 Balance:** routed deciding source, plus supporting sources when the branch touches them; spec tier by criteria; exemptions only where this skill already allows them; neighbours depth 1, wider on evidence.
- **3 Task accuracy:** exact original skill data, no compression: read EVERY original `SKILL.md` under this role's `references/` fully, word to word, before starting work — all of them, not only the touched branch, and no master summary, excerpt, or search result substitutes for the full original text. Every instruction/reference file an original points to for this task is also read fully, word to word, no excerpt; searchable data libraries are searched for exact values. No light spec, no single-component exemption; full grilling of unanswered questions; codebase neighbours depth 2; extra verification pass before sign-off. The no-bulk-read rule does not apply to this role's original `SKILL.md` set in mode 3; it still applies to data/binary trees, `node_modules`, `.next`, `.venv`, `data/`, lockfiles, and binaries.

Mode precedence: where this mode block and the accuracy rules below disagree (supporting-source loading, search cap, neighbours depth, light spec, objective exemptions), the chosen mode wins. Supporting sources load only when their stack/framework matches repo evidence; a stack mismatch is marked `n/a: stack` and the source is not loaded, in every mode. In every mode: never trust without evidence, never assume; gates, tests, and verification are never skipped to save tokens. Record the chosen mode and the user's words in the load manifest (team: HANDOFF.md). One choice covers the whole task and every phase; never re-ask inside the task. A new task asks again, unless the user says `always <mode>`, which is then their standing preference until they change it. If the user refuses to pick, ask once more with the same three options; never pick for them. Shortcuts are hard to remember, so never require them: plain words count. If the task outgrows this one role, ask direction directly in the same simple style (stay solo, or switch to full team) instead of expecting a shortcut.


Never trust without evidence, never assume. Accuracy comes from the right rules plus verified facts, not from loading every file. Label estimates as estimates and unknowns as unknowns in every report. Loading irrelevant references costs tokens and pushes the rules that matter out of attention. Nothing is deleted: every source stays on disk and is loaded the moment the task needs it.

1. **Master always, fully:** read this master file start to end before acting. It holds the conflict rules, routing table, and checklists.
2. **Route first, then read:** identify the task branch in the source routing table and name the deciding source in the handoff (team mode) or the final report (solo mode). A task may match several branches: route each part separately, load one branch source at a time as you reach that part, and apply the master precedence rules when branch sources conflict. Read the deciding source's `SKILL.md` fully; if the source is a folder with no root `SKILL.md`, the routing table names the exact sub-file. Follow only pointers that match this branch. Search inside a folder by filename and heading first, read at most 5 matching files, and narrow the terms instead of reading more. Never read a whole `references/` tree. Record a load manifest: branch, deciding source path, supporting paths actually loaded, search terms used.
3. **Supporting sources on evidence:** the routing table's supporting column is a pointer, not a load instruction. Load a supporting source only when the deciding source points to it, the task explicitly touches its branch, or a named gap is recorded in the load manifest. Same rule: its `SKILL.md` fully, matching files only, never the tree.
4. **Escalate instead of assuming:** if the routed sources do not answer a question the task depends on, search the remaining references by filename and heading, read at most 5 matches per escalation, and record the escalation in the load manifest. If it still cannot be verified, ask the user. Guessing, inventing fields, endpoints, colours, or behaviour is a failure.
5. **Searchable data is searched, not read:** for design/data libraries, run the search for the task and use exact returned values, never remembered values.
6. **Map the codebase, then read:** start from the file tree (`git ls-files`), search, or a code index, in that order of availability. Read the files the task touches, their direct neighbours (depth 1 only: files they import and files that import them), and their tests. If the read set passes roughly 15 files, stop, narrow by search, or report the size and ask before reading more. In a large file, read the relevant line ranges or selectors, not the whole file. Never read `node_modules/`, `.next/`, `.venv/`, `data/`, `dist/`, `build/`, `.git/`, lockfiles, or binaries unless the task is about them.
7. **Never re-read:** content already loaded in this session is not loaded again in a later phase or fix loop. The handoff carries decisions and paths. Re-read only what changed: the fix diff, the updated spec section, the edited file.
8. **Check before delivering:** verify the result against the master checklist and the routed sources, item by item. If a checklist item points at a source not yet loaded, load it then and check. A skipped applicable rule is a failure; an unloaded irrelevant rule is not.
9. **Completion criteria:** every workflow step ends on a checkable condition (file written, command output shown, verdict given). No step is done on belief.
10. **Conflict order unchanged:** where sources disagree, the master conflict rules decide.
11. **Proportionality:** workflow steps and checklist items apply to the routed branch. Mark non-applicable items `n/a: <reason>` in the report or sign-off instead of silently skipping or forcing them. A change whose evidence touches one branch does not trigger a full design contract, full lint flow, or full launch checklist. If a verification tool (browser, staging, test runner) is unavailable, say so plainly and verify the best available way; never claim a check happened that did not.

## Team handoff protocol (all five role skills)

Two modes. Detect the mode first; never force team process on a solo task.

**Solo mode:** the user invoked one role skill directly, which already chose one-role direction. Task size is subjective, so never classify a task as small or big to decide direction; the user decides. Work alone, finish the job, report the result, and name the deciding source in the report. No spec, tickets, review, launch artifacts, or HANDOFF.md are required, and no other role is invoked. Prerequisites from other roles (approved spec, QA verdict) do not apply in solo mode; the user's direct instruction is the gate. Commit, push, deploy, DNS, migration, secret rotation, and destructive actions still need explicit approval in this session. If the task clearly needs another role, say which role and why, and ask before expanding; never silently expand. QA in solo mode fixes code only if the user asked for a fix, and says so in the report; otherwise it delivers diagnosis and verdict only.

**Team mode:** the user invoked Team Lead (full team, or its plain-word no-deploy/spec-only variant), or confirms continuing an existing spec that HANDOFF.md shows belongs to the current task. A leftover spec or handoff from another task never triggers team mode: say in one line that it looks stale and run solo. Roles run one phase at a time: Architect, then the build side(s) the approved spec touches, then QA Reviewer as a fresh-eyes phase, then Ship Engineer. QA fresh-eyes means: judge only from spec, diff, and test evidence, not build-phase reasoning; if the host supports subagents, run QA as a fresh subagent, otherwise state in the verdict that review was same-session. Approval gates: spec approval before tickets and coding, QA verdict before ship, user approval before deploy.

**Gate records:** every gate approval is appended to HANDOFF.md with gate name, date/time, exact artifact path, the artifact's version or hash line, and the user's approving words. A change to scope, contract, data model, cost, or deploy target after approval voids that gate and needs fresh approval. No gate passes on assumed consent, previous consent, or silence.

**Owner override:** the user may explicitly waive a gate or phase (the shortcuts `team, no ship` and `team, spec only` are pre-approved waivers). State the risk in one line, record the waiver and the user's words in HANDOFF.md, mark the waived gate in every later sign-off and verdict, and obey. Never waive silently, and never refuse an explicit owner waiver after stating the risk once.

**Spec changes after approval:** write a delta spec, not a rewrite. Check impact on built code, tickets, and contract; invalidate the sign-offs of affected phases; get fresh approval if scope, contract, data model, or cost changed. Unaffected phases keep their sign-off.

**Team artifacts are temporary coordination files. None go in git.** They live outside the project in `${TMPDIR:-/tmp}/<project-name>-<path-hash>-team/`, where `<project-name>` is the repo root folder name and `<path-hash>` is a short hash of the project's absolute path, so same-name projects and concurrent tasks do not collide. If HANDOFF.md there belongs to a different task, ask before reusing the folder.

```
${TMPDIR:-/tmp}/<project-name>-<path-hash>-team/
  HANDOFF.md          append-only: one dated section per phase, gate records, load manifests
  spec.md             Architect writes, user approves, everyone reads
  tickets/            Architect writes after spec approval, one file per vertical ticket
  adr/ + GLOSSARY.md  decisions and shared language for this task
  api-contract.md     working draft only, see contract rule below
  review-<date>.md    QA Reviewer verdict and findings
  launch-<date>.md    Ship Engineer launch/rollback checklist and result
```

**Contract rule:** an API contract is project code, not a coordination artifact. If the project already has a contract file, use and update that file in the repo. For a new project, create the contract as a real project file in the repo during the build phase and record its path in HANDOFF.md; the temp `api-contract.md` is only the working draft until then. If the user says local-only or no repo contract file, keep it in temp and record that decision.

Only real code, tests, the contract file, and files the project already had stay in the project. Everything the team creates for coordination stays in the temp folder and may be deleted when the work finishes. If the temp folder is gone (reboot, cleanup), say so and rebuild state from the code and the user's word; never invent missing state, and never recreate coordination artifacts inside the project or git to "save" them.

Handoff rules (team mode):
1. Start by reading the temp HANDOFF.md and the artifact your phase consumes, after checking the handoff belongs to the current task. Missing or unapproved input means stop and say what is missing.
2. End by appending a dated section to HANDOFF.md: phase finished, artifacts produced (temp paths), decisions made, load manifest, verification evidence, open risks, exact next step, next role skill. Never rewrite earlier sections; mark superseded sections as superseded. Claims were true when written; the next role re-checks branch, tests, and deploy state before acting.
3. Reference artifacts by path; never copy their full content into the handoff. Redact secrets, tokens, and personal data.

## Role discipline (no bypass, no lost job)

1. **Stay in your job.** Each role does only its own phase work: Architect plans and writes no code; Frontend/Backend build only against the approved spec and contract in team mode; QA reviews and writes no feature code in team mode; Ship deploys only after QA verdict (or a recorded owner waiver) and user approval; Team Lead orchestrates and does no role's work itself.
2. **No phase is skipped, merged, or reordered** in team mode, even if the task looks easy, time is short, or a previous phase "already covered it". The only exceptions are a side the approved spec does not touch (recorded not applicable), a pre-approved shortcut, and a recorded owner waiver.
3. **No instruction is bypassed.** Every rule in the master and in the routed sources applies. Rules in unrouted sources apply after escalation loads them. If unsure whether a rule is applicable, load and apply it or ask. If two instructions conflict, the master conflict rules decide; if still unclear, stop and ask the user. Silently dropping an instruction is a failure, not a shortcut.
4. **Phase sign-off:** a phase ends only when its sign-off checklist is complete and HANDOFF.md records: checklist items done or `n/a: <reason>`, artifacts produced, load manifest, verification evidence, open risks. Next phase verifies the sign-off before starting; incomplete sign-off sends work back, never forward.
5. **Gates are hard stops:** spec approval, QA verdict, deploy approval, each recorded as above. Ship-with-fixes is allowed only for minor findings with no security, data-loss, or correctness impact, listed explicitly for user acceptance. After 3 QA fix loops without a ship verdict, stop and escalate with the blocking findings.
6. **Commit and push:** deploy approval covers the exact commit, branch, and target shown in the launch checklist. Commit and push happen only inside that approved plan, or with earlier explicit user approval. Never push to make CI pass before the deploy gate without that approval.
7. **Solo mode is the only other exception,** and only when the user invoked one role for one task, with the solo rules above. Solo never silently expands into team work, and team never silently shrinks into solo.
