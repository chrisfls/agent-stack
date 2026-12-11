---
name: correct
description: Use when the user corrects an agent for a mistake that the agent stack should have prevented, or asks to find the mistakes agents keep repeating.
disable-model-invocation: true
metadata:
  owner: engineering-rules-of-thumb
  index: engineering-rules-of-thumb
  index-trigger: when the user corrects a mistake the stack should have prevented
---

<!-- Adapted from pstack's correct skill, by poteto, MIT licensed: see LICENSE and research/correct.md. -->

# Correct

Get the agent stack changed so that the next agent cannot repeat a mistake, instead of only fixing it this once. Assume that agent reads only the skills it loads, copies the nearest example, and takes the shortest path.

1. Fix the mistake at hand first, when there is one.
2. Find the mistake classes. Read the user's corrections in earlier sessions, as `agent-stack:harnesses` says, and the commit messages of the stack's plugins, which name the failures they fix. Group the mistakes into classes.
   - A correction the user just made is a class. In a sweep, a class counts once it has happened twice.
3. Pick the fix for each class at the highest level that works, the most frequent class first.
   1. Remove the cause: a skill that steers agents wrong, a copy that drifted from its source, a stale example, two skills that share a concern.
   2. Enforce it with a script, hook or permission that blocks the mistake, with an error that names the fix.
   3. Write a rule last, only for a judgment call, in the skill that owns the concern.
   - When a rule already covered the mistake and nothing enforced it, the prose failed, so pick a higher level.
   - When the mistake is in one project's code, propose a lint or test in that project instead, because that change goes through the project's own review.
4. Pick the plugin each fix belongs to: the one whose skill it changes, or, for a new rule, the most widely shared plugin whose readers may see it.
5. Open one issue per class in that plugin's repository, the `repository` field of its `.claude-plugin/plugin.json`, as `agent-stack:ask-before-notifying` says. Give the mistake, its evidence, the level you picked and why no higher level works, and the change.
   - Name the past mistake that a new check must fail on.
   - Name each rule the change makes obsolete, so that it can be deleted.
6. Reply with each class, its level and its issue's URL.
