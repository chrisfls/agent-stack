#!/usr/bin/env bash
# Check that the body of every SKILL.md of a plugin, after its frontmatter, is at most 2800 characters,
# about 1000 tokens. A longer skill moves parts of itself into files under its references/ folder.
# Index skills, which skill-index.sh writes, and vendored skills, listed in vendor/sources.tsv, are exempt.
#
# A skill whose every use needs its whole body may stay past the limit with a size exception:
# `size-exception: sha256:<hash>` under `metadata:` in its frontmatter, where <hash> is the first
# 12 hex characters of the SHA-256 of its body, and an audit in research/<skill>.md under the heading
# `## Size exception (sha256:<hash>)` that says why every use needs the whole body.
# Any change to the body voids the exception until it is audited and approved again.
#
# Usage: check-skill-size.sh [plugin root]
#   Prints one line per problem and exits 1 when there is any, 0 otherwise.
# Usage: check-skill-size.sh --approve <skill> [plugin root]
#   Writes the size exception for the skill named <skill>, which must be past the limit, into its frontmatter,
#   and prints the heading to write its audit under. Exits 1 when it refuses.
#
# The plugin root defaults to the current directory.
# Reads no environment variables.
set -uo pipefail

limit=2800
approve=""
if [[ "${1:-}" == --approve ]]; then
  approve="${2:?usage: check-skill-size.sh --approve <skill> [plugin root]}"
  root="${3:-.}"
else
  [[ "${1:-}" == -* ]] && { echo "check-skill-size: unknown option $1" >&2; exit 2; }
  root="${1:-.}"
fi

body() { awk '/^---$/ && n < 2 { n++; next } n >= 2' "$1"; }
hash_of() { body "$1" | shasum -a 256 | cut -c 1-12; }
size_of() { body "$1" | wc -m | tr -d ' '; }
field_of() {
  awk '/^---$/ { n++; next } n == 1 && /^metadata:/ { m = 1; next } n == 1 && /^[^ ]/ { m = 0 }
    n == 1 && m && /^  size-exception:/ { v = $2; gsub(/["'\'']/, "", v); print v; exit }' "$1"
}
exempt() {
  local file="$1" skill="$2"
  grep -q '^<!-- Generated from templates/' "$file" && return 0
  [[ -f "$root/vendor/sources.tsv" ]] && awk -F '\t' -v p="$skill/SKILL.md" '$4 == p { found = 1 } END { exit !found }' "$root/vendor/sources.tsv"
}

if [[ -n "$approve" ]]; then
  name="$(basename "$approve")"
  file="$root/skills/$name/SKILL.md"
  [[ -f "$file" ]] || file="$(compgen -G "$root/skills/*/$name/SKILL.md" | head -n 1)"
  [[ -f "$file" ]] || { echo "check-skill-size: no skill named $name in $root/skills" >&2; exit 1; }
  skill="${file#"$root"/}"
  skill="${skill%/SKILL.md}"
  if exempt "$file" "$skill"; then
    echo "check-skill-size: $skill is an index or vendored skill, exempt from the limit; it needs no size exception" >&2
    exit 1
  fi
  size="$(size_of "$file")"
  if ((size <= limit)); then
    echo "check-skill-size: $skill/SKILL.md has $size characters, within the limit of $limit; it needs no size exception" >&2
    exit 1
  fi
  end="$(awk '/^---$/ { n++; if (n == 2) { print NR; exit } }' "$file")"
  [[ -n "$end" ]] || { echo "check-skill-size: $file has no frontmatter" >&2; exit 1; }
  hash="$(hash_of "$file")"
  tmp="$(mktemp "$(dirname "$file")/.SKILL.md.XXXXXX")" || exit 1
  trap 'rm -f "$tmp"' EXIT
  cp -p "$file" "$tmp"
  {
    head -n "$end" "$file" | awk -v line="  size-exception: sha256:$hash" '
      /^---$/ { n++ }
      n == 2 && !done { if (!m) print "metadata:"; print line; done = 1 }
      n == 1 && m && !done && /^[^ ]/ { print line; done = 1; m = 0 }
      n == 1 && m && /^  size-exception:/ { print line; done = 1; next }
      n == 1 && /^metadata:/ { m = 1 }
      { print }'
    tail -n +"$((end + 1))" "$file"
  } >"$tmp" || exit 1
  [[ "$(hash_of "$tmp")" == "$hash" ]] || { echo "check-skill-size: writing the field changed the body of $file; left it unchanged" >&2; exit 1; }
  mv "$tmp" "$file" || exit 1
  trap - EXIT
  echo "Wrote size-exception: sha256:$hash into $skill/SKILL.md."
  echo "Write the audit, why every use of the skill needs its whole body, in research/$name.md under this heading, replacing any older \"## Size exception\" heading:"
  echo "## Size exception (sha256:$hash)"
  exit 0
fi

problems=0
report() {
  echo "$1"
  problems=$((problems + 1))
}
for file in "$root"/skills/*/SKILL.md "$root"/skills/*/*/SKILL.md; do
  [[ -f "$file" && ! -L "$(dirname "$file")" ]] || continue
  name="$(basename "$(dirname "$file")")"
  skill="${file#"$root"/}"
  skill="${skill%/SKILL.md}"
  exempt "$file" "$skill" && continue
  size="$(size_of "$file")"
  field="$(field_of "$file")"
  approve_cmd="\`$0 --approve $name $root\`"
  if [[ -z "$field" ]]; then
    ((size > limit)) && report "$skill/SKILL.md: its body has $size characters, past the limit of $limit. Either move parts of it into references/, or, if every use needs the whole body, audit it and run $approve_cmd, which says where to record the audit."
    continue
  fi
  if ((size <= limit)); then
    report "$skill/SKILL.md: its body has $size characters, within the limit of $limit, so it needs no size exception; remove size-exception from its frontmatter."
    continue
  fi
  hash="$(hash_of "$file")"
  if [[ ! "$field" =~ ^sha256:[0-9a-f]{12}$ ]]; then
    report "$skill/SKILL.md: its size-exception, $field, is not of the form sha256:<12 hex characters>; audit it and run $approve_cmd."
  elif [[ "$field" != "sha256:$hash" ]]; then
    report "$skill/SKILL.md: its body changed since its size exception was audited ($field, now sha256:$hash). Either move parts into references/ until the body is under $limit characters and remove size-exception, or re-audit: confirm every use needs the whole body, update \"## Size exception\" in research/$name.md, then run $approve_cmd."
  elif ! grep -qxF "## Size exception ($field)" "$root/research/$name.md" 2>/dev/null; then
    report "$skill/SKILL.md: its size exception $field has no audit; write why every use needs the whole body in research/$name.md, under the heading \"## Size exception ($field)\"."
  fi
done

((problems == 0))
