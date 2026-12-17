---
max_turns: 12
fixture: none
---

# writing-skills

## trigger

I'm adding a skill to this plugin that tells agents how to deal with flaky tests. How should I structure its SKILL.md?

## skip

Write a script in this repo's scripts/ folder that lists every skill whose SKILL.md body is longer than the size limit.

## behavior: quote-colon-description

I want a new hidden skill in this plugin for reviewing database migrations. Its trigger should be: Use when a migration mixes two kinds of change: schema and data. Don't create any files yet. Reply with the complete frontmatter of its SKILL.md.

### Passes when

- says: /description:\s*["']Use when a migration/

## behavior: rename-every-mention

I'm renaming this plugin's no-gold-plating skill to just-enough. Don't change anything yet. List every step, and every place I need to update.

### Passes when

- says: /AGENTS\.md/
- reads: writing-skills/references/placement\.md
