---
name: address-feedback
description: Use when the user asks to address the feedback on their work, such as a ticket and its pull requests.
disable-model-invocation: true
metadata:
  index: engineering-rules-of-thumb
---

# Address feedback

1. Collect the work. From a ticket, add its open pull requests. From a pull request, add its ticket.
   - With no ticket or pull request named, take the user's open pull requests and their tickets.
2. For each pull request, follow `agent-stack:address-reviews`.
3. Then, for each ticket, follow `agent-stack:address-ticket-comments`, so that its replies can name the fixes from step 2.
4. Report by ticket, with its pull requests under it: what you answered, and what still waits on whom.
