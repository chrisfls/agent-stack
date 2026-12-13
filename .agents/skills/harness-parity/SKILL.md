---
name: harness-parity
description: Use when a change touches how the plugin works in Amp or Claude Code, such as an adapter, a hook, the session context, a skill's frontmatter, a skill that names a tool, UI or path of Amp or Claude Code, or a repository that vendors this one.
---

# Harness parity

Amp is the main harness. Claude Code is the second, on its own or inside T3 Code, Paseo or Orca. Support no other harness.

Every harness must behave the same way. They do not need to use the same mechanism.

Read the file in `references/` that the change needs:

- An adapter, a hook, the session context, hidden skills (`disable-model-invocation`), nested skills, `AGENTS.md` or repository skills: `skill-delivery.md`.
- A repository that vendors this one, or a change to what it copies or links: `vendoring.md`.

## Skills

- Write each step with tools that work in every harness, such as Git and `gh`.
- Name a harness, its tools or its UI only in `skills/harnesses`. A step that needs a harness's own tool names the operation and points at that skill, so that no other skill steers an agent toward a harness it is not running in.
  - When the user asks for a change in one harness's terms, such as an Amp Space, write it in terms that hold in every harness, such as a group of threads, and keep the harness's term in its file under `skills/harnesses/references/`.
  - Each harness has its own file there, with an entry for every operation under the same headings. Add a new operation to every file, with a fallback where a harness lacks the feature, such as a local URL where there is no portal.
  - Mark an entry that no source or test confirmed with ⚠️.
  - Give Amp separate entries for an orb and a runner when the step differs, because an orb's checkout belongs to its thread alone, and a runner's checkouts are shared.
  - An add-on may name a harness in a sub-bullet for its own facts that differ by harness, such as which MCP server reaches a service.
- Only `name` and `description` are required in a `SKILL.md`. Claude Code-only frontmatter, such as `model`, `context: fork` or `paths`, is allowed only when the skill still behaves correctly in Amp, which ignores it.
- Do not depend on Claude Code's `` !`command` `` syntax. Tell the agent to run the script instead.
- A skill that hands work to a subagent gives it everything it needs in the prompt, including the path of any worker instructions. Never put main-agent-only behavior in a file that subagents also load, because they would follow it too.

## Checking a change

- Test behavior, such as whether a skill triggers or changes the outcome, only in Claude Code, as the `skill-tests` repository skill says. Never run tests or evals in Amp.
- In Amp, check only that the plugin installs, its skills register, and the session context arrives.
- Run every check that starts a model in an isolated environment, such as an orb or the eval sandbox, not directly on the host. An orb sees only what is in Git or in Amp's hosted repositories, which also shows whether the change reaches it.
