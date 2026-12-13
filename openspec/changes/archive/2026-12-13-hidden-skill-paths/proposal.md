# Give hidden skills a path that exists

## Why

In Claude Code, the session note tells the agent to read a hidden skill at `<plugin root>/skills/**/<name>/SKILL.md`. Small models drop the `**/` and read `skills/<name>/SKILL.md`. For a skill nested in another skill's folder, such as `skills/engineering/restack/`, that file does not exist, the read fails, and the skill never loads.

## What changes

- The Claude Code session note lists the folder of each hidden skill, taken from `scripts/skills.sh` when the session starts, and gives the path as `<plugin root>/skills/<folder>/SKILL.md`.
- The note says to read a hidden skill only where a skill or an instruction names it. Without that line, a name in the folder list loads its skill on its own, without the index that should point to it.
- The Amp note does not change, because Amp loads hidden skills by name.
- `harness-parity` describes the note.

## Impact

- Capability `skill-delivery`: the session context requirement now says the path it gives must exist. See the delta.
- The note grows by one line that lists the hidden skills' folders.
- An add-on that vendors this plugin reruns `scripts/install-adapter.sh` after taking this change, as for any change to `session-context.sh`.
- No plugin skill changes, and no new dependency.
