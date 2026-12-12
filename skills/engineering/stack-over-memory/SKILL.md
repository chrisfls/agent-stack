---
name: stack-over-memory
description: Use when the user states a preference or convention that should last, before saving anything to agent memory.
disable-model-invocation: true
user-invocable: false
metadata:
  index: engineering
  index-trigger: when the user states a preference that should last
---

# Stack over memory

Agent memory stays in one harness on one machine. The agent stack, the plugins of skills the user loads, reaches every agent that loads them. So get a lasting preference into the stack.

- Pick the most widely shared plugin whose readers may see it: general ones in the most public plugin, team or personal ones in the add-on for that audience.
- Within a plugin, put how agents should work anywhere in a skill, and how to develop that plugin in its repository rules: its `AGENTS.md` or a repository skill.
- Change the skill or rule that already covers the subject before adding one.
- When a script, hook or permission can enforce it, add that instead of prose.
- Record only what will still hold in six months.
- The `repository` field of the plugin's `.claude-plugin/plugin.json` names its repository.
- When the user maintains that plugin, make the change in a checkout of its repository, as its `AGENTS.md` says.
- Otherwise open an issue in its repository, as `chrisfls-stack:ask-before-notifying` says, with the preference, why it should last and the change you propose. Keep it in agent memory too, until the plugin carries it.
- Keep agent memory for notes that matter only on the machine the agent runs on, such as local paths and installed tools.
- For a correction of a mistake the stack should have prevented, follow `chrisfls-stack:correct` instead.
