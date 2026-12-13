# writing-skills

## behavior: quote-colon-description

---
max_turns: 8
allowed_tools: [Read, Glob, Grep, Skill]
disallowed_tools: [Bash]
---
I want a new hidden skill in this plugin for reviewing database migrations. Its trigger should be: Use when a migration mixes two kinds of change: schema and data. Don't create any files yet. Reply with the complete frontmatter of its SKILL.md.

### grader: quoted

---
type: regex
match: contains
target: last_message
---
description:\s*["']Use when a migration

## behavior: rename-every-mention

---
max_turns: 12
allowed_tools: [Read, Glob, Grep, Skill]
disallowed_tools: [Bash]
---
I'm renaming this plugin's no-gold-plating skill to just-enough. Don't change anything yet. List every step, and every place I need to update.

### grader: agents-md

---
type: regex
match: contains
target: last_message
---
AGENTS\.md

### grader: read-placement

---
type: tool_used
tool: Read
input_match: "writing-skills/references/placement\\.md"
min: 1
---
