## MODIFIED Requirements

### Requirement: Session context

The plugin SHALL add the text of `session-context.md` to each session at its start, in both harnesses, with the rule for loading hidden skills. Where that rule gives a hidden skill's path, the path SHALL name its `SKILL.md` exactly, with no glob, so that a read of it succeeds. The rule SHALL say to load a hidden skill only where a skill or the user names it.

#### Scenario: A session starts

- WHEN a session starts with the plugin installed
- THEN the agent's context holds `session-context.md` and the rule for loading hidden skills

#### Scenario: A nested hidden skill is named

- GIVEN a hidden skill at `skills/<owner>/<name>/SKILL.md`
- WHEN a Claude Code session starts and a skill names it as `[[skill:<name>]]`
- THEN the session note gives a path that resolves to that `SKILL.md`
