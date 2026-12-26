# Changelog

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
