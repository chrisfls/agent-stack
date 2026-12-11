---
name: override-skills
description: Use when writing, renaming or checking a skill that changes what a skill of another plugin says, or when splitting a skill so that a plugin that depends on this one can change part of it.
---

# Override skills

An override is a skill that changes what a skill of a plugin it depends on says.

- Override a whole skill, never part of one. When only part of it needs to change, split that part into a skill of its own, in the plugin that owns it, and override the new skill.
- Name an override after the skill it overrides, with the prefix that the overriding plugin's repository skill sets.
  - `my-safe-deletion` overrides `safe-deletion`.
- Open the override with "Follow `<plugin>:<skill>`, with these differences.", then list only the differences.
- After adding, renaming or splitting a skill, check every layer you maintain for a skill that changes another plugin's skill without following these rules.
  - `grep -rnE "replaces|in place of|instead of|with (these|one) difference" skills`
