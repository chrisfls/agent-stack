# Keep only the modes worth toggling alone

## Why

Eight skills are modes. Five of them only wrap one hidden skill each: `tldr-mode`, `straight-answers-mode`, `always-push-mode`, `check-dont-ask-mode` and `draft-first-mode`. They were made to keep their skill out of the skill list, which every hidden skill already does, not because anyone asked to turn one behavior on or off alone.

The maintainer runs with chrisfls mode always on, and in a month of sessions turned none of the five on or off alone. Each extra mode is one more skill to maintain, one more README row, and one more name to keep in step with the skill it wraps.

A mode earns its place when someone turns it on and off. `hurry-mode` and `autonomous-mode` change how one task runs, and `chrisfls-mode` is the bundle.

## What changes

- Remove the five wrapper modes. `tldr-digest`, `straight-answers` and `keep-work-pushed` stay hidden, and `chrisfls-mode` turns them on, as it already does. It no longer says that the user can turn each on or off alone.
- `check-dont-ask` and `ask-before-notifying` become listed skills, so that they apply in every session, with or without chrisfls mode. They change what the agent does, not how it writes, so nobody needs to turn them off. `chrisfls-mode` still reads both as it turns on, because a listed skill loads only once the agent sees that it applies, which can be too late, such as at a question that ends a turn.
- Skills that name the two use their listed form, `chrisfls-stack:<name>`.
- `tldr-digest`, `straight-answers` and `keep-work-pushed` name `chrisfls-mode` as their owner, and every skill drops the mode names from its text.
- The `approvals` spec says that both skills are listed, and its TL;DR scenarios say chrisfls mode.
- The README modes table lists three modes.
- The `stack-principles` repository skill says when a behavior becomes a listed skill and when a mode, so that no new mode wraps one skill. `writing-skills` points at it from its visibility rules, and the `skill-delivery` spec states the rule.

## Impact

- A user who wanted one of the five behaviors alone now takes the whole chrisfls bundle, or nothing. Whether anyone besides the maintainer used the modes is unknown.
- The skill list grows by the two skills, about 150 tokens in every session, chrisfls mode or not, so the plugin now adds about 900.
- A listed skill loads only once the agent sees that it applies. An agent that explores the repository first can reach a question before `check-dont-ask` loads, so a session without chrisfls mode may still ask one.
- Deleted: five skill folders, each with its `agents/openai.yaml`. Edited: `chrisfls-mode`, the five wrapped skills, the skills that name `ask-before-notifying`, the README, `docs/Context-cost.md`, the `stack-principles` and `writing-skills` repository skills, and the `approvals` and `skill-delivery` specs.
- `openspec/changes/replay-missing-event/`, which is not archived yet, has scenarios that say "check-don't-ask mode is on". They sit in a requirement this change leaves alone, so the two do not conflict, but those scenarios name a mode that no longer exists. That change should say chrisfls mode once this one merges.
- To undo it, restore the five folders and the previous text of the edited files.
