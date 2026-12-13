#!/usr/bin/env bash
# Check that every skill changed in a commit range has its test recorded, as the skill-tests repository
# skill says. A skill is a folder under skills/ that holds a SKILL.md, nested ones included. It counts as
# changed when a commit in the range touches a file in it, its references too.
#
# Usage: check-skill-tests.sh RANGE [--root DIR] [--pr-body FILE]
#   RANGE        a Git range such as origin/master..HEAD. Its end is the commit under check.
#   --root DIR   the top level of the repository, with skills/ and evals/ folders; default the current folder
#   --pr-body F  the text of the pull request, which must also hold the skill-test block of each change case
#
# A changed skill passes when either:
#   - every commit that changed it carries the trailer "Skill-test: exempt (rename)" or "(docs)", or
#     "Skill-test: exempt (no trigger)", which counts only for a skill that no model can invoke and that
#     joins no index: "disable-model-invocation: true" and no "metadata.index" in its frontmatter, and no
#     row in vendor/index.tsv, as of the end of the range, or
#   - the range adds, changes or gives a new history line to a case evals/<skill>/change-<slug>/, whose
#     committed history.jsonl records a run that meets its mode's rule, or the committed history.jsonl
#     files of the skill's trigger and skip cases record a passing triggers run, for a compression or
#     description change.
# A run counts when its commit is in the range and neither the skill nor the case changed after it. With
# --pr-body, a change case also needs its block in the body, with a verdict that is not FAIL and a commit
# that counts, without "+dirty". A case prompt must not name the skill, and a grader must not be model-judged.
#
# This checks structure and consistency only. It cannot prove that a run happened: a history line is text.
# A skill that no longer exists at the end of the range, and a file under skills/ outside any skill, are skipped.
# Prints one line per problem and exits 1 when there is any, 0 when none, 2 when the call is wrong.
# Quiet when no skill changed. Needs git and jq. Environment variables it reads: TMPDIR, where its
# temporary folder goes (default /tmp).
set -uo pipefail

die() { echo "check-skill-tests: $*" >&2; exit 2; }

range="" root="." pr_body=""
while (($#)); do
  case "$1" in
    --root) (($# >= 2)) || die "--root needs a folder"; root="$2"; shift 2 ;;
    --pr-body) (($# >= 2)) || die "--pr-body needs a file"; pr_body="$2"; shift 2 ;;
    -*) die "unknown option $1" ;;
    *) [[ -z "$range" ]] || die "one RANGE only"; range="$1"; shift ;;
  esac
done
[[ "$range" == *..* ]] || die "usage: check-skill-tests.sh RANGE [--root DIR] [--pr-body FILE], with RANGE such as origin/master..HEAD"
[[ -z "$pr_body" || -f "$pr_body" ]] || die "$pr_body is not a file"
command -v jq >/dev/null || die "jq is needed"

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=skill-test-rules.sh
source "$here/skill-test-rules.sh"

root="$(cd "$root" 2>/dev/null && pwd -P)" || die "no such folder: $root"
top="$(git -C "$root" rev-parse --show-toplevel 2>/dev/null)" || die "$root is not in a Git repository"
[[ "$(cd "$top" && pwd -P)" == "$root" ]] || die "$root is not the top level of its repository"
g() { git -C "$root" "$@"; }

[[ -d "$root/skills" ]] || exit 0

start="${range%%..*}"
end="${range#*..}"
end="${end#.}"
[[ -n "$start" ]] || die "RANGE has no start"
[[ -n "$end" ]] || end=HEAD
end="$(g rev-parse --verify -q "$end^{commit}")" || die "no such commit: ${range#*..}"
g rev-parse --verify -q "$start^{commit}" >/dev/null || die "no such commit: $start"
base="$(g merge-base "$start" "$end" 2>/dev/null)" || base="$(g rev-parse "$start^{commit}")"

tmp="$(mktemp -d "${TMPDIR:-/tmp}/check-skill-tests.XXXXXX")" || die "no temporary folder"
trap 'rm -rf "$tmp"' EXIT

range_commits="$(g rev-list "$start..$end")"
[[ -n "$range_commits" ]] || exit 0

# The skill folder that a file of a commit belongs to: the nearest folder above it with a SKILL.md.
skill_dir_of() { # commit file
  local d
  [[ "$2" == skills/* ]] || return 1
  d="$(dirname "$2")"
  while [[ "$d" == skills/* ]]; do
    if g cat-file -e "$1:$d/SKILL.md" 2>/dev/null || g cat-file -e "$1^:$d/SKILL.md" 2>/dev/null; then
      echo "$d"
      return 0
    fi
    d="$(dirname "$d")"
  done
  return 1
}

pairs="$tmp/pairs" # skill folder, a tab, a commit that changed it, oldest commit first
: >"$pairs"
for c in $(g rev-list --no-merges --reverse "$start..$end"); do
  while IFS= read -r -d '' f; do
    d="$(skill_dir_of "$c" "$f")" || continue
    printf '%s\t%s\n' "$d" "$c" >>"$pairs"
  done < <(g diff-tree --no-commit-id --name-only -r --no-renames --root -z "$c")
done
[[ -s "$pairs" ]] || exit 0
awk '!seen[$0]++' "$pairs" >"$pairs.uniq"

# A skill with no trigger to test: only the user can invoke it, and no index lists it.
no_trigger_skill() { # skill folder
  g show "$end:$1/SKILL.md" 2>/dev/null | awk '
    /^---[[:space:]]*$/ { if (++fence == 2) exit; next }
    fence == 1 && /^disable-model-invocation:[[:space:]]*true[[:space:]]*$/ { hidden = 1 }
    fence == 1 && /^metadata:[[:space:]]*$/ { meta = 1; next }
    fence == 1 && meta && /^[^[:space:]]/ { meta = 0 }
    fence == 1 && meta && $1 == "index:" { indexed = 1 }
    END { exit !(hidden && !indexed) }' || return 1
  ! g show "$end:vendor/index.tsv" 2>/dev/null | awk -F '\t' -v n="$(basename "$1")" '$1 !~ /^#/ && $1 == n { found = 1 } END { exit !found }'
}

is_exempt() { # commit skill folder
  local trailers
  trailers="$(g log -1 --format='%(trailers:key=Skill-test,valueonly,unfold)' "$1")"
  grep -Eqi '^exempt \((rename|docs)\)[[:space:]]*$' <<<"$trailers" && return 0
  grep -Eqi '^exempt \(no trigger\)[[:space:]]*$' <<<"$trailers" && no_trigger_skill "$2"
}

# A recorded commit counts when it is in the range and nothing under the given paths changed after it.
# Sets s_full to the full commit, and s_why to the reason when it does not count.
sha_ok() { # token pathspec...
  local tok="$1"
  shift
  s_full="" s_why=""
  if [[ "$tok" == *+dirty ]]; then s_why="$tok was run on an uncommitted tree"; return 1; fi
  [[ "$tok" =~ ^[0-9a-f]{7,40}$ ]] || { s_why="$tok is not a commit id"; return 1; }
  s_full="$(g rev-parse --verify -q "$tok^{commit}")" || { s_full=""; s_why="$tok is not a commit of this repository"; return 1; }
  grep -qx "$s_full" <<<"$range_commits" || { s_why="$tok is not in $range"; return 1; }
  g diff --quiet "$s_full" "$end" -- "$@" || { s_why="the skill or its case changed after $tok"; return 1; }
}

# good_runs HISTORY KIND PATHSPEC...: from a committed history.jsonl, sets good to the full commit of each
# run that counts, one per line. KIND is trigger, for a trigger or skip run, or change, for a change run.
# A trigger run passes at 2 of 3 of its runs, a feature run at 2 of 3, an improvement run at 5 of 6.
# Sets note to why the latest line does not count.
good_runs() {
  local hist="$1" kind="$2" lines sha p n mode num den
  shift 2
  good=""
  if ! g cat-file -e "$end:$hist" 2>/dev/null; then note="$hist is not committed"; return; fi
  note="$hist has no $kind run"
  lines="$(g show "$end:$hist" | jq -Rr 'fromjson? | select(type == "object") | [.sha, .passes, .runs, .mode] | map(tostring) | join("|")' 2>/dev/null)"
  while IFS='|' read -r sha p n mode; do
    [[ -n "$sha" ]] || continue
    if [[ "$kind" == trigger ]]; then
      [[ "$mode" == trigger ]] || { note="the run of $sha is not a trigger run"; continue; }
      num=2 den=3
    else
      case "$mode" in
        feature) num=2 den=3 ;;
        improvement) num=5 den=6 ;;
        *) note="the run of $sha has mode $mode, not feature or improvement"; continue ;;
      esac
    fi
    [[ "$p" =~ ^[0-9]+$ && "$n" =~ ^[1-9][0-9]*$ ]] && ((p <= n)) || { note="the run of $sha has no valid passes and runs"; continue; }
    ((p * den >= n * num)) || { note="the run of $sha passed $p of $n, under the $mode rule of $num/$den"; continue; }
    sha_ok "$sha" "$@" || { note="the run of $sha does not count: $s_why"; continue; }
    good="$good$s_full"$'\n'
    note="a run counts"
  done <<<"$lines"
}

# case_problem CASEDIR NAME: prints what is wrong with a test case at the end of the range, or nothing.
case_problem() {
  local dir="$1" name="$2" out="$tmp/case-$RANDOM"
  mkdir -p "$out"
  g archive "$end" "$dir" 2>/dev/null | tar -x -C "$out" 2>/dev/null
  [[ -f "$out/$dir/prompt.md" ]] || { echo "$dir has no prompt.md"; return; }
  if prompt_names_skill "$out/$dir/prompt.md" "$name"; then echo "$dir/prompt.md names the skill; write a typical request"; fi
  if [[ "$dir" == */change-* ]]; then
    grader_problem "$out/$dir" | sed "s#$out/##g"
  fi
}

blocks=""
if [[ -n "$pr_body" ]]; then
  # One line per block of the pull request body: skill|case|head commit|verdict. The body is only data.
  blocks="$(tr -d '\r' <"$pr_body" | awk '
    /<!-- skill-test -->/ { inb = 1; s = ""; c = ""; h = ""; v = ""; next }
    /<!-- \/skill-test -->/ { if (inb) print s "|" c "|" h "|" v; inb = 0; next }
    inb && /^skill: / { s = $0; sub(/^skill: */, "", s) }
    inb && /^case: / { c = $0; sub(/^case: */, "", c) }
    inb && /^head / { h = $2; sub(/:$/, "", h) }
    inb && /^verdict: / { v = $0; sub(/^verdict: */, "", v) }')"
fi

# body_problem NAME CASEDIR PATHSPEC...: prints what is wrong with the case's block in the pull request body.
body_problem() {
  local name="$1" dir="$2" s c h v
  shift 2
  while IFS='|' read -r s c h v; do
    [[ "$s" == "$name" && "$c" == "$dir" ]] || continue
    [[ -n "$h" && -n "$v" ]] || { echo "the skill-test block for $dir in the pull request has no head commit or verdict"; return; }
    [[ "$v" != FAIL* ]] || { echo "the skill-test block for $dir in the pull request has the verdict: $v"; return; }
    sha_ok "$h" "$@" || { echo "the skill-test block for $dir in the pull request does not count: $s_why"; return; }
    return
  done <<<"$blocks"
  echo "the pull request has no skill-test block for $dir; paste the output of skill-test.sh change"
}

failures=""
fail() { failures="$failures$1: $2"$'\n'; }

while IFS= read -r sd; do
  name="$(basename "$sd")"
  g cat-file -e "$end:$sd/SKILL.md" 2>/dev/null || continue # removed, or moved by a rename
  commits="$(awk -F'\t' -v d="$sd" '$1 == d { print $2 }' "$pairs.uniq")"
  last="$(tail -n 1 <<<"$commits")"
  short="$(g rev-parse --short "$last")"

  unexempt=""
  for c in $commits; do
    is_exempt "$c" "$sd" || unexempt="$unexempt $(g rev-parse --short "$c")"
  done
  [[ -n "$unexempt" ]] || continue

  hard="" # problems of a case that the test script would refuse to run
  cases_failed=""
  a1ok=0
  # Change cases added or changed in the range, or given a new history line: a rerun of an earlier case.
  cases=""
  while IFS= read -r -d '' f; do
    [[ "$f" == evals/$name/change-*/* ]] || continue
    slug="${f#evals/$name/}"
    slug="${slug%%/*}"
    grep -qx "$slug" <<<"$cases" || cases="$cases$slug"$'\n'
  done < <(g diff --name-only --no-renames --diff-filter=AM -z "$base" "$end" -- "evals/$name")

  for slug in $cases; do
    cdir="evals/$name/$slug"
    problem="$(case_problem "$cdir" "$name")"
    if [[ -n "$problem" ]]; then
      hard="$hard$problem"$'\n'
      continue
    fi
    good_runs "$cdir/history.jsonl" change "$sd" "$cdir" ":(exclude)$cdir/history.jsonl"
    if [[ -z "$good" ]]; then
      cases_failed="$cases_failed$cdir: $note"$'\n'
      continue
    fi
    if [[ -n "$pr_body" ]]; then
      problem="$(body_problem "$name" "$cdir" "$sd" "$cdir" ":(exclude)$cdir/history.jsonl")"
      if [[ -n "$problem" ]]; then
        cases_failed="$cases_failed$problem"$'\n'
        continue
      fi
    fi
    a1ok=1
  done

  # A compression or description change runs the trigger and skip cases instead.
  a2ok=0
  a2note=""
  for t in trigger skip; do
    if [[ -f "$root/evals/$name/$t/prompt.md" ]]; then
      problem="$(case_problem "evals/$name/$t" "$name")"
      [[ -z "$problem" ]] || hard="$hard$problem"$'\n'
    fi
  done
  good_runs "evals/$name/trigger/history.jsonl" trigger "$sd" "evals/$name/trigger" ":(exclude)evals/$name/trigger/history.jsonl" "evals/$name/skip" ":(exclude)evals/$name/skip/history.jsonl"
  trigger_good="$good"
  a2note="trigger: $note"
  good_runs "evals/$name/skip/history.jsonl" trigger "$sd" "evals/$name/trigger" ":(exclude)evals/$name/trigger/history.jsonl" "evals/$name/skip" ":(exclude)evals/$name/skip/history.jsonl"
  a2note="$a2note; skip: $note"
  for s in $trigger_good; do
    grep -qx "$s" <<<"$good" && a2ok=1
  done

  [[ -z "$hard" ]] || while IFS= read -r line; do [[ -z "$line" ]] || fail "$name" "$line"; done <<<"$hard"
  if ((a1ok || a2ok)); then continue; fi
  if [[ -z "$cases" ]]; then
    fail "$name" "changed in$unexempt with no test. Add evals/$name/change-<slug>/ and run skill-test.sh change, or for a compression or description change run skill-test.sh triggers ($a2note), or give each such commit the trailer Skill-test: exempt (rename) or (docs), or (no trigger) for a skill that only the user can invoke and no index lists"
  else
    while IFS= read -r line; do [[ -z "$line" ]] || fail "$name" "$line"; done <<<"$cases_failed"
  fi
done <<<"$(cut -f1 "$pairs.uniq" | awk '!seen[$0]++')"

if [[ -n "$failures" ]]; then
  printf '%s' "$failures"
  exit 1
fi
exit 0
