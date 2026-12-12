# Context cost

Only 6 of agent-stack's 47 skills are in the agent's skill list. The other 41 stay out of context until a skill or the user loads them.

In Claude Code, the plugin adds about 500 input tokens to a session: about 400 for its skill list, and about 100 for a note from its SessionStart hook on how to load hidden skills. `claude plugin details` estimates more, because it also counts the hidden skills.

Amp gets no note, and its cost has not been measured.

## Measuring it

1. In an empty folder, with no other plugin enabled, run `claude -p "Reply with OK." --output-format json`.
2. Run `claude plugin disable agent-stack@agent-stack`, run the same command again, then run `claude plugin enable agent-stack@agent-stack`.
3. For each run, add up `input_tokens`, `cache_creation_input_tokens` and `cache_read_input_tokens` in `usage`. The difference is the plugin's cost.
4. To separate the note from the skill list, repeat both runs with `--settings '{"disableAllHooks": true}'`.

The figures above come from Claude Code 2.1.337 on 2026-12-11. The note's 100 tokens are an estimate: the note changed after that measurement, and its figure was scaled by the change in its length.
