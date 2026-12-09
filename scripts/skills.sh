#!/usr/bin/env bash
# List the plugin's skills, one per line: name, a tab, then "hidden" or "listed".
# A skill is hidden when its frontmatter sets `disable-model-invocation: true`.
# Exits 1 when a skill has no frontmatter, or its `name` differs from its folder name.
# Reads no environment variables.
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
status=0
for file in "$root"/skills/*/SKILL.md; do
  [[ -e "$file" ]] || continue
  dir="$(basename "$(dirname "$file")")"
  frontmatter="$(awk 'NR == 1 && $0 != "---" { exit 1 } NR > 1 && $0 == "---" { exit } NR > 1 { print }' "$file")" || {
    echo "skills: $dir/SKILL.md has no frontmatter" >&2; status=1; continue
  }
  name="$(sed -n 's/^name:[[:space:]]*//p' <<<"$frontmatter" | tr -d "\"'" | head -n 1)"
  if [[ "$name" != "$dir" ]]; then
    echo "skills: $dir/SKILL.md is named '$name', not '$dir'" >&2; status=1; continue
  fi
  if grep -Eq '^disable-model-invocation:[[:space:]]*true[[:space:]]*$' <<<"$frontmatter"; then
    printf '%s\thidden\n' "$name"
  else
    printf '%s\tlisted\n' "$name"
  fi
done
exit "$status"
