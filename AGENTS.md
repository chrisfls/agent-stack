# Developing chrisfls-agent-stack

This repository is a plugin that installs a set of skills, and the few pieces that deliver them, into Claude Code and Amp. These guidelines are for agents that work on the repository. They are not part of what the plugin installs.

## Public content

This repository is meant to be public.

- Never add names, URLs, repositories, people, processes or data that belong to an employer, client or product. Write skills in general terms, such as "the team's issue tracker".
- Company-specific content belongs in a separate add-on that depends on this plugin. Never refer to any add-on from here.
- Never commit secrets. Skills and scripts read settings from environment variables with fixed names, and document each name they read.

## Skills first

- A skill is the default unit for knowledge, workflows, principles and conventions.
- Add a rule, an always-loaded instruction, a custom agent, a hook or plugin code only when a skill cannot provide the behavior. Say why in the commit message.
- Keep the always-loaded bootstrap to a few lines that tell the agent which skill to load first.
- Put internal principles and long guidance in files under a skill's `references/` folder, and tell the agent when to read each one. Do not make them listed skills.
- Behavior that must always happen belongs in a script, a hook or a permission, not in prose. Prose is guidance, not enforcement.
- Keep each concern in one place. Compose skills instead of copying text between them.

## Parity between Claude Code and Amp

Both harnesses must behave the same way. They do not need to use the same mechanism.

- Every `SKILL.md` must work in both. Only `name` and `description` are required.
- Claude Code-only frontmatter, such as `model`, `context: fork`, `paths` or `disable-model-invocation`, is allowed only when the skill still behaves correctly in Amp, which ignores it.
- Do not depend on Claude Code's `` !`command` `` syntax. Tell the agent to run the script instead.
- Keep logic in `scripts/`. The harness adapters only call it: `.claude-plugin/` and `hooks/` for Claude Code, `amp/` for Amp.
- When a skill hands work to a subagent, it gives the worker everything it needs in the prompt, including the path of any worker instructions. Never put main-agent-only behavior in a file that subagents also load.
- Check each change for real in both harnesses. Run every check that starts a model, such as a `claude` or `amp` session, in a local orb, never directly on the host. Orbs see only what is in Git or in Amp's hosted repositories, which also shows whether the change reaches them.

## Customization paranoia

Treat every customization as broken until a check proves it works, and as a risk to the user's own setup until proven otherwise.

- Claude Code and Amp change often. Check every claim about how a harness loads skills, hooks, plugins or instructions against its current documentation, or with a real check in a local orb. Never rely on memory, and name the harness version you checked in the commit message.
- Assume that a skill did not load, a hook did not fire and an instruction was not read, until a check shows otherwise.
- Never overwrite, delete or shadow the user's own settings, skills, agents, hooks or instruction files. Installing only adds, and removing takes away only what this plugin added.
- Check that every new name is free. It must not collide with a built-in skill or command, or with a common plugin.
- Every customization costs context and can break when a harness updates. Add one only when it pays for itself.

## Scripts and tests

- Write scripts in Bash. Use Python only when Bash cannot do the job cleanly. Do not write Node scripts.
- The Amp plugin API requires TypeScript, so the `amp/` adapter is the one exception. Keep it to calls into `scripts/`.
- Do not write unit tests for scripts. Test a script by running it for real in a sandbox: a temporary `HOME`, temporary folders, and local bare Git repositories in place of remote ones, so that nothing outside the sandbox changes.
- Never write tests that run a language model. A test, and any script it runs, must not start `claude`, `amp` or any other agent, or call a model API. Run checks that need a model directly instead, in a local orb, as described above.

## Working in this repository

- Work on `master`.
- Run `claude plugin validate .` before each commit.
