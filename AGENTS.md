# Developing agent-stack

This repository is a plugin that installs a set of skills, and the few pieces that deliver them, into Claude Code and Amp. These guidelines are for agents that work on the repository. They are not part of what the plugin installs.

## Philosophy

This stack follows the Pareto principle, also called the 80/20 rule: about 20% of the effort often reaches 80% of the results. The goal is that sweet spot, low complexity with high yield.

- Choose the simplest change that delivers most of the value.
- Stop when more work adds complexity faster than it adds results.

## Public content

This repository is meant to be public.

- Never add names, URLs, repositories, people, processes or data that belong to an employer, client or product. Write skills in general terms, such as "the team's issue tracker".
- Company-specific content belongs in a separate add-on that depends on this plugin. Never refer to any add-on from here.
- Never commit secrets. Skills and scripts read settings from environment variables with fixed names, and document each name they read.

## Skills first

- A skill is the default unit for knowledge, workflows, principles and conventions.
- Add a rule, an always-loaded instruction, a custom agent, a hook or plugin code only when a skill cannot provide the behavior. Say why in the commit message.
- Keep the always-loaded bootstrap to a few lines that tell the agent which skill to load first.
- Behavior that must always happen belongs in a script, a hook or a permission, not in prose. Prose is guidance, not enforcement.

## Single source of truth

Each fact lives in one place, and everything else points at it. A copy drifts from its source without anyone noticing.

- Give each skill one concern, and keep that concern out of every other skill, so that each skill has a clear distinction from the rest.
- A skill builds on another by naming it at the step that needs it, and leaves that skill's details to it.
  - `address-feedback` runs `address-reviews` for each pull request, and says nothing about how to read pull requests or their comments.
- When two skills need the same rule, keep it in the skill whose concern it is, and have the other name that skill.
- When a project documents a fact, such as its branch names, review rules or setup, a skill names the project's file instead of restating it.
- An add-on names the skill or file of this plugin that holds a fact, instead of copying it. When it changes a convention, it names the source it overrides and states only the difference.

## Writing skills

Every skill is one of two types. Keep each skill to one type.

- Knowledge: what the agent needs to know, such as a principle, a convention or how a system works. It has no steps. Give it one responsibility, one subject or one principle, so that a workflow loads only what its step needs.
- Workflow: numbered steps that the agent follows in order. It holds the order of the work, not the knowledge. When a step needs context, it names the knowledge skill or reference file that has it, so that the agent loads it at that step, instead of repeating it.

Rules for every skill:

- Write short, unambiguous rules, one per line, in as few words as possible. Leave out anything the agent would do anyway, or that the harness's own prompt already says, because instructions the agent does not need lower its success and raise its cost.
- Write skills in plain Markdown, without decoration, because agents follow the text the same without it and it costs tokens.
  - Use headings, lists and code.
  - Leave out tables, bold, italics, emoji, callouts and horizontal rules. Write each row of a table as a list item instead, with its key first.
  - A marker that the skill defines is fine, such as ⚠️ for an inference.
- Add a rule only for a failure that agents have shown, and name that failure in the commit message.
- Give a rule its reason or its scope when the agent could misapply it. Write "never" only for a true absolute, because current models read it as one.
- Keep examples out of the rule's sentence. Put them in sub-bullets under the rule they illustrate. The `description` is the exception, because the trigger needs them.
- Give each skill the narrowest visibility that still lets it be found. Most skills are hidden.
  - Hidden, the default: `disable-model-invocation: true` and `user-invocable: false`. It costs no context until it is loaded, and an index skill, another skill or the bootstrap names it.
  - Command: only `disable-model-invocation: true`, for a workflow or a toggle that the user would start by hand, such as `ship-task` or `hurry-mode`.
  - Listed: only `user-invocable: false`, for a skill of general use that the agent must load from the context at any time, without being told, such as `keep-work-pushed`, or an index skill.
- Name a skill that the user calls as a command with a short imperative phrase that is quick to type.
  - Good: `settle-names`, `sync-thoughts`.
  - A toggle ends in `-mode`, such as `hurry-mode`.
  - A stronger variant of another command keeps that command's name, with a prefix, such as `hard-unslop`.
- Name any other skill with a short, memorable phrase for the behavior it asks for. Prefer a familiar idiom or engineering term.
  - Good: `no-gold-plating`, `keep-work-pushed`, `naming-things`.
  - Avoid acronyms and generic labels, such as `mvp-code`.
  - A knowledge skill about one subject can take the subject's name, such as `incidents`.
- Write `description` as a trigger, in the form "Use when <situation>.", such as "Use when writing a commit message." Add what the skill gives only when the trigger does not make it clear.
- Keep a skill in its `SKILL.md`. Split parts of it into files under its `references/` folder only when `SKILL.md` would grow past about 100 lines with them, and the files divide it clearly, such as one file per pattern, per team or per cached document. Splitting a short skill saves little, and costs the agent a read and the maintainer another file.
  - In `SKILL.md`, say when to read each file.
  - Never make a reference file a skill of its own.
- Never link a page to read in a skill or its reference files. Write what the agent needs into them instead, in your own words. An agent may fetch a link, which costs time and tokens and can fail.
  - Cache a document that a skill depends on, such as a runbook, with the `cache-docs` repository skill.
  - An address the agent acts on is not a link to read: a service's host, an API endpoint, a form to open.
  - Never link Wikipedia, in any file.
- Keep the sources of a skill, with their links, and the reasoning behind its rules, in `research/<skill>.md`. No skill in `skills/` names the `research/` folder, so agents never load it. It is for maintainers and `cache-docs`.
- An index skill is a listed skill that routes the agent to hidden skills. `scripts/skill-index.sh <plugin root>` writes it, as `skills/<name>/SKILL.md`, from its template, `templates/<name>/SKILL.md`. Edit the template, never the generated file, and rerun the script after adding, removing or describing a skill. `scripts/check-sync.sh` reports an index skill that is out of date.
  - In the template, `{{index}}` becomes one line per skill that joins it, with its qualified name and description. `{{triggers}}` in its `description` becomes every one of those triggers, so that the listed description covers them all.
  - A skill joins an index skill with `index: <index skill>` under `metadata:` in its frontmatter. A vendored skill, which cannot carry it, joins with a row in `vendor/index.tsv`.
  - `engineering-rules-of-thumb` is this plugin's index skill. Engineering skills, such as `no-gold-plating`, `no-guesswork` and `stop-digging`, join it.
- Vendored skills, listed in `vendor/sources.tsv`, stay as their authors wrote them. Do not edit them here.

## Repository skills

Skills that only maintain this repository, such as `cache-docs`, live in `.agents/skills/`, where Amp reads them. Claude Code reads them through a symlink in `.claude/skills/`. The plugin ships only `skills/`, so its users never get them.

- A repository that vendors this one links each of them from its own `.agents/skills/` and `.claude/skills/`, because neither harness reliably finds skills inside a submodule. Both follow symlinked skill folders.

## Hurry mode

`skills/hurry-mode` lets the user trade slow checks for speed. Each skill decides which of its checks hurry mode may skip.

- Mark a check "unless in a hurry" only when it is slow and a later step still catches what it misses.
  - Rerunning checks before a push that CI also runs.
  - Starting the app to try a change.
  - A long automated review before a human one.
- Keep every check that guards against harm no later step can undo, even in a hurry. Leave it unmarked.
  - Lost work, leaked secrets, a failing change on a branch that deploys, production data, messages sent to people.
- When hurry mode should change a step instead of skipping a check, add a line that starts with "Hurry rule:" to that skill.
  - `restack`: "Hurry rule: restack at once, without waiting for the stack to be idle."

## Updating the AI writing patterns

`skills/ai-writing-patterns` is a catalogue that this repository maintains, written in its own words from the sources in `research/ai-writing-patterns.md`.

- Add a pattern only after it shows up in real model output.
- Before adding a pattern, look for one that covers it, and widen that one instead.
- Give each pattern its own file, `references/patterns/<number>-<name>.md`, with its signs, its fix and when to keep it, so that agents load only the patterns they find.
- Link each file from one line of the `SKILL.md` list. Make that line specific enough to spot the pattern without opening the file.
- Keep a pattern's number. A removed pattern leaves a gap, and a new one takes the next number.
- Remove a pattern when models stop producing it, or when its fixes keep damaging good text.
- Never paste text from a source. Rewrite each idea, with new examples.
- Take patterns from a source, not its rewriting style. Humanizing rewrites make text look and sound strange.
- `hard-unslop` corrects text with `unslop` and this catalogue, and `know-your-audience` says which text other people read gets it. Keep the patterns and their rules in `ai-writing-patterns`, the correcting steps in `hard-unslop`, and what each destination needs in `know-your-audience`.
- To find new patterns, read what changed in each source since the commit recorded in `research/ai-writing-patterns.md`. Then update that commit, or add the source with its commit.

## Prefer changing the agent stack over recording memories

When the user states a preference, correction or convention that should last, change the stack instead of saving it to agent memory. Memory stays in one harness on one machine. The stack reaches every agent that loads it.

- Put general preferences in this repository. Use a rule in this file when the preference is about developing the stack, and a skill when it is about how agents should work anywhere.
- Preferences that belong to one team or one person go in the add-on for that audience, split the same way.
- Keep agent memory for notes that matter only on the machine the agent runs on, such as local paths and installed tools.
- Record only what will still hold in six months. When a script, hook or permission can enforce it, add that instead of prose, as "Skills first" says.
- Before adding a rule or skill, look for one that already covers the subject, and change it instead.

## Harnesses

Amp is the main harness. Claude Code is the second, on its own or inside T3 Code. Support no other harness.

Every harness must behave the same way. They do not need to use the same mechanism.

- Write each step with tools that work in every harness, such as Git and `gh`.
- Name a harness, its tools or its UI only in `skills/harnesses`. A step that needs a harness's own tool names the operation and points at that skill, so that no other skill steers an agent toward a harness it is not running in. Add a missing operation there, with an entry for each harness, and a fallback for a harness that lacks the feature, such as a local URL where there is no portal.
  - Give Amp separate entries for an orb and a runner when the step differs, because an orb's checkout belongs to its thread alone, and a runner's checkouts are shared.
  - An add-on may name a harness in a sub-bullet for its own facts that differ by harness, such as which MCP server reaches a service.
- Every `SKILL.md` must work in every harness. Only `name` and `description` are required.
- Claude Code-only frontmatter, such as `model`, `context: fork` or `paths`, is allowed only when the skill still behaves correctly in Amp, which ignores it.
- `disable-model-invocation: true` hides a skill in both harnesses: the model does not pick it on its own. Other skills name it by its qualified name, `agent-stack:<name>`. In Claude Code, the plugin's SessionStart hook tells the agent to read hidden skills by path, because the Skill tool refuses them. In Amp, the adapter registers them with `listed: false`, so the skill tool still loads them by name.
- Users can call each skill that does not set `user-invocable: false` as a command. Claude Code offers `/<plugin>:<name>`, and the Amp adapter adds a command palette entry. `scripts/skills.sh` reports which skills are commands.
- A plugin's `session-context.md`, when it exists, starts every session: Claude Code's SessionStart hook prints it, and the Amp adapter adds it to the first message of each thread. Keep it to a few lines, for behavior that must hold from the first turn, such as a mode that starts on.
- Do not depend on Claude Code's `` !`command` `` syntax. Tell the agent to run the script instead.
- Keep logic in `scripts/`. The harness adapters only call it: `.claude-plugin/` and `hooks/` for Claude Code, `amp/` for Amp.
- An add-on plugin gets the same adapter with `scripts/install-adapter.sh <add-on root>`, which copies it unchanged. After changing `index.ts`, `amp/index.ts`, `hooks/hooks.json`, `scripts/skills.sh` or `scripts/session-context.sh`, rerun it in each add-on. `--check` reports copies that are out of date.
- When a skill hands work to a subagent, it gives the worker everything it needs in the prompt, including the path of any worker instructions. Never put main-agent-only behavior in a file that subagents also load, because they would follow it too.
- Check each change for real in both harnesses. Run every check that starts a model, such as a `claude` or `amp` session, in a local orb, not directly on the host. Orbs see only what is in Git or in Amp's hosted repositories, which also shows whether the change reaches them.

## Versioning paranoia

Commit and push as often as possible, so that no work exists only in one checkout.

- Commit each step as soon as it works, even a small one, and push right after each commit.
- Commit and push all work before a task ends, and before a risky operation.
- Keep each commit to one change, so that it is easy to review and to revert.
- `scripts/check-sync.sh` enforces this at the end of each turn. It runs from a Claude Code Stop hook in `.claude/settings.json` and from an Amp plugin in `.amp/plugins/`. It sends the agent back once when the repository or any submodule has uncommitted, unpushed or unpulled commits, a detached HEAD, or a submodule commit its parent has not recorded. A repository that vendors this one adds the same two files, pointing at this script.

## Scripts and tests

- Write scripts and command-line tools in Bash.
- Use Python only when a Bash version would be impossible to maintain or too slow. Say which one in the commit message.
- Use TypeScript only for harness plugin code whose API requires it, such as the Amp plugins in `amp/` and `.amp/plugins/`. Keep that code to calls into `scripts/`. Never write a script or command-line tool in TypeScript or JavaScript.
- `package.json` and `tsconfig.json` exist only to type-check the plugin code. Run `npm install` once, then `npm run typecheck` after changing a `.ts` file. Nothing in `package.json` runs at runtime, so never add runtime dependencies or scripts to it.
- Do not write unit tests for scripts. Test a script by running it for real in a sandbox: a temporary `HOME`, temporary folders, and local bare Git repositories in place of remote ones, so that nothing outside the sandbox changes.
- Never write tests that run a language model. A test, and any script it runs, must not start `claude`, `amp` or any other agent, or call a model API. Run checks that need a model directly instead, in a local orb, as described above.

## Working in this repository

- Work on `master`.
- Run `claude plugin validate .` before each commit.
