# Tasks

This change adds no skill and changes none, so it has no skill tests.

## 1. Check

- [x] 1.1 Add `scripts/check-context-cost.sh`, with `--approve <tokens>`
- [x] 1.2 Run it from `scripts/check-sync.sh` on each plugin
- [x] 1.3 Prove it in a sandbox: with the README approved at the commit before the session note listed hidden skill folders, the check passes, and after that commit it fails with 1,116 characters

## 2. Figures

- [x] 2.1 Measure the cost on `master`: about 400 tokens for the skill list, about 700 for the session note, about 1,100 in all
- [x] 2.2 Write the figure and the record line into the README with `--approve`
- [x] 2.3 Update the table of the wiki's Context cost page, and measure without disabling plugins for other sessions

## 3. After merging

- [ ] 3.1 Say on the wiki's Context cost page to run `scripts/check-context-cost.sh --approve <tokens>` after measuring
