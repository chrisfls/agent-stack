# Tasks

The tests of this change: `evals/skill-tests/20261213T0929Z.md` and `evals/propose-changes/20261213T0929Z.md`.

## 1. Script

- [x] 1.1 Add `skill-test.sh comment PR`, which builds the comment from the pull request's base and head and posts it, or edits the signed-in user's earlier `<!-- skill-test -->` comment
- [x] 1.2 Add `--print`, which prints the comment and posts nothing
- [x] 1.3 Print it against the branches of open pull requests

## 2. Skills and spec

- [x] 2.1 Say in `skill-tests` and `propose-changes` when to run `comment`, and what the comment shows
- [x] 2.2 Rename and rewrite the requirement in the `skill-tests` spec
- [x] 2.3 Leave `.github/pull_request_template.md` as it is: it mentions no results

## 3. Tests

- [x] 3.1 Run this change's tests and commit `evals.jsonl`
- [x] 3.2 Post this pull request's comment with `skill-test.sh comment`
