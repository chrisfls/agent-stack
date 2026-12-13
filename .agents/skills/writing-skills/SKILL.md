---
name: writing-skills
description: Use when creating, renaming, splitting or changing a skill, its description, its references, an index skill or a template, or when marking a check for hurry mode.
---

# Writing skills

## Types

Every skill is one of two types. Keep each skill to one type.

- Knowledge: what the agent needs to know, such as a principle, a convention or how a system works. It has no steps. Give it one responsibility, one subject or one principle, so that a workflow loads only what its step needs.
- Workflow: numbered steps that the agent follows in order. It holds the order of the work, not the knowledge. When a step needs context, it names the knowledge skill or reference file that has it, so that the agent loads it at that step, instead of repeating it.

## Rules for every skill

- Write short, unambiguous rules, one per line, in as few words as possible. Leave out anything the agent would do anyway, or that the harness's own prompt already says, because instructions the agent does not need lower its success and raise its cost.
- Write skills in plain Markdown, without decoration, because agents follow the text the same without it and it costs tokens.
  - Use headings, lists and code.
  - Leave out tables, bold, italics, emoji, callouts and horizontal rules. Write each row of a table as a list item instead, with its key first.
  - A marker that the skill defines is fine, such as ⚠️ for an inference.
- Add a rule only for a failure that agents have shown, and name that failure in the commit message.
- Give a rule its reason or its scope when the agent could misapply it. Write "never" only for a true absolute, because current models read it as one.
- Keep examples out of the rule's sentence. Put them in sub-bullets under the rule they illustrate. The `description` is the exception, because the trigger needs them.

## Visibility

Give each skill the narrowest visibility that still lets it be found. Most skills are hidden.

- Hidden, the default: `disable-model-invocation: true` and `user-invocable: false`. It costs no context until it is loaded, and an index skill, another skill or the bootstrap names it.
- Command: only `disable-model-invocation: true`, for a workflow or a toggle that the user would start by hand, such as `ship-task` or `hurry-mode`.
- Listed: only `user-invocable: false`, for a skill of general use that the agent must load from the context at any time, without being told, such as `safe-delete`, or an index skill.
- In skill text, name a hidden skill as `[[skill:<name>]]`, and a listed skill as `<plugin>:<name>`. Claude Code's Skill tool refuses a hidden skill named any other way, and agents then skip it. The session context defines the form, as `harness-parity` says.

## Names and descriptions

For names in general, load `chrisfls-stack:naming-things`. For skills:

- Name a command, a skill that the user calls, with a short imperative phrase that is quick to type.
  - Good: `settle-names`, `sync-thoughts`.
  - A toggle ends in `-mode`, such as `hurry-mode`.
  - A stronger variant of another command keeps that command's name, with a prefix, such as `hard-unslop`.
- Name any other skill with a short, memorable phrase for the behavior it asks for. Prefer a familiar idiom or engineering term.
  - Good: `no-gold-plating`, `keep-work-pushed`, `naming-things`.
  - A verb-like name is fine when it reads well, such as `safe-delete`.
  - Avoid acronyms and generic labels, such as `mvp-code`.
  - A knowledge skill about one subject can take the subject's name, such as `incidents`.
- Name a skill that changes a skill of another plugin as the `override-skills` repository skill says.
- Give a name that no other skill in the stack uses, in any plugin or repository, because a shared name overrides or hides the other skill.
- Write `description` as a trigger, in the form "Use when <situation>.", such as "Use when writing a commit message." Add what the skill gives only when the trigger does not make it clear.

## Files of a skill

- Keep the body of a `SKILL.md`, after its frontmatter, to at most 2,800 characters, about 1,000 tokens, because the agent reads all of it every time the skill loads. Past that, move parts of it into files under its `references/` folder, such as one file per pattern, per team, per step or per cached document. `scripts/check-skill-size.sh`, which `check-sync.sh` runs, fails past the limit. Index skills and vendored skills are exempt.
  - Keep in `SKILL.md` what every use of the skill needs, and say when to read each file.
  - A skill may stay past the limit only when every use needs all of it, after an audit with the `audit-skill-size-exceptions` repository skill. Any change to its body voids the approval.
  - Never make a reference file a skill of its own.
- Never link a page to read in a skill or its reference files. Write what the agent needs into them instead, in your own words. An agent may fetch a link, which costs time and tokens and can fail.
  - Cache a document that a skill depends on, such as a runbook, with the `cache-docs` repository skill.
  - An address the agent acts on is not a link to read: a service's host, an API endpoint, a form to open.
  - Never link Wikipedia, in any file.
- Keep the sources of a skill, with their links, and the reasoning behind its rules, in the commit message that adds or changes it, not in a file of the repository. The skill keeps only what the agent needs, and a comment may name the source it adapts and its licence.
- Change `skills/hard-unslop/ai-writing-patterns` as the `update-writing-patterns` repository skill says.
- Test a skill change, and a skill's triggering, as the `skill-tests` repository skill says.

## Index skills

An index skill is a listed skill that routes the agent to hidden skills. This repository's `scripts/skill-index.sh <plugin root>` writes it, as `skills/<name>/SKILL.md`, from its template, `templates/<name>/SKILL.md`.

- Edit the template, never the generated file, and rerun the script after adding, removing or describing a skill. `scripts/check-sync.sh` reports an index skill that is out of date.
- In the template, `{{index}}` becomes one line per skill that joins it, with its name, as `[[skill:<name>]]` when it is hidden, and its description. `{{triggers}}` in its `description` becomes every one of those triggers, so that the listed description covers them all.
- An index skill's `description` may be at most 1024 characters, the Agent Skills limit, because harnesses cut or refuse a longer one. Give a skill with a long trigger a shorter one for the index, with `index-trigger: when <situation>` under `metadata:`. `skill-index.sh` fails past the limit.
- A skill joins an index skill with `index: <index skill>` under `metadata:` in its frontmatter. A vendored skill, which cannot carry it, joins with a row in `vendor/index.tsv`.
- A command joins an index skill only when its situation comes up without the user asking for that workflow, such as two failed attempts for `stop-digging`, or a why-question for `why`. A command that runs only when the user asks for it, such as `ship-task` or a mode, stays out, because the index's description loads in every session and the user starts the command by hand.
- `engineering` is this plugin's index skill. Engineering skills, such as `no-gold-plating`, `no-guesswork` and `stop-digging`, join it.

## Where skills live

A skill lives inside the folder of its owner, the skill it is part of, so that `skills/` shows people only the skills that stand on their own. Depth follows the chain of owners.

- Declare the owner with `owner: <skill>` under `metadata:`. A vendored skill, which cannot carry it, gets a row in `vendor/owners.tsv`: the skill, a tab, its owner.
- A hidden skill that is no command and joins an index skill has that index skill for its owner, without declaring it. Every other skill needs an explicit `owner:` to nest, a command that joins an index skill included, and else lives in `skills/<name>/`.
- An owner names each skill it owns, as `[[skill:<name>]]` or `<plugin>:<name>`, in its `SKILL.md` or `references/`, because it runs that skill or routes to it as part of its own job. An index skill does so through its generated list. A skill that nothing calls does not belong in another's folder.
- Claude Code registers only `skills/<name>/SKILL.md`. List the folder of each nested command, or listed skill, as `"./skills/<owner>/<name>"` under `"skills"` in `.claude-plugin/plugin.json`. A hidden skill that is no command needs no line, because Claude Code loads it by path.
- `scripts/check-placement.sh`, which `check-sync.sh` runs on every layer, fails when a skill is not in its owner's folder, an owner does not exist or does not name its skill, the manifest and the nested folders disagree, a relative path such as `../../scripts/x` does not resolve from its file, or a `vendor/sources.tsv` destination does not exist.
- Count each `../` of a relative path from the file that holds it, and fix it when a skill moves.
- A plugin with a `README.md` lists every skill in its catalog, as a table row whose first cell links to the skill's `SKILL.md`. Add the row when you add a skill, and remove or fix it when you remove or move one. `scripts/check-readme.sh`, which `check-sync.sh` runs on every layer, fails for a skill with no row or more than one, and for a row whose link points to no skill.

## Vendored skills

Vendored skills, listed in `vendor/sources.tsv`, stay as their authors wrote them. Do not edit them here. After moving one, update its destination in `vendor/sources.tsv`, and run `scripts/vendor-fetch.sh` to confirm that the copy comes out unchanged.

## Repository skills

Skills that only maintain a repository, such as `cache-docs`, live in its `.agents/skills/`, which Amp reads. Claude Code reads only `.claude/skills/`, so `scripts/link-repository-skills.sh <repository root>` links each of them there. The plugin ships only `skills/`, so its users never get them.

- Give them no visibility fields, so that agents find them by their description. They load only in their repository, so they cost no context elsewhere.
- For how a repository that vendors this one links them, load `harness-parity`.

## Hurry marks

`skills/hurry-mode` lets the user trade slow checks for speed. Each skill decides which of its checks hurry mode may skip.

- Mark a check "unless in a hurry" only when it is slow and a later step still catches what it misses.
  - Rerunning checks before a push that CI also runs.
  - Starting the app to try a change.
  - A long automated review before a human one.
- Keep every check that guards against harm no later step can undo, even in a hurry. Leave it unmarked.
  - Lost work, leaked secrets, a failing change on a branch that deploys, production data, messages sent to people.
- When hurry mode should change a step instead of skipping a check, add a line that starts with "Hurry rule:" to that skill.
  - `restack`: "Hurry rule: restack at once, without waiting for the stack to be idle."
