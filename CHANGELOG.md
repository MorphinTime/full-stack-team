# Changelog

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
