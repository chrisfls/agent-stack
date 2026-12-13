#!/usr/bin/env bash
# Check that every skill changed in a commit range has its test recorded, as the skill-tests repository
# skill says. A skill is a folder under skills/ that holds a SKILL.md, nested ones included. It counts as
# changed when a commit in the range touches a file in it, its references too.
#
# Usage: check-skill-tests.sh RANGE [--root DIR] [--pr-comments FILE]
#   RANGE            a Git range such as origin/master..HEAD. Its end is the commit under check.
#   --root DIR       the top level of the repository, with skills/ and evals/ folders; default the current
#                    folder
#   --pr-comments F  the comments of the pull request, as JSON from
#                    `gh api --paginate repos/OWNER/REPO/issues/NUMBER/comments`: one array, or several
#                    one after another. The latest comment that starts with "<!-- skill-test -->", by update
#                    time, must hold a row for each case that a changed skill passes by.
#
# A changed skill passes when either:
#   - every commit that changed it carries the trailer "Skill-test: exempt (rename)" or "(docs)", or
#     "Skill-test: exempt (no trigger)", which counts only for a skill that no model can invoke and that
#     joins no index: "disable-model-invocation: true" and no "metadata.index" in its frontmatter, and no
#     row in vendor/index.tsv, as of the end of the range, or
#   - the range adds, changes or gives a new history line to a change case evals/<skill>/<timestamp>-<slug>/,
#     with the UTC timestamp as YYYYMMDDTHHMMSSZ, whose
#     committed history.jsonl records a run that meets its mode's rule, or the committed history.jsonl
#     files of the skill's trigger and skip cases record a passing triggers run, for a compression or
#     description change.
# A run counts when its commit is in the range and neither the skill nor the case changed after it. With
# --pr-comments, each case it passes by also needs its row in the skill-test comment, written by
# skill-test.sh, with a status that is not ❌ and a result that a counting run of its history.jsonl records.
# A case prompt must not name the skill or still be a stub, a grader must not be model-judged, and a change
# case folder named by its slug alone is refused.
#
# This checks structure and consistency only. It cannot prove that a run happened: a history line is text.
# A skill that no longer exists at the end of the range, and a file under skills/ outside any skill, are skipped.
# Prints one line per problem and exits 1 when there is any, 0 when none, 2 when the call is wrong.
# Quiet when no skill changed. Needs git and jq. Environment variables it reads: TMPDIR, where its
# temporary folder goes (default /tmp).
set -uo pipefail

die() { echo "check-skill-tests: $*" >&2; exit 2; }

range="" root="." pr_comments=""
while (($#)); do
  case "$1" in
    --root) (($# >= 2)) || die "--root needs a folder"; root="$2"; shift 2 ;;
    --pr-comments) (($# >= 2)) || die "--pr-comments needs a file"; pr_comments="$2"; shift 2 ;;
    -*) die "unknown option $1" ;;
    *) [[ -z "$range" ]] || die "one RANGE only"; range="$1"; shift ;;
  esac
done
[[ "$range" == *..* ]] || die "usage: check-skill-tests.sh RANGE [--root DIR] [--pr-comments FILE], with RANGE such as origin/master..HEAD"
[[ -z "$pr_comments" || -f "$pr_comments" ]] || die "$pr_comments is not a file"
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
# run that counts, one per line, and good_pn to its passes/runs. KIND is trigger, for a trigger or skip run, or change, for a change run.
# A trigger run passes at 2 of 3 of its runs, a feature run at 2 of 3, an improvement run at 5 of 6.
# Sets note to why the latest line does not count.
good_runs() {
  local hist="$1" kind="$2" lines sha p n mode num den
  shift 2
  good="" good_pn=""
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
    good_pn="$good_pn$p/$n"$'\n'
    note="a run counts"
  done <<<"$lines"
}

# case_problem CASEDIR NAME: prints what is wrong with a test case at the end of the range, or nothing.
case_problem() {
  local dir="$1" name="$2" out="$tmp/case-$RANDOM"
  mkdir -p "$out"
  g archive "$end" "$dir" 2>/dev/null | tar -x -C "$out" 2>/dev/null
  [[ -f "$out/$dir/prompt.md" ]] || { echo "$dir has no prompt.md"; return; }
  if prompt_is_stub "$out/$dir/prompt.md"; then echo "$dir/prompt.md is still the stub of skill-test.sh new; write the request"; fi
  if prompt_names_skill "$out/$dir/prompt.md" "$name"; then echo "$dir/prompt.md names the skill; write a typical request"; fi
  if [[ "$dir" != */trigger && "$dir" != */skip ]]; then
    grader_problem "$out/$dir" | sed "s#$out/##g"
  fi
}

rows="" have_comment=0
if [[ -n "$pr_comments" ]]; then
  # The latest skill-test comment, by update time. The comments are only data: jq reads them, nothing runs them.
  comment="$(jq -rs '
    [.[] | if type == "array" then .[] else . end | select(type == "object" and (.body // "" | startswith("<!-- skill-test -->")))]
    | sort_by(.updated_at // .created_at // "") | last | .body // empty' "$pr_comments")" || die "$pr_comments is not the JSON of the pull request comments"
  if [[ -n "$comment" ]]; then
    have_comment=1
    # One line per row of its table: status|skill|case|result.
    rows="$(tr -d '\r' <<<"$comment" | awk -F'|' '
      NF >= 9 {
        for (i = 2; i <= 8; i++) { gsub(/^[ \t]+|[ \t]+$/, "", $i) }
        if ($2 ~ /^(✅|⚠️|❌)$/) print $2 "|" $3 "|" $4 "|" $6
      }')"
  fi
fi

# comment_problem SKILL CASE: prints what is wrong with the case's row in the skill-test comment. CASE is
# trigger, skip or the slug of a change case. Reads good_pn, the passes/runs of the case's counting runs.
comment_problem() {
  local name="$1" shown="$2" st s c r
  ((have_comment)) || { echo "the pull request has no skill-test comment; post one with skill-test.sh comment <PR>"; return; }
  while IFS='|' read -r st s c r; do
    [[ "$s" == "$name" && "$c" == "$shown" ]] || continue
    [[ "$st" != ❌ ]] || { echo "the skill-test comment fails $shown at $r"; return; }
    grep -qxF "$r" <<<"$good_pn" || { echo "the skill-test comment shows $r for $shown, which no counting run in its history.jsonl records; post it again with skill-test.sh comment <PR>"; return; }
    return
  done <<<"$rows"
  echo "the skill-test comment has no row for $shown; post it again with skill-test.sh comment <PR>"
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
  # Every folder of evals/<skill>/ but trigger and skip is a change case.
  cases=""
  while IFS= read -r -d '' f; do
    slug="${f#evals/$name/}"
    [[ "$slug" == */* ]] || continue
    slug="${slug%%/*}"
    [[ "$slug" != trigger && "$slug" != skip ]] || continue
    grep -qx "$slug" <<<"$cases" || cases="$cases$slug"$'\n'
  done < <(g diff --name-only --no-renames --diff-filter=AM -z "$base" "$end" -- "evals/$name")

  for slug in $cases; do
    cdir="evals/$name/$slug"
    if ! change_case_name_ok "$slug"; then
      hard="$hard$cdir is a change case without its UTC timestamp; name it <YYYYMMDDTHHMMSSZ>-<slug>, as skill-test.sh new does"$'\n'
      continue
    fi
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
    if [[ -n "$pr_comments" ]]; then
      problem="$(comment_problem "$name" "$(case_slug "$slug")")"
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
    if g cat-file -e "$end:evals/$name/$t/prompt.md" 2>/dev/null; then
      problem="$(case_problem "evals/$name/$t" "$name")"
      [[ -z "$problem" ]] || hard="$hard$problem"$'\n'
    fi
  done
  good_runs "evals/$name/trigger/history.jsonl" trigger "$sd" "evals/$name/trigger" ":(exclude)evals/$name/trigger/history.jsonl" "evals/$name/skip" ":(exclude)evals/$name/skip/history.jsonl"
  trigger_good="$good" trigger_pn="$good_pn"
  a2note="trigger: $note"
  good_runs "evals/$name/skip/history.jsonl" trigger "$sd" "evals/$name/trigger" ":(exclude)evals/$name/trigger/history.jsonl" "evals/$name/skip" ":(exclude)evals/$name/skip/history.jsonl"
  a2note="$a2note; skip: $note"
  for s in $trigger_good; do
    grep -qx "$s" <<<"$good" && a2ok=1
  done
  if ((a2ok)) && [[ -n "$pr_comments" ]]; then
    problem="$(comment_problem "$name" skip)"
    [[ -n "$problem" ]] || { good_pn="$trigger_pn"; problem="$(comment_problem "$name" trigger)"; }
    if [[ -n "$problem" ]]; then a2ok=0; a2note="$problem"; fi
  fi

  [[ -z "$hard" ]] || while IFS= read -r line; do [[ -z "$line" ]] || fail "$name" "$line"; done <<<"$hard"
  if ((a1ok || a2ok)); then continue; fi
  if [[ -z "$cases" ]]; then
    fail "$name" "changed in$unexempt with no test. Add a case with skill-test.sh new $name <slug> and run skill-test.sh change, or for a compression or description change run skill-test.sh triggers ($a2note), or give each such commit the trailer Skill-test: exempt (rename) or (docs), or (no trigger) for a skill that only the user can invoke and no index lists"
  else
    while IFS= read -r line; do [[ -z "$line" ]] || fail "$name" "$line"; done <<<"$cases_failed"
  fi
done <<<"$(cut -f1 "$pairs.uniq" | awk '!seen[$0]++')"

if [[ -n "$failures" ]]; then
  printf '%s' "$failures"
  exit 1
fi
exit 0
