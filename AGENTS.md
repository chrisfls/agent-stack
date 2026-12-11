# Developing agent-stack

This repository is a plugin that installs a set of skills, and the few pieces that deliver them, into Claude Code and Amp. These guidelines are for agents that work on the repository. They are not part of what the plugin installs.

## Public content

This repository is meant to be public.

- Never add names, URLs, repositories, people, processes or data that belong to an employer, client or product. Write skills in general terms, such as "the team's issue tracker".
- Company-specific content belongs in a separate add-on that depends on this plugin. Never refer to any add-on from here.
- Before each commit here, read the staged diff, `git diff --cached`, and the commit message for anything these rules forbid.

## Committing

- Work on `master`.
- Never commit secrets. Skills and scripts read settings from environment variables with fixed names, and document each name they read.
- Run `claude plugin validate .` from the root of the repository you commit in, before each commit.

## Repository skills

The rules for developing this repository live in repository skills, in `.claude/skills/`, where Claude Code reads them and Amp reads them through `.amp/settings.json`. The plugin ships only `skills/`, so its users never get them. Load the one for a change before making it:

- `stack-principles`: deciding what to add, change or remove, and where it belongs.
- `write-skills`: a skill, a template or an index skill.
- `write-scripts`: a script, a command-line tool or plugin code.
- `override-skills`: a skill that changes a skill of another plugin, or a split that lets one do so.
- `harness-parity`: anything that differs between Amp and Claude Code, an adapter, a hook, or vendoring this repository.
