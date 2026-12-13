# Repository skills

A repository skill only maintains a repository, such as `cache-docs`. It lives in the repository's `.agents/skills/`, and the plugin never ships it. For how each harness finds it, and how a repository that vendors this one links it, load `harness-parity`.

- Give it no visibility fields, so that agents find it by its description. It loads only in its repository, so it costs no context elsewhere.
- List it in the "Repository skills" section of `AGENTS.md`, with the kind of change that loads it.
- Run `scripts/link-repository-skills.sh <repository root>` after adding, renaming or removing one, to update the links in `.claude/skills/`.
