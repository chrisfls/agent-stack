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
