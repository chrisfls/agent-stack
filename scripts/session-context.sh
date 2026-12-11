#!/usr/bin/env bash
# Print the context that each session of this plugin starts with.
# Claude Code's SessionStart hook runs it with no argument: it prints how to load this plugin's
# hidden skills, which the Skill tool refuses, then the plugin's session-context.md, if any.
# The Amp adapter runs it with "amp": Amp loads hidden skills by name, so it prints only
# session-context.md. Reads no environment variables. Prints nothing when there is nothing to say.
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
plugin="$(sed -n 's/^[[:space:]]*"name":[[:space:]]*"\([^"]*\)".*/\1/p' "$root/.claude-plugin/plugin.json" | head -n 1)"

# Not a pipe: grep -q exits at the first match, and pipefail turns skills.sh's SIGPIPE into a failure.
if [[ "${1:-}" != amp ]] && grep -q $'\thidden\t' <<<"$("$root/scripts/skills.sh")"; then
  cat <<TEXT
To use a hidden skill \`$plugin:<name>\`, read \`$root/skills/<name>/SKILL.md\` and follow it, because the Skill tool refuses it. Give a subagent that needs one this path.
TEXT
fi

if [[ -f "$root/session-context.md" ]]; then
  cat "$root/session-context.md"
fi
