# Prefer a CLI to an MCP server

## Why

An MCP server loads its tools into every session, whether the session uses them or not. Published measurements put Playwright's server at about 13,700 tokens and GitHub's at about 23,000, and one setup lost 76,000 tokens to MCP tools. A CLI with a good `--help`, or a few scripts that a skill names, costs a few hundred tokens, and only in the sessions that read it.

The `stack-principles` skill decides what to add to the stack, but says nothing about MCP servers. Agents mostly get this right without it. On the default branch, Haiku at low effort was asked which of an issue tracker's MCP server and CLI to give agents. It picked the CLI and named the context cost in 4 of 6 runs, and picked the MCP server once. Asked whether to add the MCP server, it picked the CLI in all 6 runs, citing the cost, though the skill loaded in only 2. With the rule, the replies that loaded the skill led with the cost.

## What changes

- `stack-principles` says, under "Skills first", to prefer a CLI with a good `--help`, or a script a skill names, to an MCP server, because the server's tools load in every session.
- To keep the skill's body under 2,800 characters, four phrases that repeat what their section already says are cut: "Aim for low complexity, high yield.", "so that no two skills overlap", "because this plugin is public", and two of the three examples of a fact a project documents.
- A new `stack-principles` spec holds the requirement.

## Impact

- `.agents/skills/stack-principles/SKILL.md`, a new spec, and a change test in `evals/stack-principles/`.
- It is a repository skill, so the plugin's users load nothing new.
- Left out: a check or hook that refuses an MCP server. The stack adds none of its own, and some services have no CLI.
- To undo it, revert the commit.
