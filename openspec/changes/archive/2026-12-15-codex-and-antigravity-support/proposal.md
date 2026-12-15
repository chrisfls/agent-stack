# Load the skills in Codex and Antigravity

## Why

The plugin loads only in Claude Code and Amp. Issue #26 asks for Codex CLI and Antigravity too. Both harnesses read skills from `SKILL.md` folders, so the skills themselves can stay as they are. What each harness lacks is a manifest that finds them, a way to keep hidden skills out of the model's list, and the session note that says where hidden skills live.

## What changes

- `.codex-plugin/plugin.json` registers every skill under `skills/` in Codex. Codex runs the existing SessionStart hook in `hooks/hooks.json`, and gets the Claude Code note.
- Codex ignores `disable-model-invocation`. `scripts/codex-skill-policy.sh` writes `agents/openai.yaml`, with `allow_implicit_invocation: false`, into the folder of each hidden skill, and `check-sync.sh` fails when a file is missing, stale or left on a listed skill.
- `.antigravity-plugin/plugin.json` registers the top-level skills and the same nested folders that Claude Code's manifest lists. `check-placement.sh` fails when the two lists differ.
- A root `hooks.json` runs `scripts/session-context.sh antigravity`, a new mode that prints the Claude Code note as the JSON Antigravity reads.
- `skills/harnesses` tells the agent how to recognize each new harness, with a reference file for each that covers every operation.
- The README gives install, update and remove steps for both, and the command form each uses. `harness-parity` describes how each harness delivers skills, and how to check a change in each.
- `harness-parity` no longer writes Claude Code's syntax for running a command as a skill loads, even as an example. Claude Code tried to run it, and the skill failed to load in the change test.

## Impact

- Capability `skill-delivery`: every requirement that named two harnesses now covers four, and two checks are new. See the delta.
- 43 small generated files, one `agents/openai.yaml` per hidden skill.
- An add-on that vendors this plugin reruns `scripts/install-adapter.sh`, as for any change to `session-context.sh`. It loads in Codex or Antigravity only with manifests of its own, which this change does not add.
- No new dependency. Neither harness is needed to run the checks.
