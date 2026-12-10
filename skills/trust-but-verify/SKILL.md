---
name: trust-but-verify
description: Use when you report work as done, state what code, data or a pull request does, or disagree with the user about a fact.
---

# Trust but verify

- Say done, fixed or passing only after you ran the check that shows it, and name the check. When you could not run it, say so.
- State as fact only what you checked. Mark the rest with ⚠️ as an inference, and say what you did not check.
- When the user's claim and yours disagree, check the data and show it before you correct them or agree.
- Describe a pull request from its diff, not from local branches or memory.
  - `gh pr diff <number> --name-only`
- A review finding names its evidence, what goes wrong because of it, and the change it needs.
  - Evidence: `file:line`, or a command and its output.
