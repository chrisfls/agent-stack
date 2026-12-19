#!/usr/bin/env bash
# Check where the skills of a plugin live, and that each skill's parent names it.
#
# Every skill lives in skills/<name>, so that its path follows from its name alone. A skill may
# still have a parent, the skill that runs it or routes to it, which the README's catalog groups it
# under. Its parent is, in this order:
#   1. the skill named by `owner: <skill>` under `metadata:` in its frontmatter, or, for a vendored
#      skill that cannot carry it, by a row in vendor/owners.tsv: <skill> TAB <owner skill>;
#   2. its index skill, named by `index: <skill>` under `metadata:` or by a row in vendor/index.tsv,
#      when the plugin has a template for that index skill and the skill is hidden and no command;
#   3. none.
#
# This script fails, one line per problem, when:
#   - two skills share a name, or a skill lives anywhere but skills/<name>;
#   - an owner does not exist;
#   - a parent, owner or index, never names its skill as [[skill:<name>]] or <plugin>:<name>, in its
#     SKILL.md or its references folder, because it runs that skill or routes to it;
#   - .claude-plugin/plugin.json or .antigravity-plugin/plugin.json lists folders under "skills",
#     because each harness registers skills/<name> by itself;
#   - .claude-plugin/plugin.json or .claude-plugin/marketplace.json sets "version": Claude Code
#     then updates only when someone changes it, where without one each commit is a new version;
#   - a skill sets `user-invocable: false` without `disable-slash-command: true`, or the other way
#     round: Antigravity reads only the second to keep a skill out of its / menu;
#   - a relative path in a Markdown file under skills/, such as ../../scripts/x, does not resolve
#     from that file's folder;
#   - a relative link in README.md, such as [x](skills/y/SKILL.md#z), does not resolve from that
#     file's folder, or its anchor names no heading of the Markdown file it points to;
#   - a destination in vendor/sources.tsv does not exist, or vendor/owners.tsv names a skill that
#     does not exist.
#
# Usage: check-placement.sh [plugin root]
# The plugin root defaults to the current directory. A folder with no .claude-plugin/plugin.json
# is not a plugin, and is skipped. Exits 1 when there is any problem. Reads no environment variables.
set -uo pipefail

root="$(cd "${1:-.}" && pwd)"
manifest="$root/.claude-plugin/plugin.json"
[[ -f "$manifest" && -d "$root/skills" ]] || exit 0

work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
problems=0
report() {
  echo "$1"
  problems=$((problems + 1))
}

# Print the frontmatter of a SKILL.md, without its --- lines.
frontmatter() {
  awk 'NR == 1 && $0 != "---" { exit } NR > 1 && $0 == "---" { exit } NR > 1 { print }' "$1"
}

# Print the value of key $2 under "metadata:".
metadata() {
  frontmatter "$1" | awk -v key="$2" '
    /^metadata:[[:space:]]*$/ { inside = 1; next }
    inside && /^[^[:space:]]/ { inside = 0 }
    inside && $1 == key ":" { sub(/^[[:space:]]+[^:]+:[[:space:]]*/, ""); print; exit }'
}

# Print column $3 of the row of vendor/$2 whose first column is $1, or, with $4 = index, whose
# first column is $1 and print its second column.
tsv_lookup() {
  [[ -f "$root/vendor/$1" ]] || return 0
  awk -F '\t' -v name="$2" -v col="$3" '$1 !~ /^#/ && $1 == name { print $col; exit }' "$root/vendor/$1"
}

# One row per skill: folder, name, owner, index, has index template, hidden, command.
rows="$work/rows"
: >"$rows"
while IFS= read -r file; do
  folder="${file#"$root"/}"
  folder="${folder%/SKILL.md}"
  name="$(basename "$folder")"
  owner="$(metadata "$file" owner)"
  [[ -n "$owner" ]] || owner="$(tsv_lookup owners.tsv "$name" 2)"
  index="$(metadata "$file" index)"
  [[ -n "$index" ]] || index="$(tsv_lookup index.tsv "$name" 2)"
  template=0
  [[ -n "$index" && -f "$root/templates/$index/SKILL.md" ]] && template=1
  hidden=0 command=1
  frontmatter "$file" | grep -Eq '^disable-model-invocation:[[:space:]]*true[[:space:]]*$' && hidden=1
  frontmatter "$file" | grep -Eq '^user-invocable:[[:space:]]*false[[:space:]]*$' && command=0
  slash=1
  frontmatter "$file" | grep -Eq '^disable-slash-command:[[:space:]]*true[[:space:]]*$' && slash=0
  if ((command != slash)); then
    if ((command)); then
      report "$folder: remove disable-slash-command: true, or add user-invocable: false; the two must agree, so that every harness offers the same commands"
    else
      report "$folder: add disable-slash-command: true after user-invocable: false, or Antigravity offers it as /$name"
    fi
  fi
  printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\n' "$folder" "$name" "$owner" "$index" "$template" "$hidden" "$command" >>"$rows"
done < <(find "$root/skills" -name SKILL.md -type f 2>/dev/null | sort)

# Claude Code takes a plugin's version from these files first, and updates only when it changes.
for manifest_file in "$manifest" "$root/.claude-plugin/marketplace.json"; do
  if [[ -f "$manifest_file" ]] && grep -Eq '"version"[[:space:]]*:' "$manifest_file"; then
    report "${manifest_file#"$root"/}: remove \"version\"; Claude Code updates the plugin only when it changes, and without one each commit is a new version"
  fi
done

# No manifest lists skill folders.
for manifest_file in "$manifest" "$root/.antigravity-plugin/plugin.json"; do
  if [[ -f "$manifest_file" ]] && grep -Eq '"skills"[[:space:]]*:' "$manifest_file"; then
    report "${manifest_file#"$root"/}: remove \"skills\"; every skill lives in skills/<name>, which the harness registers by itself"
  fi
done

pairs="$work/pairs"
: >"$pairs"
# Where each skill lives, and its parent.
while IFS= read -r line; do
  [[ -n "$line" ]] && report "$line"
done < <(awk -F '\t' -v pairsfile="$pairs" '
  { folder[$2] = $1; owner[$2] = $3; index_of[$2] = $4; template[$2] = $5; hidden[$2] = $6; command[$2] = $7; order[++count] = $2
    if ($2 in seen) printf "%s: another skill, %s, has the same name; a shared name hides one of them\n", $1, folder[$2]
    seen[$2] = 1 }
  # The parent of skill n: its owner, else its index when that applies, else none.
  function parent(n) {
    if (owner[n] != "") return owner[n]
    if (index_of[n] != "" && template[n] && hidden[n] && !command[n]) return index_of[n]
    return ""
  }
  END {
    for (i = 1; i <= count; i++) {
      n = order[i]
      if (folder[n] != "skills/" n)
        printf "%s: every skill lives in skills/<name>, so its path follows from its name; move it to skills/%s\n", folder[n], n
      if (owner[n] != "" && !(owner[n] in folder)) {
        printf "%s: its owner, %s, does not exist\n", folder[n], owner[n]
        continue
      }
      if (parent(n) in folder) print n "\t" parent(n) >> pairsfile
    }
  }' "$rows")

# A parent names each of its skills, as [[skill:<name>]] or <plugin>:<name>.
plugin="$(sed -n 's/.*"name":[[:space:]]*"\([^"]*\)".*/\1/p' "$manifest" | head -n 1)"
while IFS=$'\t' read -r child parent; do
  parent_folder="$(awk -F '\t' -v n="$parent" '$2 == n { print $1; exit }' "$rows")"
  child_folder="$(awk -F '\t' -v n="$child" '$2 == n { print $1; exit }' "$rows")"
  # Not a pipe into grep -q: it exits at the first match, and pipefail turns the writer's SIGPIPE into a failure.
  text="$(cat "$root/$parent_folder/SKILL.md"; find "$root/$parent_folder/references" -type f -exec cat {} + 2>/dev/null)"
  if ! grep -Eq "$plugin:$child([^A-Za-z0-9-]|\$)|\[\[skill:$child\]\]" <<<"$text"; then
    report "$child_folder: $parent does not name [[skill:$child]] or $plugin:$child in its SKILL.md or references; an owner must name what it owns, because it runs it or routes to it"
  fi
done <"$pairs"

# Skills named by vendor/owners.tsv.
if [[ -f "$root/vendor/owners.tsv" ]]; then
  while IFS=$'\t' read -r skill owner; do
    [[ -z "$skill" || "$skill" == \#* ]] && continue
    awk -F '\t' -v n="$skill" '$2 == n { found = 1 } END { exit !found }' "$rows" \
      || report "vendor/owners.tsv: $skill is not a skill of this plugin"
  done <"$root/vendor/owners.tsv"
fi

# Destinations of vendor/sources.tsv.
if [[ -f "$root/vendor/sources.tsv" ]]; then
  while IFS=$'\t' read -r repo commit src dest; do
    [[ -z "$repo" || "$repo" == \#* ]] && continue
    [[ -e "$root/$dest" ]] || report "vendor/sources.tsv: $dest does not exist; the skill moved, so update its destination and run scripts/vendor-fetch.sh"
  done <"$root/vendor/sources.tsv"
fi

# Relative paths in the Markdown files of the skills, such as ../../scripts/x, resolved from the file's folder.
while IFS= read -r file; do
  dir="$(dirname "$file")"
  while IFS=: read -r number token; do
    token="${token%"${token##*[!.]}"}"
    [[ -e "$dir/$token" ]] || report "${file#"$root"/}:$number: $token does not exist, counted from this file's folder"
  done < <(grep -noE '(\.\./)+[A-Za-z0-9_@+=~.-]+(/[A-Za-z0-9_@+=~.-]+)*/?' "$file")
done < <(find "$root/skills" -name '*.md' -type f 2>/dev/null | sort)

# Print the anchor GitHub gives each heading of Markdown file $1: lower case, without punctuation,
# with hyphens for spaces. Headings in code blocks do not count.
anchors() {
  awk '
    /^[[:space:]]*```/ { fence = !fence; next }
    !fence && /^#+[[:space:]]/ {
      sub(/^#+[[:space:]]+/, "")
      slug = tolower($0)
      gsub(/[^a-z0-9 _-]/, "", slug)
      gsub(/ /, "-", slug)
      print slug
    }' "$1"
}

# Relative links in the README, resolved from the file's folder, and their anchors.
# Skills are left out, because their templates hold placeholder links such as [title](url).
while IFS= read -r file; do
  dir="$(dirname "$file")"
  while IFS=: read -r number link; do
    link="${link#](}"
    link="${link%)}"
    [[ "$link" =~ ^[A-Za-z][A-Za-z0-9+.-]*: ]] && continue
    path="${link%%#*}"
    anchor=""
    [[ "$link" == *#* ]] && anchor="${link#*#}"
    target="$file"
    if [[ -n "$path" ]]; then
      target="$dir/$path"
      if [[ ! -e "$target" ]]; then
        report "${file#"$root"/}:$number: $path does not exist, counted from this file's folder"
        continue
      fi
    fi
    # Not a pipe into grep -q, for the reason given above.
    if [[ -n "$anchor" && -f "$target" && "$target" == *.md ]] && ! grep -qxF "$anchor" <<<"$(anchors "$target")"; then
      report "${file#"$root"/}:$number: ${target#"$root"/} has no heading whose anchor is #$anchor"
    fi
  done < <(grep -noE '\]\([^) ]+\)' "$file")
done < <([[ -f "$root/README.md" ]] && echo "$root/README.md")

((problems == 0))
