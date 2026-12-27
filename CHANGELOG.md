# Changelog

## 1.6.0 - 2026-12-27

Two changes. (1) Who are you first: Architect grill and Team Lead spec phase confirm "1 Developer · 2 Vibe coder" before questions. Developer gets the original technical grill. Vibe coder gets simple basic-English questions only, no technical words, user-visible choices with options, daily-life example, and recommendation; Architect takes technical decisions and records them in the spec. Standing answers respected, never re-asked in a task. (2) Balance mode removed from all skills and docs. Only 1 Token efficiency (compressed) and 2 Task accuracy (exact originals word to word) remain; old "mode 3" still means task accuracy, "balance" asks again.

## 1.5.1 - 2026-12-27

Docs sync: GEMINI.md and docs/EXAMPLES.md now describe QA Reviewer's Open Code Review delegate coverage, matching README, WORKFLOW, CHANGELOG, and the QA skill.

## 1.5.0 - 2026-12-27

QA Reviewer upgraded with Alibaba Open Code Review (delegate mode). Its skill is included verbatim under `skills/qa-reviewer/references/alibaba-open-code-review-delegate/` (Apache 2.0). QA now fixes the reviewable file list deterministically with `ocr delegate preview`, resolves per-file rules with `ocr delegate rule`, marks every file reviewed or skipped with reason, and reports total/reviewed/skipped files and coverage rate in the verdict, with line-level findings. Delegate mode uses the host agent model, no extra API key; requires `ocr` CLI (`npm install -g @alibaba-group/open-code-review`) and Git >= 2.41, with a stated manual-coverage fallback when the CLI is unavailable. Mode 3 reads it exact word to word with every other QA original (now 10); modes 1-2 compressed routing unchanged.

## 1.4.6 - 2026-12-26

Docs sync for mode 3 exact original. README, GEMINI.md, docs/WORKFLOW.md, and docs/EXAMPLES.md now state the same rule as the skills: modes 1-2 compressed master routing, mode 3 Task accuracy reads every original SKILL.md of the role fully, word to word, plus pointed instruction files; asset/media bulk is not copied. Verified by 18-run test, all modes individual and team, 18/18 pass, mode 3 original counts exact (Architect 11/11, Backend 2/2, Frontend 44/44, QA 9/9, Ship 6/6, Team 66/66).

## 1.4.5 - 2026-12-26

Exact original skill data in mode 3, every skill. Fresh comparison against all original skills found 68 reference files byte-identical to their originals; Backend Coder was the one exception, its two originals (Addy api-and-interface-design, ECC backend-patterns) combined and compressed into the master, code examples shortened. Both originals now sit verbatim under `skills/backend-coder/references/`. Mode 3 Task accuracy now means, in each role and each team phase: read EVERY original `SKILL.md` under that role's `references/` fully, word to word, before work — all of them, not only the touched branch, no master summary substituting. Modes 1 and 2 unchanged, compressed as before. Fresh folder-by-folder audit against today's original repos: 52 of 57 selected skill units exact file-for-file; fixed the one missing instruction file (Addy accessibility checklist). UI-UX-Pro-Max supporting files refreshed from upstream (4 files). Asset/media bulk not copied: Hallmark theme preview images (5.3 MB) and Taste assets (108.6 MB) are not instructions.

## 1.4.4 - 2026-12-26

- Skill descriptions aligned with mode-only question: Team Lead description no longer says ask direction and mode. No behaviour change. Real test on PDFpack (88K lines): solo modes loaded 56K/74K/128K bytes, team modes 146K/172K/373K bytes, same correct result in all six runs.

## 1.4.3 - 2026-12-26

- Team Lead invocation also picks direction: full team to deploy. It no longer asks A/B/C; it asks only mode 1 Token efficiency, 2 Balance, or 3 Task accuracy, same as solo skills. Plain words "no deploy", "spec only", "hotfix", or one role only still switch.

## 1.4.2 - 2026-12-26

- Skill choice picks direction. A role skill invoked directly no longer asks A/B/C/D; it asks only mode 1 Token efficiency, 2 Balance, or 3 Task accuracy. Team Lead asks team direction A/B/C plus mode. Plain words asking for the other direction still switch.

## 1.4.1 - 2026-12-26

- Docs sync only, no skill behaviour change: README, EXAMPLES, and CHANGELOG wording aligned with v1.4.0 (single-component exemption naming, shortcuts marked optional and never required, no task-size assumptions).

## 1.4.0 - 2026-12-26

- Work mode choice before every task. Token efficiency is subjective and changes person to person and task to task, so no mode is hardcoded or assumed. The agent asks: 1 Token efficiency, 2 Balance, 3 Task accuracy, then waits.
  - Mode 1: routed deciding source only, supporting sources on evidence gap, light spec when eligible, objective exemptions, reference search cap 5 files, codebase neighbours depth 1, concise reports.
  - Mode 2: deciding source plus supporting sources where the branch touches them, spec tier by criteria, neighbours depth 1 and wider on evidence.
  - Mode 3: every touched-branch source read fully, no light spec, no objective exemption, full grilling, search cap 15 files, neighbours depth 2, extra verification pass. Still never bulk-reads a whole references tree or dependency/build/data folders.
- Direction is asked the same way, in the same question: A full team to deploy, B team no deploy, C spec only, D one role only. Reply like `2B`. Shortcuts are hard to remember, so they are optional and never required; plain words count.
- Small/big task categories removed. Task size is subjective, so the agent never classifies a task by size or recommends solo/team from size; the user direction answer decides. Objective criteria stay (for example the single-component Hallmark exemption: one component/property, no layout/headline/theme change).
- Real-test fixes (all 3 modes run end to end, solo and team, same tasks): solo skills ask direction and mode in the same question; mode precedence over accuracy defaults stated; supporting sources load only on stack match; advance-approval and open-grill-question protocol; spec must state the UI-backend integration seam; Hallmark existing-system waiver and exemption boundary (new form/region lints, new element in existing section exempt); no invented CTA; browser-unavailable marked waived-by-environment; QA no-diff fallback; light-spec criteria decidable from repo behaviour count as known; role-discipline numbering fixed.
- One choice covers the whole task and every phase, recorded with the user's words. A new task asks again unless the user named the mode upfront or set `always <mode>`. Gates, tests, and verification are never skipped in any mode.

## 1.3.2 - 2026-12-26

Simulation-driven fixes (solo 10 tasks, team 8 tasks simulated and ranked; token figures are estimates from measured file sizes, real-run proof still pending):

- Hallmark small-fix exemption: one component/property change with no layout, headline, theme, or section change does not load Hallmark; master checklist plus browser/screenshot decides, marked `n/a: small fix`.
- Light-spec tier: fully specified tasks (goal, users, scope, verified stack, success criteria, no open product decision) skip grilling, load the spec source only, and write a one-page spec. Gate and record unchanged.
- Hotfix fast-track (`team, hotfix:`): reproduce with evidence, light hotfix spec, touched side only, focused QA verdict, deploy gate for exact commit/branch/target, post-incident follow-up ticket. Reproduce, QA, and deploy approval are never skipped; urgency is never assumed.
- Evidence rule stated in every master: never trust without evidence, never assume; label estimates and unknowns.

## 1.3.1 - 2026-12-26

Smoke-test fixes: 15 scenarios simulated against v1.3.0 (3 clean pass, 7 loose, 5 fail); all gaps fixed.

- QA fresh-eyes defined for one-task team mode (fresh subagent if the host supports it, otherwise same-session stated in the verdict); no more fresh-session contradiction.
- Emil Kowalski routing names exact sub-skill files; every Frontend routing row carries a path; missing rows added across all roles (accessibility, forms, performance, i18n, security review, incident/rollback, DNS/SSL, migration, and more) plus an unrouted catch-all.
- Gates are recorded with artifact version/hash and the user's words; scope/contract/data/cost/deploy-target changes void approval. Ship-with-fixes limited to minor findings; maximum 3 QA fix loops, then escalate.
- Stale temp spec no longer hijacks solo tasks; solo prerequisites defined (other-role gates do not apply, destructive/commit/push/deploy still need explicit approval); solo QA fixes only when asked.
- Spec approved before tickets; `team, spec only` stops before tickets. Contract location resolved: contract file lives in the repo, temp file is the working draft.
- Supporting sources load on evidence only (table column is a pointer); reference search capped at 5 files; codebase neighbours depth 1 with a read-set stop; load manifest recorded per phase/report.
- Owner-override and spec-change protocols added; shortcuts legitimised in role discipline; commit/push covered only inside the approved deploy plan.
- Sign-off checklists added to Architect, QA Reviewer, and Ship Engineer. Temp folder is collision-safe (project name + path hash), HANDOFF.md append-only.
- Proportionality rule: small fixes mark non-applicable checklist items `n/a: <reason>`; unavailable verification tools are stated, never claimed. Hallmark lint-only for existing pages/small fixes. Frontend intro corrected to seven sources; README, GEMINI.md, WORKFLOW, and EXAMPLES synced.

## 1.3.0 - 2026-12-26

- Token-smart accuracy, no accuracy loss. Roles read their master fully, route to the deciding source for the task branch, and read that source's `SKILL.md` fully; reference trees are searched for matching files, never bulk-read. Supporting sources load on evidence, and a role escalates to more sources or asks the user instead of assuming.
- Why: one real `/team-lead` task on an 87,385-line codebase consumed 372.4K tokens under the v1.2.0 read-everything rule. Frontend Coder's reference tree alone was ~482K tokens (81% of all roles). A typical routed frontend branch now loads roughly 10K tokens of instructions.
- Source routing tables added to Architect, QA Reviewer, and Ship Engineer; Frontend Coder routing now loads the routed source's `SKILL.md`, not its folder tree.
- Codebase rule: map first (file tree, search, code index), read touched files, neighbours, and tests; large files by relevant section; never `node_modules`, `.next`, `.venv`, `data`, lockfiles, or binaries unless the task is about them.
- No re-reads across phases or fix loops; only the changed diff is re-read. Team Lead recommends solo and asks once when a task is single-role, and loads only the build side(s) the approved spec touches.

## 1.2.0 - 2026-12-26

- Frontend Coder upgraded with Taste Skill (art direction, reference images, browser preview gate), Hallmark (anti-AI-slop lint in a real browser), and Emil Kowalski motion craft rules. Full instruction text kept under references; reference image assets excluded for repo size. Existing design system still wins; new sources apply to new pages and explicit redesigns.

## 1.1.0 - 2026-12-26

- Packaged as a plugin named `full-stack-team`: Claude Code plugin and marketplace manifests, Gemini CLI extension manifest. Skills inside unchanged: team-lead, architect, frontend-coder, backend-coder, qa-reviewer, ship-engineer. Solo and team modes work as before.
- README token efficiency section, clean social preview banner, one-command install options.

## 1.0.0 - 2026-12-26

- Initial release: five specialist roles (Architect, Frontend Coder, Backend Coder, QA Reviewer, Ship Engineer) plus Team Lead orchestrator.
- Solo mode for single tasks, team mode for full projects, one invoke for the whole chain.
- Approval gates: spec, blocking QA verdict, deploy.
- All team artifacts in a temp folder, never in the project or git.
- Role discipline: no skipped phases, no bypassed instructions, phase sign-off with evidence.
- Max accuracy discipline: every role reads all of its content fully and never assumes.
- Full original sources kept verbatim under each skill's `references/`, conflicts resolved in master files.
