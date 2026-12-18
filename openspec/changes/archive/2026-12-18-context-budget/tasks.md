# Tasks

## 1. The budget

- [x] 1.1 `README.md`: the `<!-- context-budget: 1,000 tokens -->` line, after the context-cost line
- [x] 1.2 `scripts/check-context-cost.sh`: `--approve` refuses a figure above the README's budget
- [x] 1.3 `docs/Context-cost.md`: the budget, and what to do when a change would cross it
- [x] 1.4 `context-cost` spec, through this change's delta

## 2. Checks

- [x] 2.1 In a sandbox copy, `--approve` refuses 1,100 and accepts 950 against the budget, and accepts any figure in a README without a budget line
- [x] 2.2 No skill changes, so no skill test
