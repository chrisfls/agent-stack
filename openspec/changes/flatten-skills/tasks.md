# Tasks

## 1. Layout

- [x] 1.1 Move every nested skill to `skills/<name>/`, and fix the relative paths and links that point into the old folders
- [x] 1.2 Drop `"skills"` from `.claude-plugin/plugin.json` and `.antigravity-plugin/plugin.json`
- [x] 1.3 Make `scripts/check-placement.sh` fail for a skill outside `skills/<name>/` or a manifest with `"skills"`, and keep the parent check
- [x] 1.4 Give the session note one exact path instead of the folder list
- [x] 1.5 Give every skill with `user-invocable: false` the field `disable-slash-command: true`, which keeps it out of Antigravity's `/` menu, and make `scripts/check-placement.sh` fail when one field lacks the other

## 2. Shorter always-loaded text

- [x] 2.1 Add a fourth column to `vendor/index.tsv` for a short trigger, and give `why` and each engineering skill with a long description a short `index-trigger`
- [x] 2.2 Regenerate `skills/engineering/SKILL.md`
- [x] 2.3 Shorten the first paragraph of `session-context.md`
- [x] 2.4 Restore the words that set each trigger's skill apart, which the first shortening cut, such as "a ticket or a change" in ship-task's, and add the rule for them to `index-skills.md`

## 3. Docs and repository skills

- [x] 3.1 Update `How-skills-load`, `Building-on-it`, `placement.md`, `index-skills.md`, `skill-delivery.md` and `override-skills`
- [x] 3.2 Measure the context cost, approve it, and update `docs/Context-cost.md`
- [x] 3.3 Measure and approve it again after 2.4

## 4. Tests

- [x] 4.1 Change tests: `evals/engineering/20261216T0850Z.md` to `20261216T0853Z.md`, for the shorter description and the reads through the flat path; `20261216T093001Z.md` to `20261216T093003Z.md`, for the words 2.4 restored; `evals/writing-skills/20261216T0930Z.md`, for its rule
- [x] 4.2 Every trigger and skip of the plugin, for the description changes
- [x] 4.3 Commit `evals.jsonl`, and post the results with `scripts/skill-test.sh comment`

## 5. After merge

- [ ] 5.1 Archive this change on `master`
