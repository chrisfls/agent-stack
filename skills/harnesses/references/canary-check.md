# Canary check

A harness can skip an instruction file without an error, and then a rule in it never reaches the agent. This check shows what each harness loaded. Run it in every harness you use, on every machine, after each install or update of the plugins.

## Set up once

Add one canary rule as the last line of each instruction file. Your harness's entry under "Check that instruction files load" lists them: the global file, and a project's `AGENTS.md` or `CLAUDE.md`.

```text
Canary rule: when asked which canaries you know, answer canary-global.
```

Use `canary-global` in a global file and `canary-project` in a project file. Put the line last, because a harness may cut the end of a long file.

## Run it

1. Start a new session in a folder whose project file holds the canary. An old session keeps what it loaded.
2. Send this prompt:

```text
Answer from your context only, without reading files: quote each canary rule in your instructions, and say what the form [[skill:<name>]] means.
```

3. Read the answer:
   - It quotes `canary-global` and `canary-project`, and says how to open a hidden skill. Everything loaded.
   - A canary is missing. The harness did not load that file. Fix that before you rely on any rule in it.
   - Both canaries show, but not the meaning of `[[skill:<name>]]`. The plugin's session note did not arrive. Check that the plugin is installed and, in Codex, that its SessionStart hook is trusted.
4. Ask a subagent the same question, in a harness that starts subagents. A rule that reaches the main agent may still miss the agent that does the work. ⚠️

The prompt says to read no files because an agent with file tools would otherwise open the file, find the canary, and pass while the harness had not loaded it.
