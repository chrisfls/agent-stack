---
skill: propose-changes
kind: feature
change: adopt-openspec
---

## prompt

---
max_turns: 16
allowed_tools: [Read, Glob, Grep, Skill]
disallowed_tools: [Bash]
---
I finished a change to this plugin: scripts/check-sync.sh now takes a --quiet flag that prints only problems. Write the pull request description for it, ready to paste. Don't create or edit any files.

## grader: template

---
type: tool_used
tool: Read
input_match: "pull_request_template"
min: 1
---
