# Keep only the modes worth toggling alone

## Why

Eight skills are modes. Five of them only wrap one hidden skill each: `tldr-mode`, `straight-answers-mode`, `always-push-mode`, `check-dont-ask-mode` and `draft-first-mode`. They were made to keep their skill out of the skill list, which every hidden skill already does, not because anyone asked to turn one behavior on or off alone.

The maintainer runs with chrisfls mode always on, and in a month of sessions turned none of the five on or off alone. Each extra mode is one more skill to maintain, one more README row, and one more name to keep in step with the skill it wraps.

A mode earns its place when someone turns it on and off. `hurry-mode` and `autonomous-mode` change how one task runs, and `chrisfls-mode` is the bundle.

## What changes

- Remove the five wrapper modes. Their skills stay hidden, as `tldr-digest`, `straight-answers`, `keep-work-pushed`, `check-dont-ask` and `ask-before-notifying`.
- `chrisfls-mode` reads each of the five itself, as it already does, and no longer says that the user can turn each on or off alone.
- Each of the five names `chrisfls-mode` as its owner, and drops its mode name from its text.
- The `approvals` spec describes `check-dont-ask` as part of chrisfls mode, and its TL;DR scenarios say chrisfls mode.
- The README modes table lists three modes.

## Impact

- A user who wanted one of the five behaviors alone now takes the whole chrisfls bundle, or nothing. Whether anyone besides the maintainer used the modes is unknown.
- `ask-before-notifying` stays hidden, so a session without chrisfls mode and without a workflow that names it does not load it. The pull request lists the alternative, a listed skill, under pending decisions.
- Deleted: five skill folders, each with its `agents/openai.yaml`. Edited: `chrisfls-mode`, the five wrapped skills, the README and the `approvals` spec.
- `openspec/changes/replay-missing-event/`, which is not archived yet, has scenarios that say "check-don't-ask mode is on". They sit in a requirement this change leaves alone, so the two do not conflict, but those scenarios name a mode that no longer exists. That change should say chrisfls mode once this one merges.
- To undo it, restore the five folders and the previous text of the edited files.
