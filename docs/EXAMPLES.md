# Examples

## Solo: frontend fix

```
/frontend-coder
Fix the login button colour. Match the existing design system.
```

Only the Frontend Coder runs. It reads the existing tokens first, changes the button, verifies contrast and states, and reports. No spec, no QA phase, no ship phase.

## Solo: backend bug

```
/backend-coder
Fix the 500 error on /api/users. Reproduce it first.
```

Reproduce, diagnose root cause, fix, verify with the failing case plus the test suite.

## Solo: review

```
/qa-reviewer
Review my last commit against the spec. Verdict with evidence.
```

Two-axis review (spec and standards), tests run, findings categorised by severity, one verdict: ship, ship with fixes, or do not ship.

## Team

```
/team-lead
Build a small expense tracker web app. Login, add expense, monthly total chart.
Deploy on my Mac with Docker when ready.
```

1. Architect grills the open questions, writes the spec to the temp team folder.
2. You reply `approved spec v1`. Approval is recorded against that version; then tickets are written.
3. Backend defines the API contract (a real file in the repo) and builds; Frontend builds against the contract.
4. QA reviews with evidence; findings loop back to the coders until the verdict is ship (maximum 3 loops, then it escalates to you).
5. Ship hardens, sets up CI and Docker, writes the launch and rollback checklist with the exact commit, branch, and target.
6. You reply `approved deploy <commit> to <target>`. It commits/pushes inside that plan, deploys, verifies live behaviour, and reports with the rollback path.

## Team shortcuts (optional, never required)

- `team, no ship: build an expense tracker` stops after the QA verdict.
- `team, spec only: build an expense tracker` stops after spec approval, before tickets.
- `team, hotfix: auth bypass on /api/login, production` reproduce first, light hotfix spec, focused QA, deploy gate, post-incident follow-up.
- A role skill invoked directly asks only mode: 1 Token efficiency, 2 Task accuracy. Team Lead invoked means full team to deploy and also asks only mode; say "no deploy" or "spec only" in plain words to stop earlier. No shortcut needs memorising. Mode 1 are compressed; mode 2 Task accuracy loads every original skill file of the role, exact word to word, so it costs far more tokens, especially Frontend and full team.

QA example: `/qa-reviewer` on a branch diff first runs Open Code Review delegate preview to list every reviewable file, reviews each one, and reports coverage (for example 12/12 files, 100%) with line-level findings and one verdict. Needs `ocr` CLI; without it, coverage is manual and stated as such.

Architect example: before questions it asks "Who are you? 1 Developer · 2 Vibe coder". Developer gets technical questions. Vibe coder gets simple questions like "Should people make an account, or open directly without login? My suggestion: no login first."
