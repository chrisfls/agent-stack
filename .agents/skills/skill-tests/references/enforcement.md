# Enforcement

`scripts/check-skill-tests.sh RANGE [--root DIR] [--pr-comments FILE]` checks that each skill changed in the range, a `skills/` folder with a `SKILL.md`, references included, has its test recorded. It starts no model and reads no secret.

- `check-sync.sh` runs it on each repository's unpushed commits, without comments.
- `.github/workflows/skill-tests.yml` runs it on each pull request, and on each new or edited skill-test comment, with the comments from `gh api`. A comment run takes its scripts from the base branch and reads the head only as Git objects.
- GitHub shows a comment run under Actions, not among the pull request's checks. When the pull request's own check ran before the comment, rerun it.

A changed skill passes when one of these holds:

- Every commit that changed it has the trailer `Skill-test: exempt (rename)` or `Skill-test: exempt (docs)`, or `Skill-test: exempt (no trigger)`, which counts only for a skill that meets the rule under Exemptions in `SKILL.md`, as of the end of the range.
- The range adds or changes a change case of the skill, or gives an existing one a new `history.jsonl` line, as an improvement rerun does. The committed `history.jsonl` of the case has a run in the range that meets its mode's rule. A case with only older lines does not count.
- A compression or description change: the committed `history.jsonl` of the trigger and the skip case each hold a passing run from `skill-test.sh triggers`.

With `--pr-comments`, the latest comment that starts with `<!-- skill-test -->` must also hold a row for each case the skill passes by, with a status other than ❌, and a result that a counting run of its `history.jsonl` records.

A recorded commit counts when it is in the range and neither the skill nor the case changed after it, so commit the case and the skill change before the run, and `history.jsonl` after it. A `+dirty` commit never counts. The check also refuses a case prompt that names the skill or is still a stub, a model-judged grader, and a change case folder without its timestamp, by the rules `skill-test.sh` uses.

The check verifies structure and consistency only. It cannot prove that a run happened, because a history line and a comment are text. Review still decides whether a case tests the change, and whether a change is a compression or a description change.
