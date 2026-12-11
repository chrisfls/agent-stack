#!/usr/bin/env bash
# Check that every override in a plugin declares the skill it overrides, and that this skill exists.
# An override is a skill whose body says "Follow `<plugin>:<skill>`, with ..." about another plugin's skill.
# It declares that skill with `overrides: <plugin>:<skill>` under `metadata:` in its frontmatter.
#
# Usage: check-overrides.sh <plugin root> [search root]
#   plugin root  the plugin whose skills/ to check
#   search root  where to find the plugins that overrides name, by their .claude-plugin/plugin.json;
#                defaults to the plugin root
#
# Prints one line per problem and exits 1 when there is any, 0 otherwise.
# Reads no environment variables.
set -uo pipefail

plugin="${1:?usage: check-overrides.sh <plugin root> [search root]}"
search="${2:-$plugin}"

name_of() { grep -oE '"name"[[:space:]]*:[[:space:]]*"[^"]*"' "$1" | head -n 1 | sed -E 's/.*"([^"]*)"$/\1/'; }

# One "<name><tab><root>" line per plugin under the search root.
plugins="$(find "$search" -path '*/node_modules' -prune -o -path '*/.claude-plugin/plugin.json' -print 2>/dev/null \
  | while IFS= read -r manifest; do printf '%s\t%s\n' "$(name_of "$manifest")" "$(dirname "$(dirname "$manifest")")"; done)"
root_of() { awk -F '\t' -v n="$1" '$1 == n { print $2; exit }' <<<"$plugins"; }

self="$(name_of "$plugin/.claude-plugin/plugin.json")"
problems=0
for file in "$plugin"/skills/*/SKILL.md "$plugin"/skills/*/*/SKILL.md; do
  [[ -f "$file" && ! -L "$(dirname "$file")" ]] || continue
  skill="${file#"$plugin"/}"
  skill="${skill%/SKILL.md}"
  declared="$(awk '/^---$/ { n++; next } n == 1 && /^  overrides: / { print $2 }' "$file")"
  followed="$(awk '/^---$/ { n++; next } n >= 2' "$file" \
    | grep -oE '^Follow `[a-z0-9-]+:[a-z0-9-]+`, with' | head -n 1 | sed -E 's/^Follow `([^`]*)`.*/\1/')"
  [[ "${followed%%:*}" == "$self" ]] && followed=""

  if [[ -n "$followed" && "$declared" != "$followed" ]]; then
    echo "$skill: follows $followed, so declare it with 'overrides: $followed' under metadata:"
    problems=$((problems + 1))
  fi
  [[ -z "$declared" ]] && continue
  target_root="$(root_of "${declared%%:*}")"
  if [[ -z "$target_root" ]]; then
    echo "$skill: overrides $declared, but no plugin named ${declared%%:*} is under $search"
    problems=$((problems + 1))
  elif ! compgen -G "$target_root/skills/${declared#*:}/SKILL.md" >/dev/null \
    && ! compgen -G "$target_root/skills/*/${declared#*:}/SKILL.md" >/dev/null; then
    echo "$skill: overrides $declared, which does not exist; it was renamed or removed"
    problems=$((problems + 1))
  fi
done

((problems == 0))
