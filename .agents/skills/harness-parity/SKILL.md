---
name: harness-parity
description: Use when a change touches how the plugin works in Amp or Claude Code, such as an adapter, a hook, the session context, a skill's frontmatter, a skill that names a tool, UI or path of Amp or Claude Code, or a repository that vendors this one.
---

# Harness parity

Amp is the main harness. Claude Code is the second, on its own or inside T3 Code, Paseo or Orca. Support no other harness.

Every harness must behave the same way. They do not need to use the same mechanism.

## Skills

- Write each step with tools that work in every harness, such as Git and `gh`.
- When the user asks for a change in one harness's terms, such as an Amp Space, write it in terms that hold in every harness, such as a group of threads, and keep the harness's own term in its file under `skills/harnesses/references/`.
- Name a harness, its tools or its UI only in `skills/harnesses`. A step that needs a harness's own tool names the operation and points at that skill, so that no other plugin skill steers an agent toward a harness it is not running in.
  - Each harness has its own file under `skills/harnesses/references/`, with an entry for every operation under the same headings, so that an agent reads only the file for its harness.
  - Add a missing operation to every one of those files, with a fallback for a harness that lacks the feature, such as a local URL where there is no portal.
  - Mark an entry that no source or test confirmed with ⚠️.
  - Give Amp separate entries for an orb and a runner when the step differs, because an orb's checkout belongs to its thread alone, and a runner's checkouts are shared.
  - An add-on may name a harness in a sub-bullet for its own facts that differ by harness, such as which MCP server reaches a service.
- Every `SKILL.md` must work in every harness. Only `name` and `description` are required.
- Claude Code-only frontmatter, such as `model`, `context: fork` or `paths`, is allowed only when the skill still behaves correctly in Amp, which ignores it.
- Do not depend on Claude Code's `` !`command` `` syntax. Tell the agent to run the script instead.
- When a skill hands work to a subagent, it gives the worker everything it needs in the prompt, including the path of any worker instructions. Never put main-agent-only behavior in a file that subagents also load, because they would follow it too.

## How each harness delivers skills

For which visibility to give a skill, load `writing-skills`.

- `disable-model-invocation: true` hides a skill in both harnesses: the model does not pick it on its own. Other skills name it as `[[skill:<name>]]`, without a plugin, because names are unique across the stack. Each plugin's session context defines the form for its own skills.
  - Claude Code: read the skill's `SKILL.md` by path, and never call the Skill tool for it. The Skill tool refuses each hidden skill that Claude Code registers, and tells the agent not to do its work by other means, which agents obey. A qualified name, `chrisfls-stack:<name>`, draws that call, so the note sends one to the path only when the skills list leaves it out. A listed skill, such as `engineering`, still loads through the Skill tool.
  - Amp: the adapter registers hidden skills with `listed: false`, so the skill tool still loads them by name. The note says so, because otherwise the model takes a skill missing from its list for one that is not installed.
- A skill lives in its owner's folder, at any depth, as `writing-skills` says. Claude Code registers only `skills/<name>/SKILL.md` by itself, so `.claude-plugin/plugin.json` lists the folder of each nested command or listed skill under `"skills"`. It needs no line for a hidden skill that is no command, which the SessionStart note sends the agent to by path. The Amp adapter registers each skill from the folder that `scripts/skills.sh` gives, at any depth.
- Users can call each skill that does not set `user-invocable: false` as a command. Claude Code offers `/<plugin>:<name>`, and the Amp adapter adds a command palette entry. `scripts/skills.sh` reports which skills are commands.
- The SessionStart hook's note on hidden skills defines `[[skill:<name>]]`: a hidden skill of whichever plugin lists it, at `<plugin root>/skills/<folder>/SKILL.md`. Each plugin prints its own line, with the folder of each of its hidden skills, which `session-context.sh` takes from `scripts/skills.sh` at the start of each session. Never give a glob such as `skills/**/<name>/` instead: a small model drops the `**/` and reads a path that does not exist. The note also says to read a hidden skill only where something names it, because otherwise a name in the list loads its skill without the index. Keep the rest of the note short, because it costs tokens in every session.
- A plugin's `session-context.md`, when it exists, starts every session: Claude Code's SessionStart hook prints it, and the Amp adapter adds it to the first message of each thread. The adapter skips it when Amp's user-level `~/.config/amp/AGENTS.md` already holds it, since a runner thread's first turn can start before the plugins are ready, so that no hook runs for it, while that file reaches every turn. Keep it to a few lines, for behavior that must hold from the first turn, such as a mode that starts on, or which skill to load before a task.
- Keep repository rules in `AGENTS.md`, which Amp reads. Claude Code reads `CLAUDE.md` instead, so keep `CLAUDE.md` as the single line `@AGENTS.md`, with no rules of its own.
- Keep repository skills in `.agents/skills/`, which Amp reads. Claude Code reads only `.claude/skills/`, so that folder holds a link to each of them and nothing else, made by `scripts/link-repository-skills.sh`. Amp lists a skill that it finds in both folders once, from `.agents/skills/`.
- Keep logic in `scripts/`. The harness adapters only call it: `.claude-plugin/` and `hooks/` for Claude Code, `amp/` for Amp.

## Repositories that vendor this one

A repository that vendors this plugin as a submodule, such as an add-on, keeps two things in step with it. Redo each after changing its source here, and after each update of the submodule there.

- The adapter: `scripts/install-adapter.sh <add-on root>` copies it unchanged. After changing `index.ts`, `amp/index.ts`, `hooks/hooks.json`, `scripts/skills.sh` or `scripts/session-context.sh`, rerun it in each add-on. `--check` reports copies that are out of date.
- The repository skills: `scripts/link-repository-skills.sh <repository root> <submodule path>` links each of them from that repository's `.agents/skills/`, because neither harness reliably finds skills inside a submodule, and then links every entry of `.agents/skills/` from `.claude/skills/`. Both harnesses follow symlinked skill folders, through more than one link. Run it against the submodule the repository vendors directly, whose own links already cover what that one vendors. `--check` reports links that are missing or broken.

## Checking a change

- Test behavior, such as whether a skill triggers or changes the outcome, only in Claude Code, such as with `claude plugin eval`. Never run tests or evals in Amp. The `skill-tests` repository skill says how.
- In Amp, check only that the pieces the plugin needs there work: it installs, its skills register, and the session context arrives.
- Run every check that starts a model, such as a `claude` or `amp` session, in an isolated environment, such as an orb or the eval sandbox, not directly on the host. Orbs see only what is in Git or in Amp's hosted repositories, which also shows whether the change reaches them.
