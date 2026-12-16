# Show only the new runs in each skill-test comment

## Why

The author posts a new skill-test comment after each rerun, and never edits an earlier one. Each new comment still listed every case the branch ran, so the maintainer had to compare it with the last one to see what had run since.

## What changes

- `scripts/skill-test.sh comment` writes the head it showed in a `<!-- head: SHA -->` line under the `<!-- skill-test -->` marker.
- Next time, it reads that line from the author's own last skill-test comment and gives a row only to each case with a line that head lacks. Each row still counts the case's latest run, and a fix's latest base run, of all the lines the branch adds.
- With no such comment, or a head the branch no longer has, such as after a force-push, it shows every case, as before. With nothing new, it stops and posts nothing.

## Impact

- Capability `skill-tests`: the requirement "Skill-test runs in pull request comments" changes.
- `scripts/skill-test.sh`, and the repository skills `skill-tests` and `propose-changes`.
