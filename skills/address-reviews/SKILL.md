---
name: address-reviews
description: Use when the user asks to address the feedback on their work, such as a ticket and its pull requests.
disable-model-invocation: true
metadata:
  index: engineering-rules-of-thumb
  index-trigger: when addressing the feedback on a ticket and its pull requests
---

# Address reviews

1. Collect the work and the feedback that waits on the user, as `agent-stack:status-report` says for every scope. With no ticket or pull request named, take all the user's open work.
2. For each pull request with waiting feedback, follow `agent-stack:address-code-reviews`.
3. Then, for each ticket with waiting comments, follow `agent-stack:address-product-reviews`, so that its replies can name the fixes from step 2.
4. Report by ticket, with its pull requests under it: what you answered, and what still waits on whom.
