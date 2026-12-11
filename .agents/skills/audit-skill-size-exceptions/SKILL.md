---
name: audit-skill-size-exceptions
description: Use when a skill's body is past the size limit, or a split skill makes every use read the same reference file, and it may need a size exception.
---

# Audit skill size exceptions

A skill may stay past the size limit only when every use needs its whole body. Three subagents decide it, each on its own model, so that no single agent both argues and decides. Do not do their work yourself. Start each subagent with its model and thinking as `agent-stack:harnesses` says, one after the other, and give each the full brief, because none of them loads this skill.

1. Collect, for the skill: the path of its `SKILL.md`, its `references/` files, `research/<skill>.md`, and the skills that name it, from a search of `skills/` across the layers.
2. Auditor subagent, on Opus at high thinking. Brief it to:
   - List the situations that load the skill, from its trigger and the skills that name it.
   - For each part of the body and each reference file, say which of those uses read it.
   - Propose what one `SKILL.md` would hold: everything every use reads, and only that.
   - Conclude: grant, when the proposal is past 2,800 characters and every part of it is read on every use; otherwise reject, and say what stays split.
   - Change no file.
3. Challenger subagent, on Sonnet at high thinking. Give it the same paths and the auditor's report. Brief it to:
   - Check each claim against the files.
   - Make the strongest case against the conclusion: a use that skips a part, a part that a shorter rule could replace, or a split that costs less than the context.
   - Change no file.
4. Judge subagent, on Haiku at high thinking. Give it the paths, both reports and the plugin root. Brief it to decide on the evidence, not on which report sounds surer, and then:
   - On grant: move the content the proposal names into `SKILL.md`, delete the reference files left empty, and remove the lines that pointed to them. Run `scripts/check-skill-size.sh --approve <skill> <plugin root>` from this repository. Write the audit in `research/<skill>.md` under the heading it prints: the uses, why each needs the whole body, and the challenger's best objection with why it failed.
   - On reject: leave `SKILL.md` as it is, and write in `research/<skill>.md`, under `## Size exception rejected (<date>)`, what stays split and why, so that the next audit starts from it.
   - Report what it changed.
5. Read the diff, run `scripts/check-sync.sh <plugin root>`, and commit as the repository says.
