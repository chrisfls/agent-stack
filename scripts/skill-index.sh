#!/usr/bin/env bash
# Write each index skill of a plugin from its template.
#
# An index skill routes the agent to the skills that join it. Its source is
# templates/<name>/SKILL.md, and this script writes skills/<name>/SKILL.md from it,
# replacing two placeholders:
#   {{index}}     one line per skill that joins it: "- `<plugin>:<skill>`: <description>"
#   {{triggers}}  the same descriptions, each without its leading "Use " and final period,
#                 joined with "; ", and with "or " before the last
# A skill joins an index with these lines in its frontmatter:
#   metadata:
#     index: <index skill name>
# A vendored skill, which cannot be edited, joins with a row in vendor/index.tsv instead:
#   <skill> TAB <index skill name> TAB <description, in the form "Use when ...">
# Never edit a generated SKILL.md by hand. Edit its template, and run this script again.
#
# Usage: skill-index.sh [--check] [plugin root]
#   --check  change nothing; print each index skill that is out of date and exit 1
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

# Print the frontmatter of a SKILL.md, without its --- lines.
frontmatter() {
  awk 'NR == 1 && $0 != "---" { exit } NR > 1 && $0 == "---" { exit } NR > 1 { print }' "$1"
}

description() {
  local value
  value="$(frontmatter "$1" | sed -n 's/^description:[[:space:]]*//p' | head -n 1)"
  value="${value#[\"\']}"
  value="${value%[\"\']}"
  if [[ -z "$value" || "$value" == [\>\|]* ]]; then
    echo "skill-index: ${1#"$root"/} needs a one-line description" >&2
    exit 2
  fi
  printf '%s' "$value"
}

# Print the index a skill joins, from "index:" under "metadata:".
joins() {
  frontmatter "$1" | awk '
    /^metadata:[[:space:]]*$/ { inside = 1; next }
    inside && /^[^[:space:]]/ { inside = 0 }
    inside && /^[[:space:]]+index:/ { sub(/^[[:space:]]+index:[[:space:]]*/, ""); print; exit }'
}

# Print "<skill> TAB <description>" for each skill that joins index $1, sorted by skill.
members() {
  local file name
  {
    for file in "$root"/skills/*/SKILL.md; do
      [[ -e "$file" ]] || continue
      [[ "$(joins "$file")" == "$1" ]] || continue
      name="$(basename "$(dirname "$file")")"
      printf '%s\t%s\n' "$name" "$(description "$file")"
    done
    if [[ -f "$root/vendor/index.tsv" ]]; then
      awk -F '\t' -v index_name="$1" '$1 !~ /^#/ && $2 == index_name { print $1 "\t" $3 }' "$root/vendor/index.tsv"
    fi
  } | sort
}

stale=0
for template in "$root"/templates/*/SKILL.md; do
  [[ -e "$template" ]] || continue
  name="$(basename "$(dirname "$template")")"
  target="$root/skills/$name/SKILL.md"

  index=""
  triggers=()
  while IFS=$'\t' read -r skill text; do
    [[ -n "$skill" ]] || continue
    if [[ ! -f "$root/skills/$skill/SKILL.md" ]]; then
      echo "skill-index: $skill joins $name but has no skills/$skill/SKILL.md" >&2
      exit 2
    fi
    index+="- \`$plugin:$skill\`: $text"$'\n'
    trigger="${text%.}"
    triggers+=("${trigger#Use }")
  done < <(members "$name")
  if [[ -z "$index" ]]; then
    echo "skill-index: no skill joins $name" >&2
    exit 2
  fi

  joined=""
  if grep -qF '{{triggers}}' "$template"; then
    for i in "${!triggers[@]}"; do
      if [[ "${triggers[$i]}" != when\ * ]]; then
        echo "skill-index: $name lists triggers, so each description it lists must start with \"Use when\"" >&2
        exit 2
      fi
      if ((i == 0)); then
        joined="${triggers[$i]}"
      elif ((i == ${#triggers[@]} - 1)); then
        joined+="; or ${triggers[$i]}"
      else
        joined+="; ${triggers[$i]}"
      fi
    done
  fi

  new=""
  dashes=0
  while IFS= read -r line || [[ -n "$line" ]]; do
    if [[ "$line" == '{{index}}' ]]; then
      new+="$index"
      continue
    fi
    line="${line//'{{triggers}}'/$joined}"
    new+="$line"$'\n'
    if [[ "$line" == --- ]] && ((++dashes == 2)); then
      new+=$'\n'"<!-- Generated from templates/$name/SKILL.md by skill-index.sh. Edit the template, not this file. -->"$'\n'
    fi
  done <"$template"

  if [[ -f "$target" ]] && cmp -s <(printf '%s' "$new") "$target"; then continue; fi
  if ((check)); then
    echo "skills/$name/SKILL.md: the index skill is out of date; run $self $root"
    stale=1
  else
    mkdir -p "$(dirname "$target")"
    printf '%s' "$new" >"$target"
    echo "skill-index: wrote skills/$name/SKILL.md"
  fi
done
exit "$stale"
