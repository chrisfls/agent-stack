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
- Test each change in both harnesses. Test changes that affect Amp in an orb as well, because orbs see only what is in Git or in Amp's hosted repositories.

## Working in this repository

- Work on `master`.
- Run `claude plugin validate .` before each commit.
