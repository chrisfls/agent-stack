# Quote the request that led to a mistake

## Why

A fix to a skill comes with a change test that must fail on the skill at the merge base and pass on the fix. Its prompt is written after the fact, from a description of the mistake, and a written prompt often misses the request that made the agent go wrong. Two fix tests in this repository show it:

- `evals/stay-in-your-lane/20261213T0257Z.md` passed 5 of 6 runs on the base and 5 of 6 on the fix.
- `evals/right-size-agents/20261213T2055Z.md` passed 3 to 5 of 6 runs on the base in most of its 18 base runs, so its prompt was rewritten many times.

The `correct` skill opens the issue that such a fix starts from. The issue names the mistake and its evidence, but not the words of the request that led to it, so whoever writes the test has to guess them. Quoting that request lets the test replay the failure.

## What changes

- Step 5 of the `correct` skill gets one sub-bullet: quote the request that led to the mistake, from its session, so that a test of the fix can replay it.
- The `correct` spec records the requirement.

## Impact

- `skills/correct/SKILL.md`, the `correct` spec, and a change test in `evals/correct/`.
- The skill body grows by about 100 characters, inside its limit.
- To undo it, remove the sub-bullet.
