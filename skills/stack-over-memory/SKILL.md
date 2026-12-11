---
name: stack-over-memory
description: Use when the user states a preference or convention that should last, before saving anything to agent memory.
disable-model-invocation: true
user-invocable: false
metadata:
  index: engineering-rules-of-thumb
  index-trigger: when the user states a preference that should last
---

# Stack over memory

Agent memory stays in one harness on one machine. The agent stack, the plugins of skills the user maintains, reaches every agent that loads them. So record a lasting preference in the stack.

- Put it in the most widely shared plugin whose readers may see it: general ones in the most public plugin, team or personal ones in the add-on for that audience.
- Within a plugin, put how agents should work anywhere in a skill, and how to develop that plugin in its repository rules: its `AGENTS.md` or a repository skill.
- Change the skill or rule that already covers the subject before adding one.
- When a script, hook or permission can enforce it, add that instead of prose.
- Record only what will still hold in six months.
- Make the change in a checkout of the plugin's repository, as its `AGENTS.md` says. The `repository` field of its `.claude-plugin/plugin.json` names it.
- Keep agent memory for notes that matter only on the machine the agent runs on, such as local paths and installed tools, and for users who maintain no plugin of the stack.
- For a correction of a mistake the stack should have prevented, follow `agent-stack:correct` instead.
