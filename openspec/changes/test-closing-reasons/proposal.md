# Test the reason a pull request closed

## Why

A pull request that proposes a rule can close because its change test passed without the rule: agents already do what it asks. That reason holds only for today's models. A later model may stop doing it, and nothing would show it, so the rule would not come back. The pull request that proposed preferring a command-line tool to an MCP server closed this way.

A fix's test already goes into the skill's `## behavior:` cases, which run on every new model. A pull request closed for this reason has the same kind of test, and it is not kept anywhere.

## What changes

- The `skill-tests` repository skill says to copy the test of a pull request closed for this reason into `## behavior:`, in a commit that names the pull request.
- The `skill-tests` spec says so in a new requirement.
- The closed pull request's test runs as a persistent case of `stack-principles`.

## Impact

- `.agents/skills/skill-tests/SKILL.md`, the `skill-tests` spec, `evals/stack-principles.md`, and a change test in `evals/skill-tests/`.
- Each closed pull request adds one persistent case, so a full run costs 3 more runs for each.
- The persistent file's `max_turns: 12` also applies to any later behavior case of `stack-principles`.
- To undo it, delete the added bullet and the case.
