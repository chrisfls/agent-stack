#!/usr/bin/env bash
# Check that the skill catalog in a plugin's README.md matches the skills it holds: every
# skills/**/SKILL.md has exactly one table row whose first cell links to it, and every such
# row links to a SKILL.md that exists.
#
# Usage: check-readme.sh [plugin root]
# The plugin root defaults to the current directory. A plugin without a README.md has no catalog
# and passes. Prints one line per problem and exits 1 when there is any. Reads no environment variables.
set -euo pipefail

root="$(cd "${1:-.}" && pwd)"
readme="$root/README.md"
[[ -f "$readme" ]] || exit 0

# The skill path in the first cell of each table row that links to one.
rows="$(awk -F'|' '
  /^\|/ && match($2, /\]\(skills\/[^)]*\/SKILL\.md\)/) {
    print substr($2, RSTART + 2, RLENGTH - 3)
  }' "$readme" | sort)"

status=0

while IFS= read -r file; do
  path="${file#"$root"/}"
  count="$(grep -cxF -- "$path" <<<"$rows" || true)"
  if ((count == 0)); then
    echo "README.md: no catalog row for $path; add one to the table of its group"
    status=1
  elif ((count > 1)); then
    echo "README.md: $count catalog rows for $path; keep one"
    status=1
  fi
done < <(find "$root/skills" -name SKILL.md -type f 2>/dev/null | sort)

while IFS= read -r path; do
  [[ -n "$path" && ! -f "$root/$path" ]] || continue
  echo "README.md: catalog row links $path, which does not exist; remove or fix the row"
  status=1
done < <(sort -u <<<"$rows")

exit "$status"
