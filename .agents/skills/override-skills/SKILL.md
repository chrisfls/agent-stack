---
name: override-skills
description: Use when writing, renaming or checking a skill that changes what a skill of another plugin says, or when splitting a skill so that a plugin that depends on this one can change part of it.
---

# Override skills

An override is a skill that changes what a skill of a plugin it depends on says.

- Override a whole skill, never part of one. When only part of it needs to change, split that part into a skill of its own, in the plugin that owns it, and override the new skill.
  - The split-off skill lives in the folder of the skill it came from, such as `skills/<owner>/<part>/SKILL.md`, and declares that skill as its `owner:`, because that skill runs it, as `writing-skills` says.
- Declare the skill you override with `overrides: <plugin>:<skill>` under `metadata:` in the frontmatter.
- Open the override with "Follow [[skill:<skill>]], with these differences.", or "Follow `<plugin>:<skill>`, ..." for a listed skill, then list only the differences.
- Place the override in its own plugin, by that plugin's owners. The skill it overrides is never its owner, because an owner must be in the same plugin.
- Name an override for what it changes, as `chrisfls-stack:naming-things` says, such as `team-voice` for a team's own rules on top of `know-your-audience`.
  - When no short name says what changes, use the overridden skill's name with the prefix that the overriding plugin's repository skill sets.
- `scripts/check-overrides.sh`, which `check-sync.sh` runs on every layer, fails when a skill opens with "Follow" about another plugin's skill without declaring it, or declares a skill that does not exist. Run it after adding, renaming or splitting a skill, and fix what it reports in every layer you maintain.
