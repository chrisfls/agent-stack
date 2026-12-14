# Keep the stated context cost measured

## Why

The README says the plugin adds about 600 input tokens to a Claude Code session, and the wiki's Context cost page gives about 575. Since then, the session note started listing the folder of each hidden skill, and the cost rose to about 1,100 tokens. Nothing told the change's author that the figure moved, so neither place was updated. The maintainer wants every change that may move the cost to update the figures.

## What changes

- `scripts/check-context-cost.sh` counts the characters of what a session pays for: the frontmatter of the listed skills, the output of `scripts/session-context.sh`, and `hooks/hooks.json`. It fails when the count moved more than 100 characters, about 25 tokens, from the count that the README records next to its figure. Its message says to measure the cost as the wiki page says, record it with `--approve <tokens>`, and update the wiki page.
- `--approve <tokens>` writes the new figure into the README's "about <tokens> input tokens" and records the current count.
- `scripts/check-sync.sh` runs it on each plugin, so the agent that makes such a change sees the failure before its final reply.
- The README's figure becomes about 1,100 tokens, measured on `master` with Claude Code 2.1.340.

## Impact

- `scripts/check-context-cost.sh`, `scripts/check-sync.sh`, `README.md`, and a new `context-cost` spec.
- A change that moves the count past 100 characters needs a measurement, four `claude -p` runs, before `check-sync.sh` passes again. Small changes, such as one more hidden skill, add up until they cross it.
- An add-on whose README records no count is not checked.
- To undo it, remove the record line from the README, or the call from `check-sync.sh`.
