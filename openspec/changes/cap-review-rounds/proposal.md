# Cap the rounds of a review loop

## Why

`babysit` addresses review feedback in rounds until nothing waits on the user. A review bot that reads the whole pull request again after each push can find something new every time, so the loop has no end of its own. Each round's fix can also undo an earlier one, when two findings pull opposite ways, and then the rounds go in circles.

Anthropic's post on how the Claude Code team reviews agent-written code reports what fixed this for them: a cap on rounds, re-reviewing only the diff, and never repeating a finding. Pull requests that needed five or more rounds fell from 9% to 1.5%, and the mean fell from 2.08 rounds to 1.32 ([video reading the post](https://www.youtube.com/watch?v=TFCDWrEBaFM)). In the same video, a review loop with no cap ran for four days and grew one pull request to about 80,000 lines before its author stopped it.

Other reports agree. An uncapped run grew a 581-line change to 61,000 lines and cost over $1,200 ([video](https://www.youtube.com/watch?v=z2m8RI1upl4)). Another thread started more than 600 subagents over 20 rounds and grew a 1,000-line pull request to 20,000 lines ([video](https://www.youtube.com/watch?v=TWoS5Nmyoc8)).

The maintainer asked for loops that stop on their own: a cap on rounds, a stop when the loop goes in circles, no repeated findings, no unlikely edge cases, a score bar, re-review of the new diff only, and no scope creep. `babysit` already covers two of these. It acts only on feedback newer than its last push or reply, so it answers no finding twice, and it judges each finding as `no-false-alarms` says, which drops hypothetical edge cases. A score bar and diff-only re-review are settings of the reviewer, which the agent that answers reviews does not control. That leaves the cap and the circles.

## What changes

- `babysit` stops after five rounds that pushed fixes for bots' findings. Five is where the post's long tail starts.
- `babysit` stops when a finding asks to undo what an earlier round fixed.
- Both stops report as the skill for the scope says, so the user decides what comes next.
- No scope-creep rule: a finding outside the change is still judged on its merits, and the cap bounds what such findings can add.

## Impact

- New capability `review-loops`.
- Only `skills/babysit/SKILL.md` changes, by two lines of its Stop list. It loads only when the user runs the command.
