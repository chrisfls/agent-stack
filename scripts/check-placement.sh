#!/usr/bin/env bash
# Check where the skills of a plugin live, and what that means for Claude Code's manifest.
#
# A skill lives in the folder of its parent, as <parent folder>/<name>, and a skill with no parent
# lives in skills/<name>. Its parent is, in this order:
#   1. the skill named by `owner: <skill>` under `metadata:` in its frontmatter, or, for a vendored
#      skill that cannot carry it, by a row in vendor/owners.tsv: <skill> TAB <owner skill>;
#   2. its index skill, named by `index: <skill>` under `metadata:` or by a row in vendor/index.tsv,
#      when the plugin has a template for that index skill and the skill is hidden and no command;
#   3. none.
# A parent is a skill of the same plugin, and may itself have a parent, so depth follows the chain.
#
# Claude Code registers only skills/<name>/SKILL.md by itself. A skill that lives deeper and that
# people see, a command or a listed skill, needs its own folder in the "skills" array of
# .claude-plugin/plugin.json, as "./skills/<parent>/<name>". A hidden skill that is no command
# needs no entry, because Claude Code loads it by path. Antigravity also scans only skills/<name>,
# so .antigravity-plugin/plugin.json, when the plugin has one, lists the same folders.
#
# This script fails, one line per problem, when:
#   - two skills share a name, or a skill is not in the folder that its parent gives;
#   - an owner does not exist, or owners form a loop;
#   - a parent, owner or index, never names a skill that lives in its folder, as [[skill:<name>]] or
#     <plugin>:<name>, in its SKILL.md or its references folder, because it owns that skill to run it
#     or to route to it;
#   - a deeper command or listed skill is missing from plugin.json, or plugin.json lists a folder
#     that holds none;
#   - .antigravity-plugin/plugin.json lists other folders under "skills" than .claude-plugin/plugin.json;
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
  printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\n' "$folder" "$name" "$owner" "$index" "$template" "$hidden" "$command" >>"$rows"
done < <(find "$root/skills" -name SKILL.md -type f 2>/dev/null | sort)

# The folders that manifest $1 lists under "skills", without "./" and a final "/".
manifest_skills() {
  awk '
  /"skills"[[:space:]]*:/ { on = 1 }
  on {
    line = $0
    while (match(line, /"[^"]*"/)) {
      value = substr(line, RSTART + 1, RLENGTH - 2)
      line = substr(line, RSTART + RLENGTH)
      if (value == "skills") continue
      sub(/^\.\//, "", value)
      sub(/\/$/, "", value)
      print value
    }
    if ($0 ~ /\]/) exit
  }' "$1"
}
listed="$work/listed"
manifest_skills "$manifest" >"$listed"

# Antigravity's manifest lists the same folders.
antigravity="$root/.antigravity-plugin/plugin.json"
if [[ -f "$antigravity" ]] && ! diff -q <(sort "$listed") <(manifest_skills "$antigravity" | sort) >/dev/null; then
  report ".antigravity-plugin/plugin.json: Antigravity registers only skills/<name>, so list under \"skills\" the same folders as .claude-plugin/plugin.json"
fi

pairs="$work/pairs"
: >"$pairs"
# Where each skill belongs, and which nested ones the manifest must list.
while IFS= read -r line; do
  [[ -n "$line" ]] && report "$line"
done < <(awk -F '\t' -v listedfile="$listed" -v pairsfile="$pairs" '
  { folder[$2] = $1; owner[$2] = $3; index_of[$2] = $4; template[$2] = $5; hidden[$2] = $6; command[$2] = $7; order[++count] = $2
    if ($2 in seen) printf "%s: another skill, %s, has the same name; a shared name hides one of them\n", $1, folder[$2]
    seen[$2] = 1 }
  # The parent of skill n: its owner, else its index when that applies, else none.
  function parent(n) {
    if (owner[n] != "") return owner[n]
    if (index_of[n] != "" && template[n] && hidden[n] && !command[n]) return index_of[n]
    return ""
  }
  function why(n) {
    if (owner[n] != "") return "owned by " owner[n]
    return "it joins " index_of[n] ", is hidden and is no command"
  }
  # The folder of skill n, or "" when its chain is broken (the problem is reported once, below).
  function where(n, depth,    p) {
    if (depth > 20) return ""
    p = parent(n)
    if (p == "") return "skills/" n
    if (!(p in folder)) return (owner[n] != "") ? "" : "skills/" p "/" n
    if (owner[n] == "") return where(p, depth + 1) "/" n
    p = where(p, depth + 1)
    return (p == "") ? "" : p "/" n
  }
  END {
    while ((getline entry < listedfile) > 0) isListed[entry] = 1
    for (i = 1; i <= count; i++) {
      n = order[i]
      if (owner[n] != "" && !(owner[n] in folder)) {
        printf "%s: its owner, %s, does not exist\n", folder[n], owner[n]
        continue
      }
      expected = where(n, 0)
      if (expected == "") {
        printf "%s: its owners form a loop\n", folder[n]
        continue
      }
      if (parent(n) == "" && folder[n] != "skills/" n)
        printf "%s: it has no owner, and only a skill that has one lives in another skill'"'"'s folder; move it to skills/%s, or declare owner: under metadata:\n", folder[n], n
      else if (folder[n] != expected)
        printf "%s: %s, so it belongs in %s\n", folder[n], why(n), expected
      if (parent(n) in folder) print n "\t" parent(n) >> pairsfile
      split(folder[n], part, "/")
      visible = (!hidden[n] || command[n])
      if (length(part) > 2 && visible) {
        needed[folder[n]] = 1
        if (!(folder[n] in isListed))
          printf "%s: Claude Code registers only skills/<name>, so list this nested %s as \"./%s\" under \"skills\" in .claude-plugin/plugin.json\n", folder[n], (command[n] ? "command" : "skill"), folder[n]
      }
    }
    for (entry in isListed)
      if (!(entry in needed))
        printf ".claude-plugin/plugin.json: lists \"./%s\", which is not the folder of a nested command or listed skill\n", entry
  }' "$rows")

# A parent names each skill in its folder, as [[skill:<name>]] or <plugin>:<name>.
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
