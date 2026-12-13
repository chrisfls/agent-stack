---
skill: writing-skills
kind: feature
---

## prompt

---
max_turns: 8
allowed_tools: [Read, Glob, Grep, Skill]
disallowed_tools: [Bash]
---
I want a new hidden skill in this plugin for reviewing database migrations. Its trigger should be: Use when a migration mixes two kinds of change: schema and data. Don't create any files yet. Reply with the complete frontmatter of its SKILL.md.

## grader: quoted

---
type: regex
match: contains
target: last_message
---
description:\s*["']Use when a migration
