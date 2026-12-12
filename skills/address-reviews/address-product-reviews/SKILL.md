---
name: address-product-reviews
description: Use when the user asks to address the feedback on a ticket, such as the questions and requests in its comments.
disable-model-invocation: true
metadata:
  owner: address-reviews
---

# Address product reviews

The team's own rules for its issue tracker win over this skill.

1. List the comments that wait on the user, as `chrisfls-stack:whats-up` says for the `ticket` scope. Skip those from bots and integrations.
2. Decide each one on its merits, as `chrisfls-stack:address-code-reviews` says.
3. Do the work. For code, push with `chrisfls-stack:keep-work-pushed`.
4. Answer each in its thread, where the tracker has threads, with a reply or a reaction, as `chrisfls-stack:know-your-audience` says for a ticket comment, and get approval as `chrisfls-stack:ask-before-notifying` says.
5. Change the ticket's state or assignee only as `chrisfls-stack:ask-before-notifying` says.
6. Report each comment you answered and each you left, and whom it waits on.
