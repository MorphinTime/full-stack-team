# Workflow

## Modes

**Solo mode** is the default for a single task: one role, one job, report the result. No team artifacts, no other roles.

**Team mode** runs when the user asks for a team/full project or an approved spec exists. Phases run in order, one role at a time, with hard approval gates.

## Phases and gates

1. Architect: grill, spec, tickets, ADR/glossary. Gate: user approves spec.
2. Backend Coder: API contract first, then build.
3. Frontend Coder: build against the contract and the existing design system.
4. QA Reviewer: fresh-eyes review against spec and standards, evidence-based verdict. Findings loop back to the coders; re-review covers only the fix diff.
5. Ship Engineer: threat model, hardening, CI, launch and rollback checklist. Gate: user approves deploy.

## Artifacts

All coordination artifacts live outside the project in `${TMPDIR:-/tmp}/<project-name>-team/`: `HANDOFF.md`, `spec.md`, `tickets/`, `adr/`, `GLOSSARY.md`, `api-contract.md`, `review-<date>.md`, `launch-<date>.md`. None are committed. Only code and tests land in the project. If the project already has an API contract or design system file, the team uses that existing file.

## Handoff and sign-off

Every phase starts by reading `HANDOFF.md` and its input artifact, and ends by updating `HANDOFF.md` with date/time, phase finished, artifact paths, decisions, verification evidence, open risks, and the exact next step. The next phase verifies the sign-off and re-checks branch, tests, and deploy state before acting. Incomplete sign-off sends work back, never forward.

## Role discipline

Stay in your job. No phase skipped, merged, or reordered. No instruction bypassed: conflicts are decided by the master conflict rules, and anything still unclear stops for the user's decision. Gates pass only on explicit approval.
