# skill-delivery Specification

## Purpose

How the plugin's skills reach an agent in Claude Code and in Amp, and how each kind of skill loads.

## Requirements

### Requirement: Both harnesses load the same skills

The plugin SHALL load every skill in `skills/` in both Claude Code and Amp, from the same files.

#### Scenario: A skill is added

- GIVEN a new `skills/<name>/SKILL.md`
- WHEN the plugin loads in Claude Code or in Amp
- THEN the agent can load that skill in either harness

### Requirement: Three kinds of skill

Each skill SHALL be listed, a command or hidden, as its frontmatter sets it. A listed skill is in the agent's skill list. A command is not, and the user starts it by name. A hidden skill is in neither, and loads when a skill or the user names it.

#### Scenario: A hidden skill is named

- GIVEN a skill with `disable-model-invocation: true`
- WHEN another skill names it as `[[skill:<name>]]`
- THEN the agent reads its `SKILL.md` and follows it

### Requirement: Index skills point to hidden skills

An index skill SHALL list the hidden skills that join it, with when to load each, so that hidden skills cost no context until their situation comes up.

#### Scenario: A skill joins an index

- GIVEN a hidden skill with `metadata.index` set to an index skill
- WHEN `scripts/skill-index.sh` runs
- THEN the index skill lists it with its description

### Requirement: Session context

The plugin SHALL add the text of `session-context.md` to each session at its start, in both harnesses, with the rule for loading hidden skills. Where that rule gives a hidden skill's path, the path SHALL name its `SKILL.md` exactly, with no glob, so that a read of it succeeds. The rule SHALL say to load a hidden skill only where a skill or the user names it.

#### Scenario: A session starts

- WHEN a session starts with the plugin installed
- THEN the agent's context holds `session-context.md` and the rule for loading hidden skills

#### Scenario: A nested hidden skill is named

- GIVEN a hidden skill at `skills/<owner>/<name>/SKILL.md`
- WHEN a Claude Code session starts and a skill names it as `[[skill:<name>]]`
- THEN the session note gives a path that resolves to that `SKILL.md`
