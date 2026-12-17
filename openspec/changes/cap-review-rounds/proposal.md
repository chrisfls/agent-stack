# Cap the rounds of a review loop

## Why

`babysit` addresses review feedback in rounds until nothing waits on the user. A review bot that reads the whole pull request again after each push can find something new every time, so the loop has no end of its own. Each round's fix can also undo an earlier one, when two findings pull opposite ways, and then the rounds go in circles.

Anthropic's post on how the Claude Code team reviews agent-written code reports what fixed this for them: a cap on rounds, re-reviewing only the diff, and never repeating a finding. Pull requests that needed five or more rounds fell from 9% to 1.5%, and the mean fell from 2.08 rounds to 1.32 ([video reading the post](https://www.youtube.com/watch?v=TFCDWrEBaFM)). In the same video, a review loop with no cap ran for four days and grew one pull request to about 80,000 lines before its author stopped it.

Other reports agree. An uncapped run grew a 581-line change to 61,000 lines and cost over $1,200 ([video](https://www.youtube.com/watch?v=z2m8RI1upl4)). Another thread started more than 600 subagents over 20 rounds and grew a 1,000-line pull request to 20,000 lines ([video](https://www.youtube.com/watch?v=TWoS5Nmyoc8)).

The maintainer asked for loops that stop on their own: a cap on rounds, a stop when the loop goes in circles, no repeated findings, no unlikely edge cases, a score bar, re-review of the new diff only, and no scope creep. `babysit` already covers two of these. It acts only on feedback newer than its last push or reply, so it answers no finding twice, and it judges each finding as `no-false-alarms` says, which drops hypothetical edge cases. A score bar and diff-only re-review are settings of the reviewer, which the agent that answers reviews does not control. That leaves the cap and the circles.

## What changes

- `babysit` stops after five rounds that pushed fixes for bots' findings, unless the user's request sets another cap. Five is where the post's long tail starts, and enough for a work day.
- The user can change the cap when asking: another number of rounds, a deadline or time window, both (such as five reviews over five hours), or no cap. With both, the agent paces the rounds across the window itself and batches findings that arrive close together into one round. It starts no more rounds than asked, and the run still ends at the deadline.
- `babysit` stops when a finding asks to undo what an earlier round fixed.
- While fixing a bot's findings, `babysit` pauses the bot's automatic reviews when possible, and resumes them after the round's push, so that each push does not start a review and a burst of notifications. When the bot cannot be paused, it pushes all of a round's fixes at once.
- The pause uses the bot's own commands or its per-pull-request switch, which fits `ask-before-notifying` (a bot is the recipient) and `check-dont-ask`. A repository-wide setting changes what other people use, so it needs the user's approval.
- Every stop reports as the skill for the scope says, so the user decides what comes next.
- No scope-creep rule: a finding outside the change is still judged on its merits, and the cap bounds what such findings can add.

## Impact

- New capability `review-loops`.
- Only `skills/babysit/SKILL.md` changes. It loads only when the user runs the command.
