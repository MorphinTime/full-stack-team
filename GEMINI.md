# Full-Stack Team

Five specialist roles plus Team Lead, in `skills/`: team-lead, architect, frontend-coder, backend-coder, qa-reviewer, ship-engineer.

- Full project: invoke `/team-lead`. It runs Architect, Backend, Frontend, QA, Ship in order, with user approval gates for spec and deploy.
- Small task: invoke one role directly, for example `/frontend-coder`.
- Team artifacts (spec, tickets, handoff, review, launch) live in `${TMPDIR:-/tmp}/<project-name>-team/`, never in the project or git.
- Role discipline: no skipped phase, no bypassed instruction, no role doing another role's job. Token-smart accuracy: master fully, routed source fully, reference trees searched never bulk-read, codebase mapped before reading; never assume project facts.
