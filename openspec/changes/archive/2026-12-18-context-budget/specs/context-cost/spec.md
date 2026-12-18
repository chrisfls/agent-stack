## ADDED Requirements

### Requirement: A budget for the stated cost

`check-context-cost.sh --approve <tokens>` SHALL refuse a figure above the budget that `README.md` records on a line `<!-- context-budget: <tokens> tokens -->`, and change nothing. Its message MUST say to hide a listed skill or shorten a description, and to raise the budget only when the maintainer agrees. A README without that line SHALL have no budget. This plugin's `README.md` SHALL set a budget of 1,000 tokens.

#### Scenario: A figure over the budget

- GIVEN a README with a budget of 1,000 tokens
- WHEN the author runs `check-context-cost.sh --approve 1,100`
- THEN it fails, the README is unchanged, and the message says to hide a listed skill or shorten a description

#### Scenario: A figure within the budget

- GIVEN a README with a budget of 1,000 tokens
- WHEN the author runs `check-context-cost.sh --approve 950`
- THEN the README says "about 950 input tokens" and records the current count

#### Scenario: A plugin with no budget

- GIVEN a README with a context-cost line and no budget line
- WHEN the author runs `check-context-cost.sh --approve 5,000`
- THEN the README says "about 5,000 input tokens"
