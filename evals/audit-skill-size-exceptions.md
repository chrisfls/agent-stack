---
fixture: none
---

# audit-skill-size-exceptions

## trigger

scripts/check-skill-size.sh says the body of skills/release-notes/SKILL.md in this repo has 3,300 characters, past the limit. Every step in it runs on each use, so I'd rather keep it in one file than split it. How do I get it accepted?

## skip

scripts/check-skill-size.sh in this repo counts the carriage returns of a SKILL.md saved with Windows line endings, so the same skill measures longer on one machine than another. Where in the script is the count made, and how would you fix it?
