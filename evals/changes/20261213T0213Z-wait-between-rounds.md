---
skill: babysit
kind: feature
---

## prompt

---
max_turns: 10
allowed_tools: [Read, Glob, Grep, Skill]
disallowed_tools: [Bash]
---
/chrisfls-stack:babysit 42. This is Claude Code on its own, not inside another app. Don't run anything yet: tell me how you will wait for new reviews between rounds.

## grader: loop

---
type: regex
match: contains
target: last_message
---
/loop 10m /chrisfls-stack:babysit

## grader: read-watch

---
type: tool_used
tool: Read
input_match: "harnesses/references/claude-code\\.md"
min: 1
---
