# Full-Stack Team

![Full-Stack Team](docs/social-preview.png)

One invoke, five specialist roles. I built this because one generalist agent kept doing everything half-well.

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Skills](https://img.shields.io/badge/skills-6-blue.svg)](skills/)
[![Antigravity](https://img.shields.io/badge/Antigravity-ready-green.svg)](#installation)
[![Claude Code](https://img.shields.io/badge/Claude%20Code-ready-green.svg)](#installation)

Full-Stack Team splits the work the way a real team does. Five roles with hard boundaries, and a Team Lead that runs them in order:

| Role | Invoke | Job | Output |
|---|---|---|---|
| Architect | `/architect` | Grill requirements, write spec and tickets | Approved spec |
| Frontend Coder | `/frontend-coder` | Design system, production UI, motion, accessibility | Working UI |
| Backend Coder | `/backend-coder` | API contract, database, auth, jobs | Working API |
| QA Reviewer | `/qa-reviewer` | Review diff against spec and standards | Evidence-based verdict |
| Ship Engineer | `/ship-engineer` | Security, CI/CD, Docker, deploy, rollback | Safe launch |
| **Team Lead** | `/team-lead` | **Run all five in one task** | **Finished product** |

## Why I built this

My agent kept making the same mistakes. It started coding before it understood the task. It invented a new style on every page. It reviewed its own work and, surprise, approved it. Then it shipped with no way back.

Real teams avoid this with roles and gates, so I encoded that:

- The Architect plans and writes no code. QA reviews and writes no feature code. Ship deploys only after a QA verdict and your approval. No phase gets skipped because the task looks easy.
- You approve two things: the spec, then the deploy. Between gates the team runs itself, asking only what the project cannot answer.
- Each role reads its master instructions fully, then routes to the one source that decides its task branch and reads that fully. It checks project facts from files instead of guessing. Accuracy without loading everything.
- Specs, tickets, handoffs, and reviews live in a temp folder (`${TMPDIR}/<project>-team/`). Your project and git stay clean. Only code and tests land in the repo.
- Describe the task in plain words. The agent asks direction and mode; no task-size judgement, no shortcuts to memorise.

## How it works

```mermaid
flowchart LR
    A[Architect<br/>grill, spec] -->|you approve spec, then tickets| B[Backend Coder<br/>API contract + build, if spec touches it]
    B --> C[Frontend Coder<br/>build against contract, if spec touches it]
    C --> D[QA Reviewer<br/>verdict with evidence]
    D -->|findings| B
    D -->|ship verdict| E[Ship Engineer<br/>harden, CI, deploy]
    E -->|you approve deploy| F[Live + rollback ready]
```

Phases hand off through a temp `HANDOFF.md`: what was done, artifacts produced, verification evidence, exact next step. The next phase verifies the sign-off before starting. Incomplete sign-off sends work back, never forward.

## Installation

### Claude Code plugin (recommended)

```
/plugin marketplace add MorphinTime/full-stack-team
/plugin install full-stack-team@morphintime
```

Then invoke `/full-stack-team:team-lead` and answer the direction and mode question, or invoke one role directly, for example `/full-stack-team:frontend-coder`.

### Gemini CLI extension

```bash
gemini extensions install https://github.com/MorphinTime/full-stack-team
```

### Any agent, one command (skills CLI)

```bash
npx skills add MorphinTime/full-stack-team
```

### Antigravity (macOS, 30 seconds)

```bash
git clone https://github.com/MorphinTime/full-stack-team.git
cd full-stack-team
./install.sh
```

Installs all six skills to `~/.gemini/config/skills/` (and the legacy IDE folder if present). Restart Antigravity or start a new conversation.

### Claude Code

```bash
git clone https://github.com/MorphinTime/full-stack-team.git
cp -R full-stack-team/skills/* ~/.claude/skills/
```

### Codex, Cursor, and other agents

Copy the folders under `skills/` into your agent's skills directory (for example `.agents/skills/` in a project, or the global skills folder your tool documents). Each skill is a self-contained folder with a `SKILL.md` entry point.

### One project only

```bash
mkdir -p .agents/skills
cp -R /path/to/full-stack-team/skills/* .agents/skills/
```

## Usage

### Team mode: one invoke

```
/team-lead
Build a small expense tracker web app. Login, add expense, monthly total chart.
Deploy on my Mac with Docker when ready.
```

The team grills you on the few questions the project cannot answer, writes a spec, and waits for your approval. Then it writes tickets, builds only the side(s) the spec touches, reviews, fixes, prepares deployment, and waits for your deploy approval. Approvals are recorded against the exact artifact version, so a changed spec or deploy plan asks again.

Shortcuts:

Shortcuts are optional and never required; the direction question is the normal path. If you know them:

- `team, no ship: build an expense tracker` stops after the QA verdict.
- `team, spec only: build an expense tracker` stops after spec approval.

### Solo mode: one role, one task

```
/frontend-coder
Fix the login button colour. Match the existing design system.
```

```
/backend-coder
Fix the 500 error on /api/users. Reproduce it first.
```

```
/qa-reviewer
Review my last commit against the spec. Verdict with evidence.
```

Solo mode never expands into team process, and team mode never shrinks into solo.

## What's inside

Each role is a master `SKILL.md` (workflow, conflict rules, sign-off checklist) plus its original sources kept verbatim under `references/` (asset/media bulk such as preview images is not copied). Masters summarise and route for mode 1, compressed by design; mode 2 Task accuracy reads every original `SKILL.md` of the role fully, word to word, exact original data with no compression, plus every instruction file the originals point to. Where sources disagree, the master decides, and the decision is written down.

- **Architect**: Superpowers brainstorming and writing-plans, Matt Pocock grilling, domain-modeling, to-spec, to-tickets, handoff, codebase-design, Addy Osmani spec-driven development.
- **Frontend Coder**: UI UX Pro Max design intelligence (searchable styles, palettes, font pairings, UX guidelines), Taste Skill art direction and browser preview, Hallmark anti-slop lint, Emil Kowalski motion craft, Addy Osmani frontend UI engineering, ECC frontend patterns, UI-Effect motion specification.
- **Backend Coder**: Addy Osmani API and interface design as lead, ECC backend patterns as playbook, conflicts resolved (error shape, status codes, pagination).
- **QA Reviewer**: Addy Osmani five-axis code review, Matt Pocock two-axis spec/standards review, Superpowers verification and systematic debugging, ECC end-to-end testing, Alibaba Open Code Review delegate for deterministic file coverage and line-level findings (host model, no extra API key; needs `ocr` CLI).
- **Ship Engineer**: Addy Osmani security hardening, CI/CD, shipping and launch, ECC security review, deployment and Docker patterns.
- **Team Lead**: orchestration, gates, handoff protocol, role discipline.

Frontend and Backend share a written API contract section: one contract file is the source of truth, camelCase JSON, one error shape, one pagination style, httpOnly cookie sessions, idempotency keys generated once per user intent.

## Rules the team never breaks

1. Stay in your job. No role does another role's work.
2. No phase skipped, merged, or reordered in team mode.
3. No instruction bypassed. Conflicts are decided by the master rules; unclear means stop and ask.
4. Gates are hard stops. No assumed consent, no silence-as-yes.
5. Team artifacts stay in temp. Project and git stay clean.
6. Never assume. Verify project facts from files or commands, or ask.

## Token efficiency

Accuracy is the priority, but waste is still engineered out:

- **Solo mode loads one role only.** A button fix never loads Architect, QA, or Ship content.
- **Team mode loads one phase at a time.** Roles hand off through a short temp `HANDOFF.md`, not by replaying the whole conversation.
- **Lean descriptions.** Each skill description is one short line, so the always-loaded catalog cost stays minimal.
- **Searchable data is searched, not read.** Design styles, palettes, and guidelines return only matching rows from the search script.
- **Shared rules, loaded once per session.** The accuracy, handoff, and discipline blocks are identical in every master so a solo role stands alone; in team mode, content already loaded is never re-read in a later phase.
- **Temp artifacts, short reports.** Specs and reviews are referenced by path; the Team Lead reports at gates and at the end, not step by step.

- **Light spec and hotfix paths.** A fully specified task skips grilling for a one-page light spec. `team, hotfix:` runs an urgent path that still requires reproduce evidence, a QA verdict, and deploy approval. A single-component frontend change skips the Hallmark lint load.
- **No shortcuts to memorise. Your skill choice picks direction; you pick mode, every task.** Invoke one role skill and direction is already one role only, so it asks only mode: 1 Token efficiency, 2 Task accuracy. Invoke Team Lead and direction is already full team to deploy, so it also asks only mode. Before Architect grill questions it confirms who you are: 1 Developer (original technical questions) or 2 Vibe coder (simple basic-English questions, no technical words). Say "no deploy" or "spec only" in plain words if you want it to stop earlier. Shortcuts still work if you know them, but are never required. Gates, tests, and verification are never skipped in any mode.
- **Routed loading, not everything loading.** A role reads its master fully, then the deciding source for its task branch. Other sources stay on disk and load only when the task needs them. In v1.2.0 every role read every reference: one real team task on an 87K-line codebase burned 372K tokens, and Frontend Coder's reference tree alone was ~482K tokens. Routed loading cuts a typical frontend branch to roughly 10K tokens of instructions, with the same rules deciding the work.
- **Map the codebase, then read.** Search and file tree first; read touched files, neighbours, and tests. No whole-codebase reads, no `node_modules`, no lockfiles.
- **No re-reads.** A later phase or fix loop re-reads only what changed, not the whole spec, diff, or skill again.

The honest trade-off: if routed sources cannot answer a question the task depends on, the role escalates and loads more, or asks you. It never guesses to save tokens.

## FAQ

**Does this burn tokens?** Team mode costs more than solo, because five roles run in order. Since v1.3.0 each role loads its master plus the routed source for its branch, not its whole reference tree, and reads only the codebase files the task touches. Solo mode keeps the load to one role. Direction and mode are your choice, every task.

**Which agents work?** Any agent that reads `SKILL.md` skills: Antigravity, Claude Code, Codex, Cursor, Gemini CLI, and compatible tools.

**Can I use one role alone?** Yes. Invoke that role directly; that choice already picked direction, so it asks only mode 1 or 2. Task size never decides for you.

**Where do specs and handoffs go?** `${TMPDIR:-/tmp}/<project-name>-team/`. Delete the folder when the work is done. Nothing team-related is committed.

**How do I update?** `git pull`, then run `./install.sh` again.

## Contributing

Issues and pull requests are welcome. Read [CONTRIBUTING.md](CONTRIBUTING.md) first. Short version: keep sources verbatim, resolve conflicts in the master file, and do not weaken the role discipline or the gates.

## Credits

Built by combining the best open skill packs on GitHub, all MIT licensed, with full attribution in each skill:

- [mattpocock/skills](https://github.com/mattpocock/skills) by Matt Pocock
- [obra/superpowers](https://github.com/obra/superpowers) by Jesse Vincent
- [affaan-m/ECC](https://github.com/affaan-m/ECC) by Affaan Mustafa
- [addyosmani/agent-skills](https://github.com/addyosmani/agent-skills) by Addy Osmani
- [nextlevelbuilder/ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill)
- [Leonxlnx/taste-skill](https://github.com/Leonxlnx/taste-skill)
- [Nutlope/hallmark](https://github.com/Nutlope/hallmark) by Together AI
- [emilkowalski/skills](https://github.com/emilkowalski/skills) by Emil Kowalski
- [alibaba/open-code-review](https://github.com/alibaba/open-code-review) by Alibaba (Apache 2.0, delegate skill)
- UI-Effect motion specification by Janak Rathod

## License

MIT. See [LICENSE](LICENSE). Included sources keep their original MIT attribution.
