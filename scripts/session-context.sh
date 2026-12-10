#!/usr/bin/env bash
# Print the bootstrap that Claude Code's SessionStart hook adds to each session.
# It tells the agent how to load this plugin's hidden skills, which the Skill tool refuses.
# Reads no environment variables. Prints nothing when the plugin has no hidden skills.
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
plugin="$(sed -n 's/^[[:space:]]*"name":[[:space:]]*"\([^"]*\)".*/\1/p' "$root/.claude-plugin/plugin.json" | head -n 1)"
# Not a pipe: grep -q exits at the first match, and pipefail turns skills.sh's SIGPIPE into a failure.
grep -q $'\thidden$' <<<"$("$root/scripts/skills.sh")" || exit 0

cat <<TEXT
The $plugin plugin has hidden skills. When a skill or the user tells you to use one, named \`$plugin:<name>\`, read \`$root/skills/<name>/SKILL.md\` and follow it. Do not call the Skill tool for it, because the Skill tool refuses hidden skills. When a subagent needs one, put that path in its prompt.
TEXT
