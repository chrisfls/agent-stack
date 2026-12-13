#!/usr/bin/env bash
# Print the context that each session of this plugin starts with.
# Skills name a hidden skill as [[skill:<name>]], and the first line defines that form.
# Claude Code's SessionStart hook runs it with no argument: it prints that the form means reading the
# skill's SKILL.md by path, because the Skill tool refuses hidden skills, and the folder of each
# hidden skill, so that the agent reads a path that exists, then the plugin's session-context.md, if
# any. The Amp adapter runs it with "amp": it prints that the form means loading the skill with Amp's
# skill tool, though the model's skills list leaves it out, then session-context.md. Reads no
# environment variables. Prints nothing when there is nothing to say.
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
plugin="$(sed -n 's/^[[:space:]]*"name":[[:space:]]*"\([^"]*\)".*/\1/p' "$root/.claude-plugin/plugin.json" | head -n 1)"

# Not a pipe: grep -q exits at the first match, and pipefail turns skills.sh's SIGPIPE into a failure.
skills="$("$root/scripts/skills.sh")"
if grep -q $'\thidden\t' <<<"$skills"; then
  if [[ "${1:-}" == amp ]]; then
    # Without this, Amp's model takes a skill missing from its list for one that is not installed.
    cat <<TEXT
\`[[skill:<name>]]\` in a skill, or a hidden skill \`$plugin:<name>\`, means: load \`$plugin:<name>\` with the skill tool, though your skills list leaves it out.
TEXT
  else
    # A skill may sit at any depth under skills/, in the folder of the skill that owns it. A small model
    # given a glob such as skills/**/<name>/ drops the **/ and reads a path that does not exist, so
    # list each hidden skill's folder.
    folders="$(awk -F'\t' '$2 == "hidden" { sub(/^skills\//, "", $4); printf "%s%s", sep, $4; sep = ", " }' <<<"$skills")"
    cat <<TEXT
\`[[skill:<name>]]\` in a skill, or a \`$plugin:<name>\` missing from your skills list, is a hidden skill of whichever plugin lists it below: read \`$root/skills/<folder>/SKILL.md\` and follow it, never through the Skill tool. Read one only where a skill or an instruction names it, never because its name fits the task. Give a subagent that needs one its path. The folders of $plugin's hidden skills, each ending in the skill's name: $folders.
TEXT
  fi
fi

if [[ -f "$root/session-context.md" ]]; then
  cat "$root/session-context.md"
fi
