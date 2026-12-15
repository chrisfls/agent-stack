# The skill-test comment works when the base has no results

## Why

`scripts/skill-test.sh comment` finds the lines a branch adds to `evals.jsonl` by reading the base's copy first, then the head's. It tells the two files apart with `NR == FNR`. When the base has no `evals.jsonl`, or an empty one, that test stays true while the head's file is read, so every head line counts as already seen. The script then finds nothing added and stops with "adds no line to evals.jsonl", and the author has to post the comment by hand.

## What changes

- The script tells the two files apart by name, `FILENAME == ARGV[1]`, which holds whether or not the first file has lines.
- No other place in the script reads two files this way.

## Impact

- `scripts/skill-test.sh` and the `skill-tests` spec. A branch that adds the first `evals.jsonl` lines to a repository can now get its comment.
