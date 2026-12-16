# Prefer a CLI to an MCP server

## Why

An MCP server loads its tools into every session, whether the session uses them or not. Published measurements put Playwright's server at about 13,700 tokens and GitHub's at about 23,000, and one setup lost 76,000 tokens to MCP tools. A CLI with a good `--help`, or a few scripts that a skill names, costs a few hundred tokens, and only in the sessions that read it.

The `stack-principles` skill decides what to add to the stack, but says nothing about MCP servers. Asked whether to give agents an issue tracker's MCP server or its CLI, Haiku at low effort did not pick the CLI for this reason in any of 6 runs on the default branch.

## What changes

- `stack-principles` says, under "Skills first", to prefer a CLI with a good `--help`, or a script a skill names, to an MCP server, because the server's tools load in every session.
- To keep the skill's body under 2,800 characters, four phrases that repeat what their section already says are cut: "Aim for low complexity, high yield.", "so that no two skills overlap", "because this plugin is public", and two of the three examples of a fact a project documents.
- A new `stack-principles` spec holds the requirement.

## Impact

- `.agents/skills/stack-principles/SKILL.md`, a new spec, and a change test in `evals/stack-principles/`.
- It is a repository skill, so the plugin's users load nothing new.
- Left out: a check or hook that refuses an MCP server. The stack adds none of its own, and some services have no CLI.
- To undo it, revert the commit.
