# Proposal: context-budget

## Why

Every session pays for the plugin's listed skills and its session note, whether it uses them or not. The maintainer set a budget of 1,000 input tokens in Claude Code for that idle cost. Today the plugin costs about 900, so two more listed skills could cross it, and nothing would say so: `check-context-cost.sh --approve` records any figure it is given.

## What changes

- `README.md` records the budget on a line of its own, `<!-- context-budget: 1,000 tokens -->`, next to the figure it limits.
- `check-context-cost.sh --approve <tokens>` refuses a figure above that budget, and says to hide a listed skill or shorten a description, or to raise the budget only when the maintainer agrees.
- `docs/Context-cost.md` states the budget and what to do when a change would cross it.

## Impact

- A change that pushes the measured cost past 1,000 tokens cannot pass `check-sync.sh` until it trims the cost or the budget line changes.
- A plugin whose README has no budget line, such as one that builds on this plugin, keeps today's behavior.
- The budget holds for Claude Code only, because the cost is measured only there.
