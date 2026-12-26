# Full-Stack Team

Five specialist roles plus Team Lead, in `skills/`: team-lead, architect, frontend-coder, backend-coder, qa-reviewer, ship-engineer.

- Invoke `/team-lead` and answer the mode question. Architect spec, user approves spec, tickets, build only the side(s) the spec touches, QA fresh-eyes verdict, Ship, user approves deploy for the exact commit/branch/target. Skill choice picks direction: a role skill invoked directly asks only mode (1 Token efficiency, 2 Balance, 3 Task accuracy); Team Lead invoked means full team to deploy and also asks only mode; plain words "no deploy" or "spec only" stop it earlier. Shortcuts are never required; plain words count. Never assume mode. Shortcuts: `team, no ship`, `team, spec only`, `team, hotfix:` (urgent fast-track, reproduce/QA/deploy gates never skipped). Fully specified task uses light-spec tier in modes 1-2.
- Or invoke one role directly, for example `/frontend-coder`. Never classify a task as small or big to decide direction; the user decides.
- Coordination artifacts (spec, tickets, handoff, review, launch) live in `${TMPDIR:-/tmp}/<project-name>-<path-hash>-team/`, never in the project or git. Code, tests, and the API contract file live in the project.
- Role discipline: no skipped phase, no bypassed instruction, no role doing another role's job. Exceptions only: untouched build side recorded not applicable, pre-approved shortcut, recorded owner waiver. Gates recorded with artifact version; changed scope/contract/deploy target re-triggers approval.
- Token-smart accuracy: master fully, routed source fully, supporting sources on evidence only, reference trees searched (max 5 files) never bulk-read, codebase mapped before reading, no re-reads across phases; never assume project facts.
