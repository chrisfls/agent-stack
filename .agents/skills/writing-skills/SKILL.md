---
name: writing-skills
description: Use when creating, renaming, splitting or changing a skill, its description, its references, an index skill or a template, or when marking a check for hurry mode.
---

# Writing skills

Read the `references/` files the change needs:

- A new skill, or a new visibility or name: `visibility-and-names.md`.
- A new, moved or renamed skill: `placement.md`.
- An index skill, its template, or a skill that joins one: `index-skills.md`.
- A vendored or adapted skill: `vendored-skills.md`.
- A repository skill: `repository-skills.md`.
- A check that hurry mode may skip: `hurry-marks.md`.
- `skills/hard-unslop/ai-writing-patterns`: the `update-writing-patterns` repository skill instead.

## One type per skill

- Knowledge: what the agent needs to know, such as a convention. One subject and no steps, so a workflow loads only what a step needs.
- Workflow: numbered steps, each a stage of a process and the outcome it needs, not a fixed script. A step that needs knowledge names the skill or file that holds it, instead of repeating it.

## Rules

- Write short, unambiguous rules, one per line. Leave out what the agent would do anyway or its harness says, because needless rules lower success and raise cost.
- Write plain Markdown, headings, lists and code only, because decoration costs tokens, and a table row as a list item.
  - Fine: a marker the skill defines, such as ⚠️ for an inference, and formatting in a template or example of the skill's output.
- Add a rule only for a failure agents have shown, named in the commit message.
- Give a rule its reason or scope when the agent could misapply it. Write "never" only for a true absolute, because models read it as one.
- Give one short example after "such as", longer or several in sub-bullets.
- Write `description` as a trigger: "Use when <situation>." Add what it gives only if unclear.
- Quote a frontmatter value that holds ": " or " #". Amp refuses it and loads none of the plugin.
- In skill text, name a hidden skill as `[[skill:<name>]]` and a listed one as `<plugin>:<name>`.

## Size and sources

- Keep the body of `SKILL.md`, after its frontmatter, to 2,800 characters, since every load reads all of it. Move the rest into `references/`, and say when to read each file. It holds for repository skills too, though `scripts/check-skill-size.sh` checks only `skills/`, exempting index and vendored skills.
  - A longer body needs an audit with the `audit-skill-size-exceptions` repository skill, which any change to the body voids.
  - A reference file is never a skill of its own.
- Never link a page to read. Write what the agent needs in your own words, since a fetch can fail. Cache a document with the `cache-docs` repository skill.
  - Fine: an address the agent acts on, such as an API endpoint. Never Wikipedia.
- Put a skill's sources, with links, and the reasons for its rules in the commit message, not the repository.
- Test the change as the `skill-tests` repository skill says.
