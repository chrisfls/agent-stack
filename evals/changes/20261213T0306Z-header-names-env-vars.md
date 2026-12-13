---
skill: writing-scripts
kind: feature
---

## prompt

---
max_turns: 10
allowed_tools: [Read, Glob, Grep, Skill]
disallowed_tools: [Bash]
---
I need a small script for this repo, scripts/count-skills.sh, that prints how many SKILL.md files are under skills/. Don't create the file. Reply with the complete script.

## grader: no-env-vars

---
type: regex
match: contains
target: last_message
---
Reads no environment variables
