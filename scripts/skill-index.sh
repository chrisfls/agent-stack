#!/usr/bin/env bash
# Write the skill index into each skill of a plugin that asks for one.
#
# A skill asks for an index with these two lines in its SKILL.md:
#   <!-- skill-index:start -->
#   <!-- skill-index:end -->
# Everything between them is replaced with one line per other skill of the plugin,
# giving its qualified name and its description. Never edit that list by hand.
#
# Usage: skill-index.sh [--check] [plugin root]
#   --check  change nothing; print each index that is out of date and exit 1
# The plugin root defaults to the current directory. A folder with no
# .claude-plugin/plugin.json is not a plugin, and is skipped. Reads no environment variables.
set -euo pipefail

check=0
[[ "${1:-}" == --check ]] && { check=1; shift; }
root="$(cd "${1:-.}" && pwd)"
manifest="$root/.claude-plugin/plugin.json"
[[ -f "$manifest" ]] || exit 0
plugin="$(sed -n 's/.*"name":[[:space:]]*"\([^"]*\)".*/\1/p' "$manifest" | head -n 1)"
if [[ -z "$plugin" ]]; then
  echo "skill-index: no name in $manifest" >&2
  exit 2
fi
self="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/$(basename "${BASH_SOURCE[0]}")"
start='<!-- skill-index:start -->'
end='<!-- skill-index:end -->'

description() {
  local value
  value="$(awk 'NR > 1 && $0 == "---" { exit } NR > 1 { print }' "$1" \
    | sed -n 's/^description:[[:space:]]*//p' | head -n 1)"
  value="${value#[\"\']}"
  value="${value%[\"\']}"
  if [[ -z "$value" || "$value" == [\>\|]* ]]; then
    echo "skill-index: ${1#"$root"/} needs a one-line description" >&2
    exit 2
  fi
  printf '%s' "$value"
}

stale=0
for host in "$root"/skills/*/SKILL.md; do
  [[ -e "$host" ]] || continue
  grep -qxF "$start" "$host" || continue
  if ! grep -qxF "$end" "$host"; then
    echo "skill-index: ${host#"$root"/} has no '$end' line" >&2
    exit 2
  fi
  host_name="$(basename "$(dirname "$host")")"

  index=""
  for file in "$root"/skills/*/SKILL.md; do
    name="$(basename "$(dirname "$file")")"
    [[ "$name" == "$host_name" ]] && continue
    index+="- \`$plugin:$name\`: $(description "$file")"$'\n'
  done

  new=""
  inside=0
  while IFS= read -r line || [[ -n "$line" ]]; do
    if [[ "$line" == "$start" ]]; then
      new+="$line"$'\n'"$index"
      inside=1
      continue
    fi
    [[ "$line" == "$end" ]] && inside=0
    ((inside)) || new+="$line"$'\n'
  done <"$host"

  if cmp -s <(printf '%s' "$new") "$host"; then continue; fi
  if ((check)); then
    echo "${host#"$root"/}: the skill index is out of date; run $self $root"
    stale=1
  else
    printf '%s' "$new" >"$host"
    echo "skill-index: updated ${host#"$root"/}"
  fi
done
exit "$stale"
