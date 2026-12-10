---
name: address-reviews
description: Use when the user asks to address the reviews of a pull request.
disable-model-invocation: true
metadata:
  index: engineering-rules-of-thumb
---

# Address reviews

The project's own review rules win over this skill.

1. List the feedback that waits on the user, as `agent-stack:status-report` says for the `pr` scope, or for `pr-humans` or `pr-bots` when the user asks for only one.
2. Decide each item on its merits: agree, disagree, or answer a question. Who wrote it does not change the decision.
   - Agree that something breaks only when you can show a path that reaches the failure. A preference is not a bug.
3. Fix what you agree with, and push with `agent-stack:keep-work-pushed`.
4. Answer by author. A reply about a fix names the commit that made it.
   - A bot that resolves its own threads after a fix: say nothing, unless you decline.
   - A bot that cannot read replies: say nothing.
   - Any other bot: reply with what changed, or why nothing did, then resolve.
   - A person: reply as `agent-stack:know-your-audience` says for a review reply, and get approval as `agent-stack:ask-before-messaging` says.
   - After the reply is posted, resolve a person's thread when your fix does 76% to 100% of what they asked. Leave the rest open for them.
5. List it again, and report how many threads remain and whom each waits on.
