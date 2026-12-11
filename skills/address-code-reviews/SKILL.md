---
name: address-code-reviews
description: Use when the user asks to address the reviews of a pull request.
disable-model-invocation: true
metadata:
  index: engineering-rules-of-thumb
  index-trigger: when addressing a pull request's reviews
---

# Address code reviews

The project's own review rules win over this skill. Where they leave a choice to the user, such as whether a fix gets a reply, take this skill's answer instead of asking.

1. List the feedback that waits on the user, as `agent-stack:status-report` says for the `pr` scope, or for `pr-humans` or `pr-bots` when the user asks for only one.
2. Decide each item on its merits: agree, disagree, or answer a question. Who wrote it does not change the decision.
   - Judge each claim as `agent-stack:no-false-alarms` says for a finding.
3. Fix what you agree with, and push with `agent-stack:keep-work-pushed`. Request reviews again only as `agent-stack:no-review-nagging` says.
4. Answer by author. A reply about a fix names the commit that made it.
   - A bot that resolves its own threads after a fix: say nothing, unless you decline.
   - A bot that cannot read replies: say nothing.
   - Any other bot: reply with what changed, or why nothing did, then resolve.
   - A person: reply as `agent-stack:know-your-audience` says for a review reply, and get approval as `agent-stack:ask-before-notifying` says.
   - Resolve a person's thread after the fix is pushed and the reply posted, when the fix does what they asked or differs from it only in a nit.
     - Nits: another name, a nearby value, the same check in another place.
     - When the feedback is itself a nit, its detail is the point, so any difference from it is more than a nit.
   - When you disagree, or your fix differs by more than a nit, reply and leave the thread open, because the reviewer decides whether your reason holds.
5. List it again, and report how many threads remain and whom each waits on.
