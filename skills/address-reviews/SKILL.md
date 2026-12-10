---
name: address-reviews
description: Use when a pull request has review comments to answer, or when the user asks to address reviews.
---

# Address reviews

The project's own review rules win over this skill.

1. List the unresolved review threads, with the author of each thread's last comment. Also read the pull request's comments and review bodies, which hold feedback outside threads.
   - Threads: `gh api graphql` on `reviewThreads`, with `isResolved` and each thread's comments.
   - The rest: `gh pr view <number> --json comments,reviews`.
2. Skip a thread whose last comment is yours or the user's. It waits on the reviewer.
3. Decide each remaining item on its merits: agree, disagree, or answer a question. Who wrote it does not change the decision.
4. Fix what you agree with, and push with `chrisfls-agent-stack:keep-work-pushed`.
5. Answer by author. A reply about a fix names the commit that made it.
   - A bot that resolves its own threads after a fix: say nothing, unless you decline.
   - A bot that cannot read replies: say nothing.
   - Any other bot: reply with what changed, or why nothing did, then resolve.
   - A person: find out who they are, such as their role, their team and whether they own the code, and write the reply for that reader. Draft it with `chrisfls-agent-stack:ask-before-messaging`. Resolve only an agreed fix, and leave disagreements and choices the reviewer may question open for them.
6. List the threads again, and report how many remain and whom each waits on.
