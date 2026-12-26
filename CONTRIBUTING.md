# Contributing

Thanks for helping improve Full-Stack Team.

## Principles

1. **Sources stay verbatim.** Reference material under `skills/*/references/` is copied exactly from its upstream MIT-licensed source. Do not edit, compress, or summarise it. Update it by re-copying from upstream and noting the source commit.
2. **Conflicts are resolved in the master.** If two sources disagree, the decision goes in the role's master `SKILL.md` conflict rules, with the reason. Never leave two opposite instructions standing.
3. **Role discipline is not negotiable.** No change may let a role skip a phase, bypass a gate, do another role's job, or write team artifacts into a project or git.
4. **Accuracy without waste.** Do not trim instructions to save tokens; route loading instead. Masters and routed sources are read fully, reference trees are searched, and escalation loads more on evidence.
5. **Never assume.** Instructions must tell the agent to verify project facts from files or commands, or ask the user.

## Making a change

1. Fork, branch, and make one focused change.
2. If you touch a master `SKILL.md`, keep its frontmatter `name` matching the folder name and its `description` to one short line.
3. Test by installing locally (`./install.sh`) and running one solo task and, for workflow changes, one team task.
4. Open a pull request describing what changed, why, and how you tested it.

## Reporting issues

Include your agent and version, the skill invoked, what you asked, what happened, and what you expected. Redact secrets and personal data.
