#!/usr/bin/env bash
# List the plugin's skills, one per line: name, "hidden" or "listed", "command" or "none", then the
# skill's folder relative to the plugin root, separated by tabs. A skill is hidden when its frontmatter
# sets `disable-model-invocation: true`, and is a command unless it sets `user-invocable: false`.
# A skill lives in skills/<name>, or inside the folder of the skill that owns it, at any depth;
# check-placement.sh checks where each one belongs.
# Exits 1 when a skill has no frontmatter, or its `name` differs from its folder name.
# Reads no environment variables.
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
status=0
while IFS= read -r file; do
  folder="${file#"$root"/}"
  folder="${folder%/SKILL.md}"
  dir="$(basename "$folder")"
  frontmatter="$(awk 'NR == 1 && $0 != "---" { exit 1 } NR > 1 && $0 == "---" { exit } NR > 1 { print }' "$file")" || {
    echo "skills: $folder/SKILL.md has no frontmatter" >&2; status=1; continue
  }
  name="$(sed -n 's/^name:[[:space:]]*//p' <<<"$frontmatter" | tr -d "\"'" | head -n 1)"
  if [[ "$name" != "$dir" ]]; then
    echo "skills: $folder/SKILL.md is named '$name', not '$dir'" >&2; status=1; continue
  fi
  visibility=listed command=command
  grep -Eq '^disable-model-invocation:[[:space:]]*true[[:space:]]*$' <<<"$frontmatter" && visibility=hidden
  grep -Eq '^user-invocable:[[:space:]]*false[[:space:]]*$' <<<"$frontmatter" && command=none
  printf '%s\t%s\t%s\t%s\n' "$name" "$visibility" "$command" "$folder"
done < <(find "$root/skills" -name SKILL.md -type f 2>/dev/null | sort)
exit "$status"
