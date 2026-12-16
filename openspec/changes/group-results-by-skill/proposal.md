# Group the lines of evals.jsonl by skill

## Why

Every run appends its lines at the end of `evals.jsonl`. `.gitattributes` gives the file `merge=union`, but GitHub ignores merge drivers, so two pull requests that both ran tests conflict there. Each needs a rebase whenever another one merges.

## What changes

- After each run, `scripts/skill-test.sh` sorts the lines of `evals.jsonl` by skill, then by date. It keeps each line's bytes and the order of ties.
- Two branches that test different skills then change different parts of the file. Git merges them without a conflict, on GitHub too.
- The existing lines get sorted once, in this change.
- `merge=union` stays, for local merges.

## Impact

- Readers are unchanged, since none depends on the order of lines.
- Two branches that test the same skill, or that both run every test, can still conflict. The rebase that fixes it is the same as today's.
- The one-time sort moves most lines of the file, so open pull requests that change it need one more rebase.
