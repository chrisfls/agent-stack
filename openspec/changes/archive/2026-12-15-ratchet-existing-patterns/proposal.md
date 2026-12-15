# Ratchet a mistake that the code already contains

## Why

The `correct` skill tells an agent to answer a repeated mistake in one project's code with a lint or a test. That covers a pattern that does not exist yet. It says nothing about a pattern the code already has in many places, and that is where agents fail most often. A new lint rule fails on every old hit, so someone has to fix them all or switch the rule off. A prose rule that says "do not write this" gets worked around, and a skill that explains the migration alone leaves agents stopping part-way.

Three public talks describe a combination that works: https://www.youtube.com/watch?v=BLXKd0IUqM8, https://www.youtube.com/watch?v=jVBlkOF8sHk and https://www.youtube.com/watch?v=O_zcc6Xl12g. A lint rule blocks new hits. A checked-in list of the existing hits lets the rule pass today and can only shrink. A short-lived migration skill gives agents the before, the after and the way across, so they finish the move. Agents write such lint rules cheaply, and many of them run in CI in about a second.

## What changes

- Step 3 of the `correct` skill gets one sub-bullet under "propose a lint or test in that project". When the pattern already exists in the code, the proposal bans it with a lint rule that runs in CI, such as an ast-grep rule, and keeps a checked-in ignore list of the existing hits that may only shrink. It pairs the ban with a throwaway migration skill that states the before, the after and how to move from one to the other, and deletes that skill once the list is empty.
- The `correct` spec records the requirement.

## Impact

- `skills/correct/SKILL.md`, a new `correct` spec, and a change test in `evals/correct/`.
- The skill body grows by about 450 characters, inside its limit.
- To undo it, remove the sub-bullet.
