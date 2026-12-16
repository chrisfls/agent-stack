# Tasks

## 1. Layout

- [x] 1.1 Move every nested skill to `skills/<name>/`, and fix the relative paths and links that point into the old folders
- [x] 1.2 Drop `"skills"` from `.claude-plugin/plugin.json` and `.antigravity-plugin/plugin.json`
- [x] 1.3 Make `scripts/check-placement.sh` fail for a skill outside `skills/<name>/` or a manifest with `"skills"`, and keep the parent check
- [x] 1.4 Give the session note one exact path instead of the folder list

## 2. Shorter always-loaded text

- [x] 2.1 Add a short `index-trigger` to each engineering skill, and a fourth column to `vendor/index.tsv` for `why`
- [x] 2.2 Regenerate `skills/engineering/SKILL.md`
- [x] 2.3 Shorten the first paragraph of `session-context.md`

## 3. Docs and repository skills

- [x] 3.1 Update `How-skills-load`, `Building-on-it`, `placement.md`, `index-skills.md`, `skill-delivery.md` and `override-skills`
- [x] 3.2 Measure the context cost, approve it, and update `docs/Context-cost.md`

## 4. Tests

- [x] 4.1 Change tests: `evals/engineering/20261216T0850Z.md` to `20261216T0853Z.md`, for the shorter description and the reads through the flat path
- [x] 4.2 Every trigger and skip of the plugin, for the description changes
- [x] 4.3 Commit `evals.jsonl`, and post the results with `scripts/skill-test.sh comment`

## 5. After merge

- [ ] 5.1 Archive this change on `master`
