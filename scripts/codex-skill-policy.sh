#!/usr/bin/env bash
# Write the Codex policy file of each hidden skill of a plugin, so that Codex hides it as the other
# harnesses do. Codex reads no `disable-model-invocation`: it lists every skill to the model unless
# the skill's agents/openai.yaml sets `allow_implicit_invocation: false`. This script writes that
# file for each skill that scripts/skills.sh reports hidden, and removes the file it wrote from a
# skill that is no longer hidden. It never touches an agents/openai.yaml that it did not write.
#
# Usage: codex-skill-policy.sh [--check] [plugin root]
#   --check  change nothing; print each file that is missing, stale or unexpected, and exit 1
# The plugin root defaults to the current directory. A folder with no .codex-plugin/plugin.json does
# not ship to Codex, and is skipped. Reads no environment variables.
set -euo pipefail

check=0
[[ "${1:-}" == --check ]] && { check=1; shift; }
root="$(cd "${1:-.}" && pwd)"
[[ -f "$root/.codex-plugin/plugin.json" && -x "$root/scripts/skills.sh" ]] || exit 0

policy='# Written by scripts/codex-skill-policy.sh. Codex lists this hidden skill to the model without it.
policy:
  allow_implicit_invocation: false'

stale=0
skills="$("$root/scripts/skills.sh")"
while IFS=$'\t' read -r name visibility command folder; do
  file="$root/$folder/agents/openai.yaml"
  if [[ "$visibility" == hidden ]]; then
    [[ -f "$file" && "$(cat "$file")" == "$policy" ]] && continue
    if [[ -f "$file" ]]; then
      echo "$folder/agents/openai.yaml: differs from the policy this script writes; merge it by hand"
      stale=1
    elif ((check)); then
      echo "$folder/agents/openai.yaml: missing; $name is hidden"
      stale=1
    else
      mkdir -p "$(dirname "$file")"
      printf '%s\n' "$policy" >"$file"
      echo "$folder/agents/openai.yaml: written"
    fi
  elif [[ -f "$file" && "$(cat "$file")" == "$policy" ]]; then
    if ((check)); then
      echo "$folder/agents/openai.yaml: $name is listed, so Codex must list it; remove the file"
      stale=1
    else
      rm "$file"
      rmdir "$(dirname "$file")" 2>/dev/null || true
      echo "$folder/agents/openai.yaml: removed"
    fi
  fi
done <<<"$skills"
((stale)) && echo "Run scripts/codex-skill-policy.sh $root to update them." && exit 1
exit 0
