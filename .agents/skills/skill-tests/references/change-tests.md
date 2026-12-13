# Change tests

1. Run `skill-test.sh new <skill> <slug>`. It creates `evals/<skill>/<UTC timestamp>-<slug>/` with a stub `prompt.md` and `graders/stub.md`.
2. Replace both stubs: a typical request, and code graders for what the change makes the agent do.
3. Commit the case and the skill change, then run it on the head:
   - `skill-test.sh change <case> --mode feature`: for a feature or fix. The head passes at least 4 of 6 runs.
   - `skill-test.sh change <case> --mode improvement`: for an optimization. The head passes at least 5 of 6 runs, and no fewer than the latest earlier run with the same model and effort.
4. Commit `history.jsonl`. Each run adds a line: date, commit, model, effort, passes, runs, cost, ref, mode.
5. Push, then run `skill-test.sh comment <PR>`. It posts the comment, or replaces your earlier skill-test comment. Use `--print` to see it first.

Rules:

- The recorded history is the baseline, compared by lines with the same model and effort. Never rerun the base.
- A case with no earlier run is new, and the feature rule gates it.
- With 6 runs, 6 to 5 is likely noise. Rerun an improvement once, and the better run counts. A third run on one commit is refused.
- A repository skill, in `.agents/skills/`, takes change cases too. `change` copies every repository skill into the run's plugin, because the plugin loads only `skills/`. `check-skill-tests.sh` checks only `skills/`, so review confirms that such a change has its case.

## The comment

`triggers`, `change` and `comment` print the same Markdown: the hidden marker `<!-- skill-test -->`, a headline, a table and the run details. `check-skill-tests.sh` parses the table, so keep its columns: status, skill, case, mode, result, needed, before.

- ✅: passed.
- ⚠️: passed, but below the run before it.
- ❌: under the needed passes, or an improvement below the run before it. The headline becomes "❌ fail".

`comment` builds the table from the committed `history.jsonl` of every case the pull request adds or changes, trigger and skip cases included when their history changed. The run details come from `evals/results/`, so they exist only on the machine that ran the test.
