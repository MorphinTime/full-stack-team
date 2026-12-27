# Workflow

## Modes

**Solo mode** runs when the user invokes one role directly; that skill choice already picked direction, so only mode 1/2 is asked: one role, one job, report the result with the deciding source named. Task size is subjective and never decides direction. No team artifacts, no other roles, other-role prerequisites do not apply. Commit, push, deploy, and destructive actions still need explicit approval.

**Team mode** runs when the user invokes Team Lead, or confirms continuing a spec that belongs to the current task. A stale spec never triggers team mode. Phases run in order, one role at a time, with recorded approval gates. Invoking Team Lead already chose full team to deploy, so it asks only mode: 1 Token efficiency, 2 Task accuracy. Plain words "no deploy" or "spec only" stop it earlier. Shortcuts are hard to remember and are never required; plain words count. No mode is hardcoded or assumed; one choice covers the task, a new task asks again unless the user set `always <mode>`. Shortcuts `team, no ship` and `team, spec only` are pre-approved waivers. `team, hotfix:` is the urgent fast-track: reproduce with evidence, light hotfix spec, focused QA verdict, deploy gate; reproduce/QA/deploy approval never skipped, post-incident follow-up recorded. Mode 1 use compressed master routing; mode 2 Task accuracy reads every original SKILL.md of each phase role fully, word to word, exact original data, plus pointed instruction files. Any other waiver is recorded with the user's words after stating the risk once.

## Phases and gates

1. Architect: confirm who the user is (1 Developer, original technical grill; 2 Vibe coder, simple basic-English questions only), then grill, spec, ADR/glossary. Fully specified task: light-spec tier (no grilling, one-page spec). Gate: user approves spec (recorded with artifact version). Then tickets.
2. Build, only the side(s) the approved spec touches: Backend Coder (API contract first, contract file lives in the repo), Frontend Coder (against the contract and existing design system). Untouched side recorded not applicable.
3. QA Reviewer: fresh-eyes review against spec and standards, deterministic file coverage via Open Code Review delegate when `ocr` CLI is available, evidence-based verdict with coverage rate. Ship-with-fixes only for minor findings. Findings loop back to the coders; re-review covers only the fix diff. Maximum 3 fix loops, then escalate.
4. Ship Engineer: threat model, hardening, CI, launch and rollback checklist. Gate: user approves deploy for the exact commit, branch, and target; that approval covers commit and push inside the plan.

A change to scope, contract, data model, cost, or deploy target after approval voids the gate. Mid-task spec changes get a delta spec, impact check, and fresh approval when they change scope, contract, data, or cost.

## Artifacts

Coordination artifacts live outside the project in `${TMPDIR:-/tmp}/<project-name>-<path-hash>-team/`: `HANDOFF.md` (append-only), `spec.md`, `tickets/`, `adr/`, `GLOSSARY.md`, `api-contract.md` (working draft), `review-<date>.md`, `launch-<date>.md`. None are committed. Code, tests, and the API contract file land in the project. If the project already has an API contract or design system file, the team uses that existing file.

## Handoff and sign-off

Every phase starts by reading `HANDOFF.md` (checking it belongs to the current task) and its input artifact, and ends by appending a dated section: phase finished, artifact paths, decisions, load manifest, gate records, verification evidence, open risks, exact next step. The next phase verifies the sign-off and re-checks branch, tests, and deploy state before acting. Incomplete sign-off sends work back, never forward.

## Role discipline

Stay in your job. No phase skipped, merged, or reordered, except untouched build side, pre-approved shortcut, or recorded owner waiver. Every master and routed-source rule applies; unrouted rules apply after escalation loads them. Conflicts are decided by the master conflict rules, and anything still unclear stops for the user's decision. Gates pass only on explicit, recorded approval.
