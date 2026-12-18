# Replay past failures on each new model

## Why

When a new model or effort comes out, the stack runs every persistent case of every skill on it. Those cases are trigger and skip requests, plus the behavior cases someone chose to keep. The tests that reproduced real failures, the change tests of fixes, are not among them. The `skill-tests` skill says to copy a change test into `## behavior:` once the change lands, but by then the agent that wrote it has finished: none of the 13 fix tests on the default branch was ever copied. So a new model is checked against requests that agents already handled well, and not against the ones that went wrong.

Practitioners keep a list of prompts that failed before and rerun it on every new model, so that an old failure is caught if it comes back, and a model that no longer makes it is seen to pass. One reran the same failed debugging request on each model for three weeks, and it told the models apart: only one named the real cause.

## What changes

- The `skill-tests` repository skill says to copy a fix's change test into the skill's `## behavior:` cases in the pull request or commit that lands the fix, once the test passes, so that each new model replays the failure. A feature's test is still copied after it lands, only when what it checks should stay true for good.
- The `skill-tests` spec says so in "Change tests are records".

## Impact

- `.agents/skills/skill-tests/SKILL.md`, the `skill-tests` spec, and a change test in `evals/skill-tests/`.
- Each fix adds one persistent case, so a full run costs 3 more runs per fix.
- A follow-up pull request copies the 13 fix tests already on the default branch, so that the list of past failures starts full.
- Left out: deleting instruction files on a new model and adding back only the rules it still breaks. A persistent case shows that a skill still works, not which of its rules the model no longer needs, and the sources give no numbers for it. Also left out: a line in every session asking agents to report surprises, which would load in every session for a practice whose reports rarely became edits.
- To undo it, restore the old line.
