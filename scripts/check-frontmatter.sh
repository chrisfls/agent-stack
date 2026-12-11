#!/usr/bin/env bash
# Check that every skill's frontmatter parses as strict YAML.
# Claude Code reads a plain value such as "description: Use for a recap: what happened" leniently,
# but Amp's YAML parser rejects it, and then fails to load the whole plugin. This flags each
# unquoted top-level value that holds ": " or " #", which strict YAML reads as a mapping or a comment.
#
# Usage: check-frontmatter.sh [plugin root]
# The plugin root defaults to the current directory. Prints one line per problem and exits 1
# when there is any. Reads no environment variables.
set -euo pipefail

root="$(cd "${1:-.}" && pwd)"
status=0
for file in "$root"/skills/*/SKILL.md "$root"/skills/*/*/SKILL.md; do
  [[ -f "$file" ]] || continue
  awk -v file="${file#"$root"/}" '
    NR == 1 && $0 != "---" { exit }
    NR > 1 && $0 == "---" { exit }
    NR > 1 && /^[A-Za-z0-9_-]+:[[:space:]]/ {
      value = $0
      sub(/^[A-Za-z0-9_-]+:[[:space:]]+/, "", value)
      if (value ~ /^["\047|>]/) next
      if (value ~ /: / || value ~ / #/) {
        printf "%s:%d: quote this value or reword it without \": \" or \" #\", which Amp cannot parse\n", file, NR
        bad = 1
      }
    }
    END { exit bad }
  ' "$file" || status=1
done
exit "$status"
