#!/usr/bin/env bash
# Check that the body of every SKILL.md of a plugin, after its frontmatter, is at most 2800 characters,
# about 1000 tokens. A longer skill moves parts of itself into files under its references/ folder.
# Index skills, which skill-index.sh writes, and vendored skills, listed in vendor/sources.tsv, are exempt.
#
# Usage: check-skill-size.sh [plugin root]
#
# Prints one line per skill past the limit and exits 1 when there is any, 0 otherwise.
# Reads no environment variables.
set -uo pipefail

root="${1:-.}"
limit=2800
problems=0
for file in "$root"/skills/*/SKILL.md; do
  [[ -f "$file" && ! -L "$(dirname "$file")" ]] || continue
  skill="skills/$(basename "$(dirname "$file")")"
  grep -q '^<!-- Generated from templates/' "$file" && continue
  [[ -f "$root/vendor/sources.tsv" ]] && awk -F '\t' -v p="$skill/SKILL.md" '$4 == p { found = 1 } END { exit !found }' "$root/vendor/sources.tsv" && continue
  size="$(awk '/^---$/ && n < 2 { n++; next } n >= 2' "$file" | wc -m | tr -d ' ')"
  if ((size > limit)); then
    echo "$skill/SKILL.md: its body has $size characters, past the limit of $limit; move parts of it into references/"
    problems=$((problems + 1))
  fi
done

((problems == 0))
