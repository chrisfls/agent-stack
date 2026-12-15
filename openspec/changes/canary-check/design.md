# Design

## One prompt, no script

The failure is that text never reaches the model, so only the model can confirm it arrived. A script could read the files, but they exist in the failing case too. A script that asks the model would have to start `claude`, `codex`, `agy` and `amp`, each with its own non-interactive flag, login and cost. It could not be tested for Amp, which the maintainer's rules forbid running. Its flags would also drift with harness releases. A prompt that the user sends in a session they already use has none of these costs.

Codex has a way to see the prompt without a model call, `codex debug prompt-input`. The documentation names it as a shortcut for the instruction files. It does not show the session note, because Codex runs no hook for that command.

## Where the canary goes

- One line per instruction file, with a unique word, so the answer names the source that loaded.
- Last in the file, because a harness may cut the end of a long file, and a canary there then goes missing first. Antigravity's release notes describe such a cut.
- The session note needs no new canary. It already defines `[[skill:<name>]]`, so asking for that meaning checks it for free and adds nothing to the session context.

## The agent answers from context

The prompt says to answer from context and to read no files. An agent with file tools would otherwise open `AGENTS.md`, find the canary, and pass while the harness had not loaded the file.

## Claude Code does not load files under a session scratchpad

A test project in a session's scratchpad folder loads no `CLAUDE.md`. Claude Code skips such folders on purpose, and its debug log says so. The maintainer note says to run the check on a temporary project outside them.
