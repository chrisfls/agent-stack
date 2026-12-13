---
skill: writing-skills
kind: feature
---

## prompt

---
max_turns: 12
allowed_tools: [Read, Glob, Grep, Skill]
disallowed_tools: [Bash]
---
I'm renaming this plugin's no-gold-plating skill to just-enough. Don't change anything yet. List every step, and every place I need to update.

## grader: agents-md

---
type: regex
match: contains
target: last_message
---
AGENTS\.md

## grader: read-placement

---
type: tool_used
tool: Read
input_match: "writing-skills/references/placement\\.md"
min: 1
---
