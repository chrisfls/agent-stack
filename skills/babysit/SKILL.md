---
name: babysit
description: Use when the user asks to babysit, watch or keep tending their pull requests or tickets until the feedback on them stops.
disable-model-invocation: true
---

# Babysit

Keep addressing the feedback on the user's work in rounds, until nothing waits on them.

## What to address

Take the scope from the user's words. Without one, take everything.

- Code reviews only, such as "babysit the reviews" or "only the bots": [[skill:address-code-reviews]], with the `pr`, `pr-humans` or `pr-bots` scope of [[skill:whats-up]].
- Ticket comments only: [[skill:address-product-reviews]].
- Everything, or a ticket and its pull requests: [[skill:address-reviews]].

## Each round

1. Run the skill for the scope. Act only on feedback newer than your last push or reply, because older feedback was already answered.
2. Check each finding against the current code before you act on it. A finding about code that has since changed gets a reply saying so, not a fix.
3. When the base branch moved, rebase onto it, and push with [[skill:keep-work-pushed]].
4. Post nothing that only says you are still watching, or that a round found nothing.

## Between rounds

- Wait as [[skill:harnesses]] says for "Watch a pull request".
- A ticket without pull requests has no watch: run one round, then stop.

## Stop

Stop, and report as the skill for the scope says, when:

- nothing waits on the user and the checks pass;
- every pull request merged or closed;
- a pull request became obsolete, such as its change landing in another one;
- what remains waits on a person, not on the user;
- you disagree with a finding, so the reviewer decides;
- five rounds have pushed fixes for bots' findings, because a bot can find something new after every push;
- a finding asks to undo what an earlier round fixed, because the rounds would go in circles.
