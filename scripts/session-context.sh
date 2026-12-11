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
skills="$("$root/scripts/skills.sh")"
if [[ "${1:-}" != amp ]] && grep -q $'\thidden\t' <<<"$skills"; then
  # A hidden skill that joins an index skill, and is no command, lives in skills/<index>/<name>.
  nested="$(awk -F '\t' -v root="$root" '{ n = split($4, part, "/") } n == 3 && !seen[part[2]]++ {
    printf "%s `%s/skills/%s/<name>/SKILL.md`", (count++ ? " or" : ", or, when that does not exist,"), root, part[2] }' <<<"$skills")"
  cat <<TEXT
To use a hidden skill \`$plugin:<name>\`, read \`$root/skills/<name>/SKILL.md\`$nested, and follow it, because the Skill tool refuses it. Give a subagent that needs one this path.
TEXT
fi

if [[ -f "$root/session-context.md" ]]; then
  cat "$root/session-context.md"
fi
