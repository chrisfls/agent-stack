# Check that instruction files load in every harness

## Why

A harness can skip an instruction file without any error. In one case a harness ignored the user's global agents file. A rule in it, to stop after a set number of rounds, never reached the agent that did the work. A small change then grew about a hundredfold and ran up a large API bill. Nothing showed the rule was missing, because nobody asked the agent to say what rules it had.

The same can happen after every install or update of the plugin, on every machine: a moved file, a renamed setting, a hook that is not trusted yet, or a file that a harness cuts off at its size limit.

## What changes

- The user puts one canary rule, a line with a unique word, last in each instruction file: the global file of each harness, and a project's `AGENTS.md` or `CLAUDE.md`. After each install or update, on each machine, the user starts a new session in each harness and sends one prompt that asks the agent to quote its canary rules and say what `[[skill:<name>]]` means. The first answer shows the instruction files loaded. The second shows the plugin's session note arrived. A missing answer means the harness dropped that source.
- `skills/harnesses/references/canary-check.md` holds the steps, and each harness file under `skills/harnesses/references/` gets an entry that names its global and project files. The `harnesses` skill lists the operation.
- The `harness-parity` repository skill says a change to an adapter, manifest, hook, the session context or the loading of `AGENTS.md` ends with this check, in every harness the machine has except Amp, on a temporary project and never on the user's own files.
- The README points to the check in its install section. The `correct` skill tells the agent to run the check when a rule existed and was ignored, before it concludes the prose failed. Without that line, no skill leads an agent to the hidden `harnesses` skill for this question.
- This change adds no script. The check needs a model to read the context, a script would have to start each harness with its own flags and login, and one prompt per harness takes seconds.
- The change also records two facts that tests confirmed: Codex reads the global and the project `AGENTS.md` and a repository's `.agents/skills/`, and Antigravity reads a project's `AGENTS.md`.

## Impact

- `skills/harnesses/SKILL.md`, `skills/harnesses/references/`, `skills/correct/SKILL.md`, `.agents/skills/harness-parity/`, `README.md`, a new `instruction-loading` spec.
- The user adds one line to each instruction file. It costs about 25 tokens in every session of that harness.
- The session context, the hook and the listed skills do not change, so the context cost stays as it is.
- To undo it, remove the canary lines from the instruction files and revert this change.
