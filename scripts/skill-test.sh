#!/usr/bin/env bash
# Run, check and tabulate the skill tests of one layer: this plugin, or a plugin that vendors it, each
# with its own evals/. The skill-tests repository skill says when to run what.
#
# Usage:
#   skill-test.sh run    [SKILL...] [--root DIR] [--model M] [--effort E] [--runs 3] [--kind trigger|skip|behavior]
#                        [--jobs 4] [--max-cost USD] [--keep-temp]
#   skill-test.sh run    evals/changes/<file>.md [--root DIR] [--jobs 4] [--keep-temp]
#   skill-test.sh check  [RANGE] [--root DIR]
#   skill-test.sh matrix [--root DIR]... [--at DATE] [--skill NAME]
#
# Test files:
#   evals/<skill>.md, the persistent test of a skill. "## trigger" or "## trigger: <slug>" is a request the
#     skill should load for, "## skip" or "## skip: <slug>" a nearby request it should not load for, and
#     "## behavior: <slug>" a request whose "### grader: <name>" sections grade what the skill makes the agent
#     do. Every other line is content. A trigger or skip prompt without frontmatter runs with at most 6 turns
#     and only Read, Glob, Grep and Skill.
#   evals/changes/<YYYYMMDDTHHMMZ>-<slug>.md, the test of one change. Its frontmatter has skill, kind (feature
#     or fix) and change, the OpenSpec change. It holds one "## prompt" and any "## grader: <name>".
#   A prompt section is a native prompt.md of `claude plugin eval` and a grader section a native grader file,
#   frontmatter included. Every case also gets a generated "loaded" grader, a regex over the trace that sees a
#   Skill call for the skill or a Read of its SKILL.md. It must match, except in a skip case, and a case whose
#   prompt starts with the skill's own command, /<plugin>:<skill>, gets none. A run passes when every grader
#   passes; a run its max_turns stopped counts as finished, and any other error fails it.
#
# run with skill names, or none for every evals/<skill>.md, runs persistent cases, by default on haiku at low
#   effort, 3 times each, and passes a case at 2 of 3 runs. It prints each case beside the previous result on
#   the same model and effort, and exits 1 when a case fails.
# run with a change test runs it 6 times on haiku at low effort, on the working tree, and passes it at 4. For
#   kind fix it also runs it against the skill as it is at the merge base with the default branch of origin,
#   which the head must beat. It refuses a test that has landed: one the default branch of origin holds.
# Both append one line per case to evals/log.jsonl, which Git merges by union (see .gitattributes). A line's
#   hash covers the skill's folder and the test file, by Git blob id, so the same files give the same hash
#   from the working tree or from a commit.
# check starts no model. For every test file at the end of RANGE it checks names, headings, graders and that
#   no prompt names its skill. For each skill whose folder changed in RANGE, unless every commit that changed
#   it carries "Skill-test: skip (<reason>)", it needs a trigger and a skip case, except for a skill only the
#   user can invoke that no index lists, and a change test that has not landed, names a change and has a
#   passing log line with the current hash, with a beaten base for a fix. RANGE defaults to origin's default
#   branch..HEAD. Prints one line per problem and exits 1 when there is any.
# matrix prints a Markdown table of the persistent results in the log of each --root: one row per skill and
#   one column per model and effort, from each case's latest line. "old" marks a result whose hash is no
#   longer current. --at reads only lines dated up to DATE.
#
# Every run goes through `claude plugin eval --no-publish`, with no baseline arm and the judge pinned to
# haiku, in a temporary copy of the layer: no vendor/, no manifest dependencies, and the repository skills of
# .agents/skills/ copied into skills/. Results go to <root>/evals/results/, which Git ignores. Exit 2 means
# the call or a test file is wrong.
#
# Needs claude, jq, git and rsync. Environment variables it reads: TMPDIR, where the temporary copy goes
# (default /tmp). It sets CLAUDE_CODE_EFFORT_LEVEL for the run, from --effort.
set -euo pipefail

die() { echo "skill-test: $*" >&2; exit 2; }

cmd="${1:-}"
[[ "$cmd" =~ ^(run|check|matrix)$ ]] || die "usage: skill-test.sh run|check|matrix ... (see the top of this script)"
shift
model="" effort="" runs="" kind="" jobs=4 max_cost="" keep=false at="" only_skill=""
roots=() args=()
while (($#)); do
  case "$1" in
    --root | --model | --effort | --runs | --kind | --jobs | --max-cost | --at | --skill)
      (($# >= 2)) || die "$1 needs a value"
      case "$1" in
        --root) roots+=("$2") ;;
        --model) model="$2" ;;
        --effort) effort="$2" ;;
        --runs) runs="$2" ;;
        --kind) kind="$2" ;;
        --jobs) jobs="$2" ;;
        --max-cost) max_cost="$2" ;;
        --at) at="$2" ;;
        --skill) only_skill="$2" ;;
      esac
      shift 2 ;;
    --keep-temp) keep=true; shift ;;
    -*) die "unknown option $1" ;;
    *) args+=("$1"); shift ;;
  esac
done
nargs=${#args[@]} nroots=${#roots[@]}

slug_re='^[a-z0-9]+(-[a-z0-9]+)*$'
change_re='^[0-9]{8}T[0-9]{4}Z-[a-z0-9]+(-[a-z0-9]+)*\.md$'

# ---- Skills and hashes. Paths are relative to the layer root. A source is "-" for the working tree, or a commit.

# Every skill folder of a source, one per line: a folder under skills/ or .agents/skills/ with a SKILL.md.
skill_dirs() { # root source
  local f
  if [[ "$2" == - ]]; then
    (cd "$1" && git ls-files -co --exclude-standard -- skills .agents/skills 2>/dev/null) | grep -E '(^|/)SKILL\.md$' |
      while IFS= read -r f; do [[ ! -f "$1/$f" ]] || dirname "$f"; done
  else
    git -C "$1" ls-tree -r --name-only "$2" -- skills .agents/skills 2>/dev/null | grep -E '(^|/)SKILL\.md$' |
      while IFS= read -r f; do dirname "$f"; done
  fi
  return 0
}

skill_dir() { # root source name -> the folder of the skill
  skill_dirs "$1" "$2" | awk -v n="$3" '{ k = split($0, p, "/") } p[k] == n { print; exit }'
}

# "path blob" for each file of a skill folder, leaving out nested skills, then for each extra file.
skill_blobs() { # root source dir [file...]
  local root="$1" src="$2" dir="$3" f
  shift 3
  {
    if [[ "$src" == - ]]; then
      (cd "$root" && git ls-files -co --exclude-standard -- "$dir/") | while IFS= read -r f; do
        [[ ! -f "$root/$f" ]] || printf '%s %s\n' "$f" "$(git -C "$root" hash-object -- "$f")"
      done
    else
      git -C "$root" ls-tree -r "$src" -- "$dir/" | awk -F'\t' '{ split($1, a, " "); print $2 " " a[3] }'
    fi
  } | awk -v d="$dir" '
    { line[NR] = $0; split($0, a, " "); path[NR] = a[1]
      if (path[NR] ~ /\/SKILL\.md$/) { s = path[NR]; sub(/\/SKILL\.md$/, "", s); own[s] = 1 } }
    END { for (i = 1; i <= NR; i++) { p = path[i]; keep = 1
            while (p ~ /\//) { sub(/\/[^\/]*$/, "", p); if (p == d) break; if (p in own) { keep = 0; break } }
            if (keep) print line[i] } }'
  for f in "$@"; do
    if [[ "$src" == - ]]; then
      [[ ! -f "$root/$f" ]] || printf '%s %s\n' "$f" "$(git -C "$root" hash-object -- "$f")"
    else
      git -C "$root" ls-tree "$src" -- "$f" | awk -F'\t' '{ split($1, a, " "); print $2 " " a[3] }'
    fi
  done
  return 0
}

hash_lines() { LC_ALL=C sort | git hash-object --stdin | cut -c1-12; }
hash_of() { skill_blobs "$@" | hash_lines; } # root source dir [file...] -> 12 hex digits

# Succeeds for a skill that no model can load on its own and that no index lists: it needs no trigger case.
no_trigger_skill() { # index.tsv or "", name; the SKILL.md on stdin
  awk '
    /^---[[:space:]]*$/ { if (++fence == 2) exit; next }
    fence == 1 && /^disable-model-invocation:[[:space:]]*true[[:space:]]*$/ { hidden = 1 }
    fence == 1 && /^metadata:[[:space:]]*$/ { meta = 1; next }
    fence == 1 && meta && /^[^[:space:]]/ { meta = 0 }
    fence == 1 && meta && $1 == "index:" { indexed = 1 }
    END { exit !(hidden && !indexed) }' || return 1
  [[ -z "$1" ]] || ! awk -F '\t' -v n="$2" '$1 !~ /^#/ && $1 == n { found = 1 } END { exit !found }' "$1"
}

# A prompt names its skill when it holds the name, or, for a one-word name, a skill-shaped mention of it.
prompt_names_skill() { # file name
  local text spaced
  text="$(tr '[:upper:]' '[:lower:]' <"$1")"
  spaced="${2//-/ }"
  if [[ "$2" == *-* ]]; then
    [[ "$text" == *"$2"* || "$text" == *"$spaced"* ]]
  else
    grep -Eq "(skill:|/|\`)$2\b|\b$2 skill|skill $2\b" <<<"$text"
  fi
}

# ---- Test files.

# split_test FILE OUT MODE: writes each case of a test file to OUT/<case>/prompt.md and OUT/<case>/graders/<name>.md,
# and prints "case<TAB>kind" for each. MODE is persistent or change. Prints "error<TAB>message" for a problem.
split_test() {
  awk -v out="$2" -v mode="$3" -v id="$(basename "$1" .md)" -v slugre="$slug_re" '
    function err(m) { print "error\t" m }
    function dirof(p) { sub(/\/[^\/]*$/, "", p); return p }
    function flush(   i, a, b) {
      if (target == "") { n = 0; return }
      a = 1; while (a <= n && buf[a] ~ /^[[:space:]]*$/) a++
      b = n; while (b >= a && buf[b] ~ /^[[:space:]]*$/) b--
      if (a > b) err(label " is empty")
      system("mkdir -p \"" dirof(target) "\"")
      printf "" > target
      for (i = a; i <= b; i++) print buf[i] > target
      close(target); n = 0; target = ""
    }
    function opencase(c, k) {
      if (c in seen) err("case " c " appears twice")
      seen[c] = 1; cur = c; curkind = k; graders[c] = 0
      print c "\t" k
      target = out "/" c "/prompt.md"; label = "the prompt of " c
    }
    function opengrader(g) {
      if (g !~ slugre) err("grader name \"" g "\" is not lowercase words joined by hyphens")
      if (g == "loaded") err("grader name loaded is taken by the generated grader")
      if ((cur SUBSEP g) in gseen) err("grader " g " of " cur " appears twice")
      gseen[cur SUBSEP g] = 1; graders[cur]++
      target = out "/" cur "/graders/" g ".md"; label = "grader " g " of " cur
    }
    function heading(level,   h) { h = $0; sub("^" level "[[:space:]]+", "", h); sub(/[[:space:]]+$/, "", h); return h }
    NR == 1 && mode == "change" && /^---[[:space:]]*$/ { front = 1; next }
    front { if (/^---[[:space:]]*$/) front = 0; next }
    /^(```|~~~)/ { fence = !fence }
    !fence && mode == "persistent" && /^##[[:space:]]/ {
      h = heading("##")
      if (h ~ /^(trigger|skip)(:|$)/) {
        flush(); k = h; sub(/:.*/, "", k); s = h; sub(/^[a-z]+:?[[:space:]]*/, "", s)
        if (h ~ /:/ && s !~ slugre) err("heading \"## " h "\" needs a slug of lowercase words joined by hyphens")
        opencase(s == "" ? k : k "-" s, k); next
      }
      if (h ~ /^behavior(:|$)/) {
        flush(); s = h; sub(/^behavior:?[[:space:]]*/, "", s)
        if (s !~ slugre) err("heading \"## " h "\" needs a slug: ## behavior: <slug>")
        opencase("behavior-" s, "behavior"); next
      }
      if (h ~ /^(grader|prompt)(:|$)/) { flush(); cur = ""; curkind = ""; err("\"## " h "\" belongs in a change test; here a grader is ### grader: under ## behavior:"); next }
    }
    !fence && mode == "persistent" && /^###[[:space:]]/ {
      h = heading("###")
      if (h ~ /^grader(:|$)/) {
        flush(); g = h; sub(/^grader:?[[:space:]]*/, "", g)
        if (curkind != "behavior") { err("\"### " h "\" is not under a ## behavior: case"); next }
        opengrader(g); next
      }
    }
    !fence && mode == "change" && /^##[[:space:]]/ {
      h = heading("##")
      if (h == "prompt") { flush(); if (prompts++) err("a change test has one ## prompt"); opencase(id, "change"); next }
      if (h ~ /^grader(:|$)/) {
        flush(); g = h; sub(/^grader:?[[:space:]]*/, "", g)
        if (cur == "") { err("\"## " h "\" comes before ## prompt"); next }
        opengrader(g); next
      }
      if (h ~ /^(trigger|skip|behavior)(:|$)/) { flush(); err("\"## " h "\" belongs in a persistent test, evals/<skill>.md"); next }
    }
    target != "" { buf[++n] = $0 }
    END {
      flush()
      if (mode == "change" && !prompts) err("a change test needs a ## prompt section")
      for (c in graders) if (c ~ /^behavior-/ && graders[c] == 0) err(c " has no ### grader:; a case without one is a ## trigger")
    }' "$1"
}

frontmatter() { # file key -> the value of a top-level key of the file's frontmatter
  awk -v k="$2" '
    NR == 1 && !/^---[[:space:]]*$/ { exit }
    NR > 1 && /^---[[:space:]]*$/ { exit }
    NR > 1 && index($0, k ":") == 1 { v = substr($0, length(k) + 2); gsub(/^[[:space:]]+|[[:space:]]+$/, "", v); gsub(/^["\047]|["\047]$/, "", v); print v; exit }' "$1"
}

# lint_cases OUT SKILL: prints a line for each problem of the split cases listed on stdin as "case<TAB>kind".
lint_cases() {
  local out="$1" skill="$2" c k g llm
  while IFS=$'\t' read -r c k; do
    [[ -f "$out/$c/prompt.md" ]] || continue
    if prompt_names_skill "$out/$c/prompt.md" "$skill"; then echo "the prompt of $c names the skill $skill; write a typical request"; fi
    llm=0
    for g in "$out/$c"/graders/*.md; do
      [[ -f "$g" ]] || continue
      if ! awk 'NR == 1 && /^---/ { f = 1; next } f && /^---/ { exit } f && /^type:[[:space:]]*[a-z_]+/ { ok = 1 } END { exit !ok }' "$g"; then
        echo "grader $(basename "$g" .md) of $c has no type: in its frontmatter"
        continue
      fi
      if grep -Eq '^type:[[:space:]]*baseline' "$g"; then echo "grader $(basename "$g" .md) of $c compares with a baseline arm, which these tests do not run"; fi
      if grep -Eq '^type:[[:space:]]*llm' "$g"; then llm=$((llm + 1)); fi
    done
    if ((llm > 0)) && [[ "$k" == trigger || "$k" == skip ]]; then echo "$c has an llm grader; a trigger or skip case uses code graders only"; fi
    if ((llm > 1)); then echo "$c has $llm llm graders; a test has at most one"; fi
  done
  return 0
}

# ---- Layers.

layer_root() { # dir -> its absolute path, which must hold .claude-plugin/plugin.json
  local r
  r="$(cd "$1" 2>/dev/null && pwd -P)" || die "no such folder: $1"
  [[ -f "$r/.claude-plugin/plugin.json" ]] || die "$r is not a plugin root"
  printf '%s\n' "$r"
}

default_branch() { # root -> origin/<default branch>, or nothing
  local b
  if b="$(git -C "$1" symbolic-ref -q --short refs/remotes/origin/HEAD 2>/dev/null)"; then printf '%s\n' "$b"; return; fi
  for b in origin/master origin/main; do
    if git -C "$1" rev-parse -q --verify "$b^{commit}" >/dev/null 2>&1; then printf '%s\n' "$b"; return; fi
  done
}

landed() { # root file -> succeeds when the default branch of origin holds the file
  local b
  b="$(default_branch "$1")"
  [[ -n "$b" ]] && git -C "$1" cat-file -e "$b:$2" 2>/dev/null
}

# ---- matrix

if [[ "$cmd" == matrix ]]; then
  ((nargs == 0)) || die "matrix takes options only"
  [[ -z "$at" || "$at" =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}$ ]] || die "--at takes a date, YYYY-MM-DD"
  ((nroots)) || roots=(.)
  tmp="$(mktemp -d "${TMPDIR:-/tmp}/skill-test.XXXXXX")"
  trap 'rm -rf "$tmp"' EXIT
  : >"$tmp/cases" # skill, case and current hash, tab-separated
  : >"$tmp/log"
  for r in "${roots[@]}"; do
    r="$(layer_root "$r")"
    for f in "$r"/evals/*.md; do
      [[ -f "$f" ]] || continue
      s="$(basename "$f" .md)"
      [[ -z "$only_skill" || "$only_skill" == "$s" ]] || continue
      d="$(skill_dir "$r" - "$s")"
      [[ -n "$d" ]] || continue
      h="$(hash_of "$r" - "$d" "evals/$s.md")"
      split_test "$f" "$tmp/split/$s" persistent | awk -F'\t' -v s="$s" -v h="$h" '$1 != "error" { print s "\t" $1 "\t" h }' >>"$tmp/cases"
    done
    if [[ -f "$r/evals/log.jsonl" ]]; then cat "$r/evals/log.jsonl" >>"$tmp/log"; fi
  done
  [[ -s "$tmp/cases" ]] || die "no persistent test under evals/${only_skill:+ for $only_skill}"
  jq -nRr --arg at "$at" --rawfile cases "$tmp/cases" '
    [$cases | split("\n")[] | select(length > 0) | split("\t") | {skill: .[0], case: .[1], hash: .[2]}] as $cs
    | [inputs | fromjson? | select(type == "object" and .kind != "change" and ($at == "" or .date <= $at))] as $log
    | ($log | map("\(.model) · \(.effort)") | unique) as $cols
    | if ($cols | length) == 0 then "No persistent result in the logs." else
      ("| Skill | " + ($cols | join(" | ")) + " |"),
      ("|---|" + ($cols | map("---|") | join(""))),
      (($cs | map(.skill) | unique)[] as $s
       | [$cs[] | select(.skill == $s)] as $mine
       | "| \($s) | " + ([$cols[] as $col
           | [$mine[] as $c
              | ($log | map(select(.skill == $s and .case == $c.case and "\(.model) · \(.effort)" == $col)) | last) as $l
              | {case: $c.case, line: $l, ok: ($l != null and $l.passes >= (($l.runs * 2 + 2) / 3 | floor)), old: ($l != null and $l.hash != $c.hash)}] as $r
           | [$r[] | select(.line != null and (.ok | not)) | .case] as $failed
           | [$r[] | select(.line == null) | .case] as $unrun
           | if ($r | map(select(.line != null)) | length) == 0 then "—" else
               "\($r | map(select(.ok)) | length)/\($r | length) \($r | map(.line.date // empty) | max)"
               + (if ($failed | length) > 0 then ", fails " + ($failed | join(", ")) else "" end)
               + (if ($unrun | length) > 0 then ", not run " + ($unrun | join(", ")) else "" end)
               + (if any($r[]; .old) then ", old" else "" end)
             end] | join(" | ")) + " |")
      end' "$tmp/log"
  exit 0
fi

((nroots <= 1)) || die "$cmd takes one --root"

# ---- check

if [[ "$cmd" == check ]]; then
  ((nargs <= 1)) || die "usage: skill-test.sh check [RANGE] [--root DIR]"
  [[ -z "$model$effort$runs$kind$max_cost$at$only_skill" && "$keep" == false ]] || die "check takes only RANGE and --root"
  root="$(layer_root "${roots[0]:-.}")"
  g() { git -C "$root" "$@"; }
  [[ "$(g rev-parse --show-toplevel 2>/dev/null)" -ef "$root" ]] || die "$root is not the top level of its repository"
  range="${args[0]:-}"
  if [[ -z "$range" ]]; then
    b="$(default_branch "$root")"
    [[ -n "$b" ]] || die "no default branch of origin; give a RANGE"
    range="$b..HEAD"
  fi
  [[ "$range" == *..* ]] || die "RANGE is a Git range such as origin/master..HEAD"
  start="${range%%..*}" end="${range#*..}"
  end="${end#.}"
  end="$(g rev-parse -q --verify "${end:-HEAD}^{commit}")" || die "no such commit: ${range#*..}"
  start="$(g rev-parse -q --verify "$start^{commit}")" || die "no such commit: ${range%%..*}"
  base="$(g merge-base "$start" "$end" 2>/dev/null)" || base="$start"
  tmp="$(mktemp -d "${TMPDIR:-/tmp}/skill-test.XXXXXX")"
  trap 'rm -rf "$tmp"' EXIT
  : >"$tmp/problems"
  problem() { printf '%s\n' "$1" >>"$tmp/problems"; }

  # Every test file at the end of the range.
  mkdir -p "$tmp/tree"
  g archive "$end" -- evals 2>/dev/null | tar -x -C "$tmp/tree" 2>/dev/null || true
  skills_at_end="$(skill_dirs "$root" "$end")"
  has_skill() { awk -v n="$1" '{ k = split($0, p, "/") } p[k] == n { f = 1 } END { exit !f }' <<<"$skills_at_end"; }
  for f in "$tmp"/tree/evals/*.md; do
    [[ -f "$f" ]] || continue
    s="$(basename "$f" .md)"
    if ! has_skill "$s"; then problem "evals/$s.md: no skill named $s in skills/ or .agents/skills/; a skill's test goes with it"; continue; fi
    split_test "$f" "$tmp/split/$s" persistent >"$tmp/list"
    { grep $'^error\t' "$tmp/list" | cut -f2- || true; grep -v $'^error\t' "$tmp/list" | lint_cases "$tmp/split/$s" "$s"; } |
      sed "s#^#evals/$s.md: #" >>"$tmp/problems"
  done
  for f in "$tmp"/tree/evals/changes/*; do
    [[ -e "$f" ]] || continue
    n="$(basename "$f")"
    if ! [[ "$n" =~ $change_re ]]; then problem "evals/changes/$n: a change test is named <YYYYMMDDTHHMMZ>-<slug>.md, with the time from date -u +%Y%m%dT%H%MZ"; continue; fi
    s="$(frontmatter "$f" skill)" k="$(frontmatter "$f" kind)"
    [[ -n "$s" ]] || problem "evals/changes/$n: its frontmatter has no skill:"
    [[ "$k" == feature || "$k" == fix ]] || problem "evals/changes/$n: its frontmatter needs kind: feature or kind: fix"
    split_test "$f" "$tmp/split/changes/${n%.md}" change >"$tmp/list"
    { grep $'^error\t' "$tmp/list" | cut -f2- || true; [[ -z "$s" ]] || grep -v $'^error\t' "$tmp/list" | lint_cases "$tmp/split/changes/${n%.md}" "$s"; } |
      sed "s#^#evals/changes/$n: #" >>"$tmp/problems"
  done

  # Each skill whose own files changed in the range.
  log="$tmp/log.jsonl"
  g show "$end:evals/log.jsonl" >"$log" 2>/dev/null || : >"$log"
  index=""
  if g cat-file -e "$end:vendor/index.tsv" 2>/dev/null; then index="$tmp/index.tsv"; g show "$end:vendor/index.tsv" >"$index"; fi
  fixbase=""
  b="$(default_branch "$root")"
  if [[ -n "$b" ]]; then fixbase="$(g merge-base "$b" "$end" 2>/dev/null)" || fixbase=""; fi
  while IFS= read -r d; do
    [[ -n "$d" ]] || continue
    s="$(basename "$d")"
    [[ "$(hash_of "$root" "$end" "$d")" != "$(hash_of "$root" "$base" "$d")" ]] || continue
    nested="$(grep -F "$d/" <<<"$skills_at_end" | grep -v -x -F "$d" || true)"
    unskipped=""
    for c in $(g rev-list --no-merges "$base..$end" -- "$d"); do
      own=0
      while IFS= read -r f; do
        [[ -n "$f" ]] || continue
        if [[ -z "$nested" ]] || ! awk -v f="$f" 'index(f, $0 "/") == 1 { hit = 1 } END { exit !hit }' <<<"$nested"; then own=1; break; fi
      done < <(g diff-tree --no-commit-id --name-only -r --no-renames --root "$c" -- "$d")
      ((own)) || continue
      g log -1 --format='%(trailers:key=Skill-test,valueonly,unfold)' "$c" | grep -Eqi '^skip \([^)]+\)[[:space:]]*$' ||
        unskipped="$unskipped $(g rev-parse --short "$c")"
    done
    [[ -n "$unskipped" ]] || continue
    if ! g show "$end:$d/SKILL.md" | no_trigger_skill "$index" "$s"; then
      kinds=""
      [[ ! -f "$tmp/tree/evals/$s.md" ]] || kinds="$(split_test "$tmp/tree/evals/$s.md" "$tmp/kinds/$s" persistent | cut -f2)"
      grep -qx trigger <<<"$kinds" || problem "$s: evals/$s.md has no ## trigger case"
      grep -qx skip <<<"$kinds" || problem "$s: evals/$s.md has no ## skip case"
    fi
    found="" why=""
    for f in "$tmp"/tree/evals/changes/*.md; do
      [[ -f "$f" && "$(frontmatter "$f" skill)" == "$s" ]] || continue
      n="$(basename "$f")" id="$(basename "$f" .md)"
      ! landed "$root" "evals/changes/$n" || continue
      if [[ -z "$(frontmatter "$f" change)" ]]; then why="$why; evals/changes/$n names no change:"; continue; fi
      want="$(hash_of "$root" "$end" "$d" "evals/changes/$n")"
      head="$(jq -c --arg id "$id" --arg h "$want" 'select(.kind == "change" and .case == $id and .ref == "head" and .hash == $h
        and .model == "haiku" and .effort == "low" and .runs == 6)' "$log" 2>/dev/null | tail -n 1)"
      if [[ -z "$head" ]]; then why="$why; evals/changes/$n has no 6-run haiku, low log line for the skill and test as they are; run skill-test.sh run evals/changes/$n"; continue; fi
      hp="$(jq -r .passes <<<"$head")"
      if ((hp < 4)); then why="$why; evals/changes/$n passed $hp of 6, under 4"; continue; fi
      if [[ "$(frontmatter "$f" kind)" == fix ]]; then
        bd=""
        [[ -z "$fixbase" ]] || bd="$(skill_dir "$root" "$fixbase" "$s")"
        if [[ -z "$bd" ]]; then why="$why; evals/changes/$n is a fix, but the default branch has no $s to compare with"; continue; fi
        bh="$({ skill_blobs "$root" "$fixbase" "$bd"; skill_blobs "$root" "$end" "$d" "evals/changes/$n" | grep -F "evals/changes/$n "; } | hash_lines)"
        bp="$(jq -r --arg id "$id" --arg h "$bh" 'select(.kind == "change" and .case == $id and .ref == "base" and .hash == $h) | .passes' "$log" 2>/dev/null | tail -n 1)"
        if [[ -z "$bp" ]]; then why="$why; evals/changes/$n is a fix with no log line for the base as it is"; continue; fi
        if ((bp >= hp)); then why="$why; evals/changes/$n is a fix whose base passed $bp of 6, not fewer than the head's $hp"; continue; fi
      fi
      found="$n"
      break
    done
    [[ -n "$found" ]] ||
      problem "$s: changed in$unskipped with no passing change test${why}. Write evals/changes/<YYYYMMDDTHHMMZ>-<slug>.md and run it, or give each such commit the trailer Skill-test: skip (<reason>)"
  done <<<"$skills_at_end"

  if [[ -s "$tmp/problems" ]]; then
    cat "$tmp/problems"
    exit 1
  fi
  exit 0
fi

# ---- run

root="${roots[0]:-}"
change_file=""
if ((nargs == 1)) && [[ "${args[0]}" == *.md && -f "${args[0]}" ]]; then
  change_file="$(cd "$(dirname "${args[0]}")" && pwd -P)/$(basename "${args[0]}")"
  [[ "$(basename "$(dirname "$change_file")")" == changes ]] || die "a change test lives in evals/changes/"
  [[ -n "$root" ]] || root="$(dirname "$(dirname "$(dirname "$change_file")")")"
fi
root="$(layer_root "${root:-.}")"
plugin="$(jq -r .name "$root/.claude-plugin/plugin.json")"
[[ "$jobs" =~ ^[1-8]$ ]] || die "--jobs must be 1 to 8"
[[ -z "$max_cost" || "$max_cost" =~ ^[0-9]+(\.[0-9]+)?$ ]] || die "--max-cost takes a number of US dollars"
[[ -z "$at$only_skill" ]] || die "run takes no --at or --skill; name skills as arguments"

change_kind="" change_name="" test_rel=""
if [[ -n "$change_file" ]]; then
  [[ -z "$model$effort$runs$kind$max_cost" ]] || die "a change test always runs 6 times on haiku at low effort; it takes no --model, --effort, --runs, --kind or --max-cost"
  model=haiku effort=low runs=6
  test_rel="${change_file#"$root"/}"
  [[ "$test_rel" == evals/changes/* ]] || die "$change_file is not under $root/evals/changes/"
  [[ "$(basename "$test_rel")" =~ $change_re ]] || die "a change test is named <YYYYMMDDTHHMMZ>-<slug>.md, with the time from date -u +%Y%m%dT%H%MZ"
  ! landed "$root" "$test_rel" || die "$test_rel has landed on the default branch; write a new change test for a new change"
  change_kind="$(frontmatter "$change_file" kind)" change_name="$(frontmatter "$change_file" change)"
  [[ "$change_kind" == feature || "$change_kind" == fix ]] || die "$test_rel needs kind: feature or kind: fix in its frontmatter"
  [[ -n "$change_name" ]] || die "$test_rel needs change: <OpenSpec change> in its frontmatter"
  selected=("$(frontmatter "$change_file" skill)")
  [[ -n "${selected[0]}" ]] || die "$test_rel needs skill: in its frontmatter"
else
  model="${model:-haiku}" effort="${effort:-low}" runs="${runs:-3}"
  [[ "$runs" =~ ^[1-9][0-9]*$ ]] || die "--runs must be a positive number"
  [[ -z "$kind" || "$kind" =~ ^(trigger|skip|behavior)$ ]] || die "--kind is trigger, skip or behavior"
  selected=()
  if ((nargs)); then
    for s in "${args[@]}"; do
      [[ -f "$root/evals/$s.md" ]] || die "no evals/$s.md for skill $s"
      selected+=("$s")
    done
  else
    for f in "$root"/evals/*.md; do [[ ! -f "$f" ]] || selected+=("$(basename "$f" .md)"); done
  fi
  ((${#selected[@]})) || die "no persistent test under $root/evals/"
fi

work="$(mktemp -d "${TMPDIR:-/tmp}/skill-test.XXXXXX")"
if [[ "$keep" == true ]]; then echo "skill-test: keeping $work" >&2; else trap 'rm -rf "$work"' EXIT; fi

# The layer alone: no vendored plugin, no dependencies, and its repository skills beside its own skills.
build_copy() { # dest
  local d n
  rsync -a --exclude .git --exclude node_modules --exclude /vendor --exclude /evals "$root/" "$1/"
  jq 'del(.dependencies)' "$1/.claude-plugin/plugin.json" >"$1/manifest.json"
  mv "$1/manifest.json" "$1/.claude-plugin/plugin.json"
  for d in "$root"/.agents/skills/*/; do
    [[ -f "$d/SKILL.md" ]] || continue
    n="$(basename "$d")"
    [[ -z "$(find "$1/skills" -path "*/$n/SKILL.md" 2>/dev/null | head -1)" ]] || die "the plugin already has a skill named $n, like a repository skill"
    mkdir -p "$1/skills"
    rsync -a "$d" "$1/skills/$n/"
  done
}

esc() { sed 's/[][\.*^$+?(){}|/]/\\&/g' <<<"$1"; } # a name as a literal in a regex

# The generated grader. The trace is the session as JSON, one message per line. A Skill call holds
# "skill":"<plugin>:<skill>" and a Read that succeeded "filePath":".../<skill>/SKILL.md". A skip case matches
# the Read's input, "file_path", so that a failed attempt to load counts too.
write_loaded() { # case-dir skill kind
  local s p key=filePath
  s="$(esc "$2")" p="$(esc "$plugin")"
  [[ "$3" != skip ]] || key=file_path
  {
    echo "---"
    echo "type: regex"
    echo "target: trace"
    [[ "$3" != skip ]] || echo "match: not_contains"
    printf "pattern: '\"skill\":\"%s:%s\"|\"%s\":\"[^\"]*/%s/SKILL\\\\.md\"'\n" "$p" "$s" "$key" "$s"
    echo "---"
  } >"$1/graders/loaded.md"
}

stage() { # skill test-file mode plugin-dir -> prints "skill<TAB>case<TAB>kind" for each case staged
  local s="$1" f="$2" mode="$3" dest="$4/evals/$1" list lint c k first
  list="$(split_test "$f" "$dest" "$mode")"
  if grep -q $'^error\t' <<<"$list"; then
    grep $'^error\t' <<<"$list" | cut -f2- | sed "s#^#${f#"$root"/}: #" >&2
    die "fix the test file first"
  fi
  lint="$(lint_cases "$dest" "$s" <<<"$list")"
  [[ -z "$lint" ]] || { sed "s#^#${f#"$root"/}: #" <<<"$lint" >&2; die "fix the test file first"; }
  while IFS=$'\t' read -r c k; do
    [[ -n "$c" ]] || continue
    if [[ -n "$kind" && "$k" != "$kind" ]]; then rm -rf "${dest:?}/$c"; continue; fi
    mkdir -p "$dest/$c/graders"
    # A prompt that starts with the skill's own command loads the skill itself, and the trace shows no load.
    first="$(awk 'NR == 1 && /^---[[:space:]]*$/ { fm = 1; next } fm && /^---[[:space:]]*$/ { fm = 0; next }
      !fm && NF { print; exit }' "$dest/$c/prompt.md")"
    [[ "$k" != skip && "$first " == "/$plugin:$s "* ]] || write_loaded "$dest/$c" "$s" "$k"
    if [[ "$k" == trigger || "$k" == skip ]] && ! head -n 1 "$dest/$c/prompt.md" | grep -q '^---[[:space:]]*$'; then
      { printf -- '---\nmax_turns: 6\nallowed_tools: [Read, Glob, Grep, Skill]\ndisallowed_tools: [Bash]\n---\n'; cat "$dest/$c/prompt.md"; } >"$dest/$c/prompt.new"
      mv "$dest/$c/prompt.new" "$dest/$c/prompt.md"
    fi
    printf '%s\t%s\t%s\n' "$s" "$c" "$k"
  done <<<"$list"
}

build_copy "$work/plugin"
: >"$work/cases"
for s in "${selected[@]}"; do
  [[ -n "$(skill_dir "$root" - "$s")" ]] || die "no skill named $s in skills/ or .agents/skills/"
  if [[ -n "$change_file" ]]; then
    stage "$s" "$change_file" change "$work/plugin" >>"$work/cases"
  else
    stage "$s" "$root/evals/$s.md" persistent "$work/plugin" >>"$work/cases"
  fi
done
[[ -s "$work/cases" ]] || die "no case to run${kind:+ of kind $kind}"

claude_eval() { # plugin-dir -> prints the result folder
  local res
  mkdir -p "$root/evals/results"
  res="$(mktemp -d "$root/evals/results/$(date -u +%Y%m%dT%H%M%SZ)-XXXX")"
  local extra=()
  [[ -z "$max_cost" ]] || extra+=(--max-cost-usd "$max_cost")
  [[ "$keep" == false ]] || extra+=(--keep-temp)
  CLAUDE_CODE_EFFORT_LEVEL="$effort" claude plugin eval "$1" \
    --model "$model" --runs "$runs" --concurrency "$jobs" --ablation none --no-publish --trust-plugin --threshold 0 \
    --judge-model haiku --allow-tools Bash Edit Write --disallow-tools Agent Task WebFetch WebSearch \
    --output-dir "$res/raw" --report "$res/report.html" --json "$res/result.json" ${extra[@]+"${extra[@]}"} >&2 || true
  [[ -f "$res/result.json" ]] || die "claude plugin eval wrote no result; see above"
  printf '%s\n' "$res"
}

log="$root/evals/log.jsonl"
touch "$log"
commit="$(git -C "$root" rev-parse --short HEAD 2>/dev/null || echo none)"
today="$(date -u +%Y-%m-%d)"
fails=0 total_cost=0 last_passes=0 base_hash=""

# record RESULT-DIR REF: appends a log line for each case and prints its row. REF is head or base for a
# change test, empty for a persistent one. Sets last_passes to the passes of the last case.
record() {
  local res="$1" ref="$2" s c k p n cost secs h prev claude_v need verdict
  claude_v="$(jq -r '.claudeVersion // "unknown" | split(" ")[0]' "$res/result.json")"
  while IFS=$'\t' read -r s c k; do
    read -r p n cost secs < <(jq -r --arg d "evals/$s/$c" '[.cases[] | select(.dir == $d) | .arms.with[]] |
      "\(map(select(.passed == true and (.error == null or (.error | test("maximum number of turns"))))) | length) \(length) \(map(.costUsd + (.judgeCostUsd // 0)) | add // 0) \(map(.durationSeconds // 0) | add // 0)"' "$res/result.json")
    if [[ "$ref" == base ]]; then
      h="$base_hash"
    else
      h="$(hash_of "$root" - "$(skill_dir "$root" - "$s")" "${test_rel:-evals/$s.md}")"
    fi
    prev="$(jq -r --arg s "$s" --arg c "$c" --arg k "$k" --arg m "$model" --arg e "$effort" --arg r "$ref" '
      select(.skill == $s and .case == $c and .kind == $k and .model == $m and .effort == $e and (.ref // "") == $r)
      | "\(.passes)/\(.runs) on \(.date)"' "$log" 2>/dev/null | tail -n 1)"
    jq -nc --arg date "$today" --arg kind "$k" --arg skill "$s" --arg case "$c" --arg change "$change_name" --arg ref "$ref" \
      --arg model "$model" --arg effort "$effort" --argjson passes "$p" --argjson runs "$n" --argjson cost "$cost" \
      --argjson secs "$secs" --arg hash "$h" --arg commit "$commit" --arg claude "$claude_v" '
      {date: $date, kind: $kind, skill: $skill, case: $case}
      + (if $kind == "change" then {change: $change, ref: $ref} else {} end)
      + {model: $model, effort: $effort, passes: $passes, runs: $runs, cost: ($cost * 10000 | round / 10000),
         seconds: ($secs | round), hash: $hash, commit: $commit, claude: $claude}' >>"$log"
    last_passes="$p"
    if [[ -n "$change_file" ]]; then need=4; else need=$(((n * 2 + 2) / 3)); fi
    verdict=ok
    if ((p < need)); then verdict=FAIL; [[ "$ref" == base ]] || fails=$((fails + 1)); fi
    [[ "$ref" != base ]] || verdict=""
    total_cost="$(jq -n "$total_cost + $cost")"
    printf '%-22s %-12s %-44s %s/%s %-4s %s\n' "$s" "$k${ref:+ $ref}" "$c" "$p" "$n" "$verdict" "${prev:+(before: $prev)}"
  done <"$work/cases"
}

printf '%-22s %-12s %-44s %s\n' skill kind case passes/runs
res="$(claude_eval "$work/plugin")" || exit 2
if [[ -z "$change_file" ]]; then
  record "$res" ""
else
  record "$res" head
  if [[ "$change_kind" == fix ]]; then
    head_passes="$last_passes"
    s="${selected[0]}"
    b="$(default_branch "$root")"
    [[ -n "$b" ]] || die "a fix runs against the default branch of origin, and there is none"
    mb="$(git -C "$root" merge-base "$b" HEAD)" || die "no merge base with $b"
    bd="$(skill_dir "$root" "$mb" "$s")"
    [[ -n "$bd" ]] || die "$b has no skill $s for the fix to beat; make the test kind: feature"
    cd_now="$(skill_dir "$root" - "$s")"
    dest_of() { local p="$1"; [[ "$p" != .agents/skills/* ]] || p="skills/${p#.agents/skills/}"; printf '%s\n' "$p"; }
    # The base copy: the same copy, with the skill's own files as they are at the merge base.
    build_copy "$work/base"
    cp -R "$work/plugin/evals" "$work/base/evals"
    skill_blobs "$root" - "$cd_now" | while read -r f _; do rm -f "$work/base/$(dest_of "$f")"; done
    skill_blobs "$root" "$mb" "$bd" | while read -r f blob; do
      mkdir -p "$(dirname "$work/base/$(dest_of "$f")")"
      git -C "$root" cat-file blob "$blob" >"$work/base/$(dest_of "$f")"
    done
    base_hash="$({ skill_blobs "$root" "$mb" "$bd"; skill_blobs "$root" - "$cd_now" "$test_rel" | grep -F "$test_rel "; } | hash_lines)"
    res="$(claude_eval "$work/base")" || exit 2
    record "$res" base
    if ((last_passes >= head_passes)); then
      echo "FAIL: the fix passes $head_passes of 6, not more than the base's $last_passes"
      fails=$((fails + 1))
    fi
  fi
fi
printf 'model %s, effort %s, commit %s, cost $%.3f, logged to %s\n' "$model" "$effort" "$commit" "$total_cost" "${log#"$root"/}"
((fails == 0))
