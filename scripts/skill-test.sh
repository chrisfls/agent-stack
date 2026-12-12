#!/usr/bin/env bash
# Run the cheap skill tests of one plugin with `claude plugin eval`, on a small model at low effort,
# graded by code graders only.
#
# Usage:
#   skill-test.sh triggers [--root DIR] [--model haiku] [--effort low] [--runs 3] [--skill NAME] [--ref REF]
#                          [--jobs 1]
#   skill-test.sh change CASE_DIR --mode feature|improvement [--root DIR] [--model haiku] [--effort low]
#                         [--runs 6] [--ref REF] [--jobs 1]
#
# triggers: runs evals/<skill>/trigger and evals/<skill>/skip for every skill (or --skill), and prints
#   skill, test and passes/runs. Exit 1 when a positive test passes under 2/3 of its runs, or a skip test
#   triggers in more than 1/3. A trigger or skip folder holds only prompt.md, a typical user request. The
#   script writes the grader in the temporary copy: a hidden skill triggers when the agent reads its
#   SKILL.md, a listed skill when the agent calls the Skill tool for it. A plain prompt runs with at most 6
#   turns and with Read, Glob, Grep and Skill only, never Bash, because a small model wastes its turns on
#   `git status` in the sandbox, where git is broken.
# change: runs one case, evals/<skill>/change-<slug>, which holds prompt.md and graders/*.md. It appends a
#   line to the case's history.jsonl, and prints the block for a pull request body or commit message.
#   Exit 1 when the mode's rule fails:
#   - feature: the head passes at least 4 of 6 runs.
#   - improvement: the head passes at least 5 of 6, and no fewer than the latest earlier run of the
#     case with the same model and effort. With no such run, the case is new and the feature rule
#     applies. A second run on the same commit is a rerun: the better of the two counts, and a third
#     is refused.
#
# --jobs runs that many agent runs at once (1 to 8), which share one rate limit.
# --root defaults to the plugin root above CASE_DIR (change) or the current folder (triggers). --ref is
# written to the history, default the current branch. Exit 2 means the call or a case is wrong.
#
# Everything runs through `claude plugin eval --no-publish`, with no baseline arm and no model judge,
# in a temporary copy of the plugin without its vendor/ folder and without the dependencies of its manifest,
# so a layer loads only its own plugin. A plugin whose dependency is missing does not load at all.
# Results go to <root>/evals/results/, which Git ignores. A test needs no Git in the sandbox.
#
# Needs claude, jq, git and rsync. Environment variables it reads: TMPDIR, where the temporary copy goes
# (default /tmp). It sets CLAUDE_CODE_EFFORT_LEVEL for the run; its value is the --effort option.
set -euo pipefail

die() { echo "skill-test: $*" >&2; exit 2; }

mode_cmd="${1:-}"
[[ "$mode_cmd" == triggers || "$mode_cmd" == change ]] || die "usage: skill-test.sh triggers|change ... (see the top of this script)"
shift
case_dir="" root="" model="haiku" effort="low" runs="" skill="" ref="" mode="" jobs=1
while (($#)); do
  case "$1" in
    --root) root="$2"; shift 2 ;;
    --model) model="$2"; shift 2 ;;
    --effort) effort="$2"; shift 2 ;;
    --runs) runs="$2"; shift 2 ;;
    --skill) skill="$2"; shift 2 ;;
    --ref) ref="$2"; shift 2 ;;
    --mode) mode="$2"; shift 2 ;;
    --jobs) jobs="$2"; shift 2 ;;
    -*) die "unknown option $1" ;;
    *) [[ -z "$case_dir" ]] || die "one CASE_DIR only"; case_dir="$1"; shift ;;
  esac
done

if [[ "$mode_cmd" == change ]]; then
  [[ -d "$case_dir" ]] || die "change needs a CASE_DIR that exists"
  [[ "$mode" == feature || "$mode" == improvement ]] || die "change needs --mode feature|improvement"
  case_dir="$(cd "$case_dir" && pwd)"
  runs="${runs:-6}"
  [[ -n "$root" ]] || root="$(cd "$case_dir/../../.." && pwd)"
else
  [[ -z "$case_dir" && -z "$mode" ]] || die "triggers takes no CASE_DIR or --mode"
  runs="${runs:-3}"
  [[ -n "$root" ]] || root="."
fi
root="$(cd "$root" && pwd)"
[[ "$runs" =~ ^[1-9][0-9]*$ ]] || die "--runs must be a positive number"
[[ "$jobs" =~ ^[1-8]$ ]] || die "--jobs must be 1 to 8"
[[ -f "$root/.claude-plugin/plugin.json" ]] || die "$root is not a plugin root"
plugin="$(jq -r .name "$root/.claude-plugin/plugin.json")"

source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/skill-test-rules.sh"

check_graders() { # case-dir: code graders only, each with a type
  local problem
  problem="$(grader_problem "$1")" || die "$problem"
}

# The tests share one plugin copy in a temporary folder, with only the cases to run under evals/.
work="$(mktemp -d "${TMPDIR:-/tmp}/skill-test.XXXXXX")"
trap 'rm -rf "$work"' EXIT
rsync -a --exclude .git --exclude node_modules --exclude /vendor --exclude /evals "$root/" "$work/plugin/"
# A plugin that declares a dependency does not load without it, and a layer is tested alone.
jq 'del(.dependencies)' "$work/plugin/.claude-plugin/plugin.json" >"$work/manifest.json"
mv "$work/manifest.json" "$work/plugin/.claude-plugin/plugin.json"

stage_case() { # source-dir skill test-name -> evals/<skill>/<test> in the copy
  local dest="$work/plugin/evals/$2/$3"
  mkdir -p "$dest"
  rsync -a --exclude history.jsonl "$1/" "$dest/"
  printf '%s\n' "$dest"
}

write_trigger_grader() { # staged-dir skill expect(present|absent)
  local file hidden=false min max
  file="$(find "$root/skills" -path "*/$2/SKILL.md" | head -1)"
  [[ -n "$file" ]] || die "no skill named $2 under $root/skills"
  awk '/^---$/ { n++; next } n == 1 && /^disable-model-invocation:[[:space:]]*true/ { f = 1 } END { exit !f }' "$file" && hidden=true
  if [[ "$3" == present ]]; then min=1; max=""; else min=0; max="max: 0"; fi
  mkdir -p "$1/graders"
  {
    echo "---"
    echo "type: tool_used"
    if [[ "$hidden" == true ]]; then
      echo "tool: Read"
      echo "input_match: \"/$2/SKILL\\\\.md\""
    else
      echo "tool: Skill"
      echo "input_match: \"$plugin:$2([^A-Za-z0-9_-]|\$)\""
    fi
    echo "min: $min"
    [[ -z "$max" ]] || echo "$max"
    echo "---"
    echo "Skill $2 is $([[ "$3" == present ]] && echo loaded || echo not loaded)."
  } >"$1/graders/skill-loaded.md"
  if ! grep -q '^---' "$1/prompt.md"; then # a plain prompt gets the cheap defaults
    { printf -- '---\nmax_turns: 6\nallowed_tools: [Read, Glob, Grep, Skill]\ndisallowed_tools: [Bash]\n---\n'; cat "$1/prompt.md"; } >"$1/prompt.md.new"
    mv "$1/prompt.md.new" "$1/prompt.md"
  fi
}

# Plugin commit under test. A tree that differs from it, apart from history and results, is "+dirty".
sha="$(git -C "$root" rev-parse --short HEAD 2>/dev/null || echo none)"
if [[ -n "$(git -C "$root" status --porcelain -- . ':(exclude,glob)evals/**/history.jsonl' ':(exclude)evals/results' 2>/dev/null)" ]]; then
  sha="$sha+dirty"
  echo "skill-test: the tree has uncommitted changes, so the commit is recorded as $sha" >&2
fi
[[ -n "$ref" ]] || ref="$(git -C "$root" rev-parse --abbrev-ref HEAD 2>/dev/null || echo none)"
stamp="$(date -u +%Y-%m-%dT%H-%M-%SZ)"
date_now="$(date -u +%Y-%m-%d)"
out="$root/evals/results/$stamp-$mode_cmd"
mkdir -p "$out"

run_eval() { # -> $out/result.json
  CLAUDE_CODE_EFFORT_LEVEL="$effort" claude plugin eval "$work/plugin" \
    --model "$model" --runs "$runs" --concurrency "$jobs" --ablation none --no-publish --trust-plugin --threshold 0 \
    --allow-tools Bash Edit Write --disallow-tools Agent Task WebFetch WebSearch \
    --output-dir "$out/raw" --report "$out/report.html" --json "$out/result.json" >&2 || true
  [[ -f "$out/result.json" ]] || die "claude plugin eval wrote no result; see above"
}

case_stat() { # dir -> "passes runs cost"
  jq -r --arg d "$1" '[.cases[] | select(.dir == $d) | .arms.with[]] |
    "\(map(select(.passed == true and .error == null)) | length) \(length) \(map(.costUsd + (.judgeCostUsd // 0)) | add // 0)"' "$out/result.json"
}

append_history() { # case-dir passes runs cost mode
  jq -nc --arg date "$date_now" --arg sha "$sha" --arg model "$model" --arg effort "$effort" \
    --argjson passes "$2" --argjson runs "$3" --argjson cost "$4" --arg ref "$ref" --arg mode "$5" \
    '{date: $date, sha: $sha, model: $model, effort: $effort, passes: $passes, runs: $runs, cost: $cost, ref: $ref, mode: $mode}' \
    >>"$1/history.jsonl"
}

if [[ "$mode_cmd" == triggers ]]; then
  declare -a rows=()
  for tdir in "$root"/evals/*/trigger "$root"/evals/*/skip; do
    [[ -f "$tdir/prompt.md" ]] || continue
    s="$(basename "$(dirname "$tdir")")"
    [[ -z "$skill" || "$skill" == "$s" ]] || continue
    ! prompt_names_skill "$tdir/prompt.md" "$s" || die "$tdir/prompt.md names the skill; write a typical request"
    staged="$(stage_case "$tdir" "$s" "$(basename "$tdir")")"
    if [[ "$(basename "$tdir")" == trigger ]]; then write_trigger_grader "$staged" "$s" present; else write_trigger_grader "$staged" "$s" absent; fi
    check_graders "$staged"
    rows+=("$s $(basename "$tdir")")
  done
  ((${#rows[@]})) || die "no trigger or skip case under $root/evals${skill:+ for $skill}"
  run_eval
  status=0 total=0
  printf '%-28s %-8s %s\n' skill test passes/runs
  for row in "${rows[@]}"; do
    read -r s t <<<"$row"
    read -r p n c < <(case_stat "evals/$s/$t")
    total="$(jq -n "$total + $c")"
    append_history "$root/evals/$s/$t" "$p" "$n" "$c" trigger
    verdict=ok
    if ((p * 3 < n * 2)); then verdict=FAIL; status=1; fi
    printf '%-28s %-8s %s/%s %s\n' "$s" "$t" "$p" "$n" "$verdict"
  done
  printf 'model %s, effort %s, commit %s, cost $%.3f\n' "$model" "$effort" "$sha" "$total"
  exit "$status"
fi

# change
s="$(basename "$(dirname "$case_dir")")"
slug="$(basename "$case_dir")"
[[ "$slug" == change-* ]] || die "a change case folder is named change-<slug>"
[[ -f "$case_dir/prompt.md" ]] || die "$case_dir has no prompt.md"
! prompt_names_skill "$case_dir/prompt.md" "$s" || die "$case_dir/prompt.md names the skill; write a typical request"
staged="$(stage_case "$case_dir" "$s" "$slug")"
check_graders "$staged"
hist="$case_dir/history.jsonl"
touch "$hist"

# An earlier run of this commit is a rerun. Only a different commit is a baseline.
reruns="$(jq -s --arg sha "$sha" --arg m "$model" --arg e "$effort" \
  '[.[] | select(.sha == $sha and .model == $m and .effort == $e)] | length' "$hist")"
if [[ "$mode" == improvement ]] && ((reruns >= 2)); then
  die "$slug already has two runs of $sha on $model at $effort; change the skill or the case first"
fi

run_eval
read -r p n c < <(case_stat "evals/$s/$slug")
append_history "$case_dir" "$p" "$n" "$c" "$mode"

# Head result: the best run of this commit. Previous: the latest run of another commit.
read -r hp hn < <(jq -rs --arg sha "$sha" --arg m "$model" --arg e "$effort" '
  [.[] | select(.sha == $sha and .model == $m and .effort == $e)] |
  max_by(.passes / .runs) | "\(.passes) \(.runs)"' "$hist")
prev="$(jq -rsc --arg sha "$sha" --arg m "$model" --arg e "$effort" \
  '[.[] | select(.sha != $sha and .model == $m and .effort == $e)] | if length == 0 then "" else last | "\(.passes) \(.runs) \(.date)" end' "$hist")"
best="$(jq -rsc --arg sha "$sha" --arg m "$model" --arg e "$effort" \
  '[.[] | select(.sha != $sha and .model == $m and .effort == $e)] | if length == 0 then "" else max_by(.passes / .runs) | "\(.passes)/\(.runs)" end' "$hist")"

# Needed passes: feature 2/3 of the runs (4 of 6), improvement 5/6 of them, both rounded up.
need_feature=$(((hn * 2 + 2) / 3))
need_improve=$(((hn * 5 + 5) / 6))
ok=true verdict=""
if [[ "$mode" == feature ]]; then
  if ((hp >= need_feature)); then verdict="feature (head >=$need_feature)"; else ok=false; verdict="FAIL feature (head under $need_feature)"; fi
else
  if [[ -z "$prev" ]]; then # no baseline to improve on
    if ((hp >= need_feature)); then verdict="improvement, new case (head >=$need_feature)"; else ok=false; verdict="FAIL improvement, new case (head under $need_feature)"; fi
  elif ((hp < need_improve)); then
    ok=false; verdict="FAIL improvement (head under $need_improve)"
  else
    read -r pp pn _ <<<"$prev"
    if ((hp * pn < pp * hn)); then ok=false; verdict="FAIL improvement (head below previous $pp/$pn)"; fi
  fi
  [[ -n "$verdict" ]] || verdict="improvement (head >=$need_improve, not below previous)"
fi

head_note="$hp/$hn"
((reruns >= 1)) && head_note="$hp/$hn, best of $((reruns + 1)) runs"
printf '<!-- skill-test -->\n'
printf 'skill: %s\ncase: evals/%s/%s\n' "$s" "$s" "$slug"
printf 'model: %s, effort: %s, runs: %s\n' "$model" "$effort" "$runs"
printf 'head %s: %s\n' "$sha" "$head_note"
if [[ -n "$prev" ]]; then
  read -r pp pn pd <<<"$prev"
  printf 'history: previous %s/%s (%s), best %s\n' "$pp" "$pn" "$pd" "$best"
else
  printf 'history: none\n'
fi
printf 'verdict: %s\ncost: $%.2f\n<!-- /skill-test -->\n' "$verdict" "$c"
[[ "$ok" == true ]]
