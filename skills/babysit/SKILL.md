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

## The cap

Take the cap from the user's request: a number of rounds, a deadline or time window, both, or none. Without one, five rounds. A round counts when it pushed fixes for bots' findings.

- Rounds and a window, such as "five reviews over five hours": pace them over the window yourself, batching findings that arrive together. No more rounds than asked. Stop at the deadline.
- "No cap" or "until it's clean" removes the cap. The other stops still apply.

## Each round

1. Run the skill for the scope. Act only on feedback newer than your last push or reply, because older feedback was already answered.
2. Check each finding against the current code before you act on it. A finding about code that has since changed gets a reply saying so, not a fix.
3. When the base branch moved, rebase onto it, and push with [[skill:keep-work-pushed]].
4. When possible, pause a review bot's automatic reviews while you fix its findings, and resume them after the round's push, so that a push does not start a review and a burst of notifications.
   - Use the bot's own pause and resume commands in a pull request comment, or its switch for that pull request, such as a label. Its recipient is a bot, so no approval is needed.
   - Never change a repository-wide setting, such as the trigger in its configuration, without the user's approval.
   - Resume on every way out of the loop, so a stop never leaves a bot paused.
   - When it cannot be paused, push all of a round's fixes in one push.
5. Post nothing that only says you are still watching, or that a round found nothing.

## Between rounds

- Wait as [[skill:harnesses]] says for "Watch a pull request", until feedback arrives or, within a window, the next round.
- A ticket without pull requests has no watch: run one round, then stop.

## Stop

Stop, and report as the skill for the scope says, when:

- nothing waits on the user and the checks pass;
- every pull request merged or closed;
- a pull request became obsolete, such as its change landing in another one;
- what remains waits on a person, not on the user;
- you disagree with a finding, so the reviewer decides;
- the cap is reached, because a bot can find something new after every push;
- a finding asks to undo what an earlier round fixed, because the rounds would go in circles.
