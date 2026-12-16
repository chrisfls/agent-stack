# Flatten skills to cut the session's context cost

## Why

The plugin costs about 1,260 input tokens in every Claude Code session, and the maintainer wants it closer to 500 to 750. Most of it is three pieces of always-loaded text:

- The session note lists the folder of each hidden skill, because skills nest in their owner's folder and the note may not give a glob. A small model drops the `**/` of `skills/**/<name>/` and reads a path that does not exist.
- The listed description of `engineering` repeats each member's full trigger.
- The first paragraph of `session-context.md` says more than the first turn needs.

## What changes

- Every skill moves to `skills/<name>/`. The hierarchy stays only in `README.md`, whose catalog already groups skills by parent. `owner:` and `vendor/owners.tsv` keep naming a parent, for that grouping and for the check that a parent names what it groups.
- The session note gives one exact path, `<plugin root>/skills/<name>/SKILL.md`, instead of a list of folders.
- `.claude-plugin/plugin.json` and `.antigravity-plugin/plugin.json` drop their `"skills"` lists, since both harnesses register `skills/<name>/` by themselves. `check-placement.sh` now fails when a manifest has one, and when a skill lives anywhere but `skills/<name>/`.
- An engineering skill with a long description gets a short `index-trigger`, and `vendor/index.tsv` gets an optional fourth column for one. `skill-index.sh` builds the `engineering` description from these short triggers. Each short trigger keeps every situation of its skill and the words that set the skill apart from the others, such as "a ticket or a change" for `ship-task`, whose `ship-slice` also ships. The generated description stays in step with the members, as before.
- The first paragraph of `session-context.md` gets shorter.

## Impact

- `skill-delivery`: see the delta. The `context-cost` requirements stay as they are; only the measured figure changes.
- Antigravity offers every registered skill as `/<name>`, so its menu would show the hidden skills that were nested. Antigravity ignores `user-invocable` but reads `disable-slash-command`, so every skill with `user-invocable: false` also sets `disable-slash-command: true`, and `check-placement.sh` fails when one field lacks the other.
- An add-on that nests skills keeps working until it updates the vendored scripts, which then fail its `check-placement.sh` until it flattens too.
- Relative paths inside moved skills, such as `../../scripts/check-sync.sh`, change with the move.
