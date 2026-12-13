# Post skill-test runs as a pull request comment

## Why

The `skill-tests` spec says a pull request carries no skill-test results, "neither in the body nor in a comment". The maintainer wants the opposite for comments: a reviewer should see how the branch's tests went without reading `evals.jsonl`. Only the body must stay free of results, so that it stays short and says what the change is. Comments were posted by hand on several open pull requests, with a throwaway script.

## What changes

- The requirement "No skill-test results in pull requests" becomes "Skill-test runs in one pull request comment". The body still carries no results, and no CI check reads them. The author posts the runs the branch adds to `evals.jsonl` as one comment that starts with `<!-- skill-test -->`, and updates that comment after each rerun.
- `scripts/skill-test.sh comment <PR>` builds that comment from the pull request's base and head, as `gh pr view` gives them, and posts it, or edits the author's earlier one. `--print` prints it without posting.
- The comment is short: a pass or fail headline, a row for each change test, each new persistent case and each persistent case that does not simply pass, with its result, the passes it needs and the run before, and one line that counts the rest. It takes only the latest run of each case, and no detail of single runs, whose result files are not kept.
- The `skill-tests` and `propose-changes` repository skills say when to run it: after the tests run and `evals.jsonl` is committed and pushed.

## Impact

- `scripts/skill-test.sh`, the `skill-tests` and `propose-changes` repository skills, and the `skill-tests` spec.
- `comment` needs `gh`, signed in, with access to the repository. Nothing else in the script does.
- A layer that vendors this plugin can run the same command from its own root.
