# Building on agent-stack

A plugin can depend on agent-stack, add its own skills, and override skills of agent-stack.

- In Claude Code, declare the dependency in the plugin's `.claude-plugin/plugin.json` with `"dependencies": ["agent-stack@agent-stack"]`, and allow it in its `marketplace.json` with `"allowCrossMarketplaceDependenciesOn": ["agent-stack"]`. In Amp, install both plugins.
- To load its own hidden skills and commands the same way, vendor agent-stack as a submodule and run `scripts/install-adapter.sh <plugin root>`. It copies the adapter files, which read the plugin's name from its own manifest and folder. Rerun it after each update of the submodule. `--check` reports stale copies.
- Refer to agent-stack's skills by their qualified names, such as `agent-stack:ship-task`. Give each new skill a name that no other plugin uses.

## Overrides

An override is a skill that changes what a skill of another plugin says.

- Override a whole skill. When only part of a skill needs to change, split that part into a skill of its own in the plugin that owns it, and override the new skill.
- Declare the overridden skill under `metadata:` in the frontmatter, such as `overrides: agent-stack:know-your-audience`.
- Open the body with "Follow `agent-stack:<skill>`, with these differences.", then list only the differences.
- Run `scripts/check-overrides.sh <plugin root> [search root]`. It fails when a skill follows another plugin's skill without declaring it, or declares a skill that does not exist. The search root is where it looks for the other plugins, by their `.claude-plugin/plugin.json`, and defaults to the plugin root.

## How hidden skills load

Hidden skills come from poteto's [pstack](https://github.com/cursor/plugins/tree/main/pstack), which keeps the agent's context small by hiding skills until a skill or the user names one. A hidden skill sets `disable-model-invocation: true`, which keeps it out of the agent's skill list. Claude Code and Amp each need their own way to load one by name.

- Claude Code's Skill tool refuses hidden skills. The SessionStart hook in `hooks/hooks.json` runs `scripts/session-context.sh`. That script tells the agent to read a hidden skill's `SKILL.md` by its path instead, from the folder named after the skill under `skills/`, at any depth, and to pass that path to a subagent that needs the skill. Reading a file outside the session's folder needs permission. Claude Code asks for it unless the permission mode or settings allow it, and `claude -p` refuses it without `--add-dir`.
- The Amp adapter, `amp/index.ts`, registers each skill from the folder that `scripts/skills.sh` gives, and each hidden one with `listed: false`. Amp keeps a hidden skill out of the skill list, and its skill tool still loads it by its qualified name.
- A skill lives in the folder of its owner, at any depth, so that `skills/` holds only the skills that stand on their own. It declares its owner with `owner: <skill>` under `metadata:`. A vendored skill, which cannot carry that, gets a row in `vendor/owners.tsv`: the skill, a tab, its owner. A hidden skill that is not a command and joins an index skill has that index skill for its owner. A plugin that only adds skills can keep all of them at `skills/<name>/`, and its indexed commands there too.
- Claude Code registers only `skills/<name>/SKILL.md`, so list the folder of each nested command, or listed skill, under `"skills"` in the plugin's `.claude-plugin/plugin.json`, as `"./skills/<owner>/<name>"`. A nested hidden skill that is not a command needs no line, because Claude Code loads it by path.
- Run `scripts/check-placement.sh <plugin root>`. It fails when a skill is not in its owner's folder, an owner does not exist or never names its skill as `<plugin>:<name>`, the manifest and the nested folders disagree, a relative path in a skill does not resolve, or a `vendor/sources.tsv` destination does not exist. `scripts/check-sync.sh` runs it on every plugin.
- A plugin can put a `session-context.md` at its root. Claude Code's hook prints it at the start of each session, and the Amp adapter adds it to the first message of each thread.
