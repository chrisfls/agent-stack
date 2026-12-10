# Sources of right-size-agents

Where the facts in `skills/right-size-agents` come from. No skill names this file, so agents do not load it.

- Amp runs Task subagents on the thread's model, and offers official `oracle`, `librarian` and `finder` plugins whose `MODEL` and `REASONING_EFFORT` can be changed: https://ampcode.com/docs/models-and-subagents#oracle-librarian-and-finder-plugins
- Plugin locations, and `--target workspace`: https://ampcode.com/docs/customize/plugins
- `amp.createAgent`, `amp.registerTool` and the effort values: https://ampcode.com/docs/plugin-api
- Plugin sources, with their shipped defaults: https://ampcode.com/@amp/plugins/oracle.ts, https://ampcode.com/@amp/plugins/librarian.ts, https://ampcode.com/@amp/plugins/finder.ts
- `amp plugins show-agent-options --json` on 2026-12-10, Amp 0.0.1796875240: `anthropic/claude-haiku-5-5` takes efforts `none` to `max`, and `anthropic/claude-opus-5-5` takes `low` to `max`. The three plugin tools load without clashing with a built-in tool.
