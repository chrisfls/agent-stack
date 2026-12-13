#!/usr/bin/env bash
# Run the cheap skill tests of one plugin with `claude plugin eval`, on a small model at low effort,
# graded by code graders only, and report them in a pull request comment.
#
# Usage:
#   skill-test.sh triggers [--root DIR] [--model haiku] [--effort low] [--runs 3] [--skill NAME] [--ref REF]
#                          [--jobs 1]
#   skill-test.sh change CASE_DIR --mode feature|improvement [--root DIR] [--model haiku] [--effort low]
#                         [--runs 6] [--ref REF] [--jobs 1]
#   skill-test.sh new SKILL SLUG [--root DIR]
#   skill-test.sh comment [PR] [--range RANGE] [--print] [--root DIR]
#
# triggers: runs evals/<skill>/trigger and evals/<skill>/skip for every skill (or --skill), and prints
#   skill, test and passes/runs. Exit 1 when a positive test passes under 2/3 of its runs, or a skip test
#   triggers in more than 1/3. A trigger or skip folder holds only prompt.md, a typical user request. The
#   script writes the grader in the temporary copy: a hidden skill triggers when the agent reads its
#   SKILL.md, a listed skill when the agent calls the Skill tool for it. A plain prompt runs with at most 6
#   turns and with Read, Glob, Grep and Skill only, never Bash, because a small model wastes its turns on
#   `git status` in the sandbox, where git is broken.
# change: runs one case, evals/<skill>/<UTC timestamp>-<slug>, with the timestamp as YYYYMMDDTHHMMSSZ, which
#   holds prompt.md and graders/*.md. A folder named by its slug alone is refused. It appends a line to
#   the case's history.jsonl. Exit 1 when the mode's rule fails:
#   - feature: the head passes at least 4 of 6 runs.
#   - improvement: the head passes at least 5 of 6, and no fewer than the latest earlier run of the
#     case with the same model and effort. With no such run, the case is new and the feature rule
#     applies. A second run on the same commit is a rerun: the better of the two counts, and a third
#     is refused.
# new: creates evals/<SKILL>/<UTC timestamp now>-<SLUG>/ with a stub prompt.md and graders/stub.md. A case
#   that still holds a stub is refused, so write both before the run.
# Repository skills: new and change also take a skill of .agents/skills/<SKILL>/, which the plugin does not
#   ship. For such a case, change copies every repository skill into the temporary copy's skills/, so that
#   the run loads them as skills of the plugin, beside its own. A name both places use is refused.
# comment: builds the comment for every case that the range added or changed, trigger and skip cases
#   included when their history.jsonl changed, from the committed history.jsonl files. With PR, the range
#   is origin/<base>..HEAD of that pull request, HEAD must be its pushed head, and the comment is posted
#   with `gh pr comment`, or replaces the earlier skill-test comment of the same author. --print, or no
#   PR, prints it instead. Without PR, --range is needed.
#
# triggers and change print, on standard output, the Markdown comment for the cases they ran: a hidden
# "<!-- skill-test -->" marker, a headline, a table with one row per case and a per-run details section.
# check-skill-tests.sh reads that table, so keep its columns: status, skill, case, mode, result, needed,
# before. The status is ✅ for a pass, ⚠️ for a pass below the previous run, and ❌ for a result under
# the needed passes, or an improvement below its previous run, which makes the headline "❌ fail".
#
# --jobs runs that many agent runs at once (1 to 8), which share one rate limit.
# --root defaults to the plugin root above CASE_DIR (change) or the current folder (the rest). --ref is
# written to the history, default the current branch. Exit 2 means the call or a case is wrong.
#
# Everything runs through `claude plugin eval --no-publish`, with no baseline arm and no model judge,
# in a temporary copy of the plugin without its vendor/ folder and without the dependencies of its manifest,
# so a layer loads only its own plugin. A plugin whose dependency is missing does not load at all.
# Results go to <root>/evals/results/, which Git ignores. A test needs no Git in the sandbox.
#
# Needs claude, jq, git and rsync, and gh for comment. Environment variables it reads: TMPDIR, where the
# temporary copy goes (default /tmp). It sets CLAUDE_CODE_EFFORT_LEVEL for the run; its value is the
# --effort option. gh reads its own settings, such as GH_TOKEN.
set -euo pipefail

die() { echo "skill-test: $*" >&2; exit 2; }

mode_cmd="${1:-}"
[[ "$mode_cmd" =~ ^(triggers|change|new|comment)$ ]] || die "usage: skill-test.sh triggers|change|new|comment ... (see the top of this script)"
shift
case_dir="" root="" model="haiku" effort="low" runs="" skill="" ref="" mode="" jobs=1 range="" print_only=false
declare -a args=()
while (($#)); do
  case "$1" in
    --range) range="$2"; shift 2 ;;
    --print) print_only=true; shift ;;
    --root) root="$2"; shift 2 ;;
    --model) model="$2"; shift 2 ;;
    --effort) effort="$2"; shift 2 ;;
    --runs) runs="$2"; shift 2 ;;
    --skill) skill="$2"; shift 2 ;;
    --ref) ref="$2"; shift 2 ;;
    --mode) mode="$2"; shift 2 ;;
    --jobs) jobs="$2"; shift 2 ;;
    -*) die "unknown option $1" ;;
    *) args+=("$1"); shift ;;
  esac
done

if [[ "$mode_cmd" == change ]]; then
  ((${#args[@]} == 1)) || die "change takes one CASE_DIR"
  case_dir="${args[0]}"
  [[ -d "$case_dir" ]] || die "change needs a CASE_DIR that exists"
  [[ "$mode" == feature || "$mode" == improvement ]] || die "change needs --mode feature|improvement"
  case_dir="$(cd "$case_dir" && pwd)"
  runs="${runs:-6}"
  [[ -n "$root" ]] || root="$(cd "$case_dir/../../.." && pwd)"
elif [[ "$mode_cmd" == triggers ]]; then
  ((${#args[@]} == 0)) && [[ -z "$mode" ]] || die "triggers takes no CASE_DIR or --mode"
  runs="${runs:-3}"
  [[ -n "$root" ]] || root="."
else
  runs="${runs:-1}"
  [[ -n "$root" ]] || root="."
fi
root="$(cd "$root" && pwd)"
[[ "$runs" =~ ^[1-9][0-9]*$ ]] || die "--runs must be a positive number"
[[ "$jobs" =~ ^[1-8]$ ]] || die "--jobs must be 1 to 8"
[[ -f "$root/.claude-plugin/plugin.json" ]] || die "$root is not a plugin root"
plugin="$(jq -r .name "$root/.claude-plugin/plugin.json")"

source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/skill-test-rules.sh"

if [[ "$mode_cmd" == change ]]; then
  change_case_name_ok "$(basename "$case_dir")" ||
    die "a change case folder is named <UTC timestamp>-<slug>, such as 20261212T193000Z-wait-between-rounds; create one with skill-test.sh new"
  [[ -f "$case_dir/prompt.md" ]] || die "$case_dir has no prompt.md"
  ! prompt_is_stub "$case_dir/prompt.md" || die "$case_dir/prompt.md is still the stub of skill-test.sh new; write the request"
fi

# One case's row, from its history.jsonl: status, skill, case, mode, result, needed, before, head commit,
# model, effort, tab-separated. The latest line is the head run, the best line of its commit counts, and
# "before" is the latest line of another commit with the same model and effort.
case_row() { # case dir relative to root
  local rel="$1" s t shown
  s="$(basename "$(dirname "$rel")")"
  t="$(basename "$rel")"
  shown="$t"
  [[ "$t" == trigger || "$t" == skip ]] || shown="$(case_slug "$t")"
  [[ -s "$root/$rel/history.jsonl" ]] || die "$rel has no run in its history.jsonl"
  jq -rs --arg s "$s" --arg t "$t" --arg shown "$shown" '
    last as $l
    | [.[] | select(.model == $l.model and .effort == $l.effort)] as $same
    | ([$same[] | select(.sha == $l.sha)] | max_by(.passes / .runs)) as $h
    | ([$same[] | select(.sha != $l.sha)] | last) as $b
    | (if $t == "trigger" or $t == "skip" then "regression" else $l.mode end) as $mode
    | (if $mode == "improvement" and $b != null then ((5 * $h.runs + 5) / 6 | floor) else ((2 * $h.runs + 2) / 3 | floor) end) as $need
    | ($b != null and ($h.passes * $b.runs < $b.passes * $h.runs)) as $dropped
    | (if $h.passes < $need or ($mode == "improvement" and $dropped) then "❌" elif $dropped then "⚠️" else "✅" end) as $status
    | [$status, $s, $shown, $mode, "\($h.passes)/\($h.runs)", "\($need)/\($h.runs)",
       (if $b == null then "—" else "\($b.passes)/\($b.runs)" end), $h.sha, $l.model, $l.effort] | @tsv
  ' "$root/$rel/history.jsonl"
}

# The newest local result of a case at a commit, for the run details: evals/results/<run>/result.json.
case_result() { # case dir relative to root, commit
  local d i
  local -a dirs=("$root"/evals/results/*/)
  for ((i = ${#dirs[@]} - 1; i >= 0; i--)); do # newest first: the folders are named by time
    d="${dirs[i]%/}"
    [[ -f "$d/result.json" && "$(cat "$d/commit" 2>/dev/null)" == "$2" ]] || continue
    jq -e --arg d "$1" 'any(.cases[]; .dir == $d)' "$d/result.json" >/dev/null 2>&1 && { echo "$d/result.json"; return; }
  done
}

# render_comment CASE_DIR...: the Markdown comment for the cases, relative to root.
render_comment() {
  local rel rows="" row status s shown m result need before sha mdl eff res headline=pass runs_of=""
  for rel in "$@"; do
    row="$(case_row "$rel")"
    rows="$rows$rel"$'\t'"$row"$'\n'
  done
  grep -q $'\t❌\t' <<<"$rows" && headline=fail
  printf '<!-- skill-test -->\n'
  if [[ "$headline" == pass ]]; then printf '## 🧪 Skill tests: ✅ pass\n\n'; else printf '## 🧪 Skill tests: ❌ fail\n\n'; fi
  printf '| | Skill | Case | Mode | Result | Needed | Before |\n|---|---|---|---|---|---|---|\n'
  while IFS=$'\t' read -r rel status s shown m result need before sha mdl eff; do
    [[ -n "$rel" ]] || continue
    printf '| %s | %s | %s | %s | %s | %s | %s |\n' "$status" "$s" "$shown" "$m" "$result" "$need" "$before"
    grep -qxF "$mdl · $eff effort" <<<"$runs_of" || runs_of="$runs_of$mdl · $eff effort"$'\n'
  done <<<"$rows"
  printf '\n%s · %s\n' "$(awk 'NF { printf "%s%s", (n++ ? ", " : ""), toupper(substr($0, 1, 1)) substr($0, 2) }' <<<"$runs_of")" \
    "$(date -u '+%Y-%m-%d %H:%M UTC')"
  printf '<details><summary>Run details</summary>\n\n'
  while IFS=$'\t' read -r rel status s shown m result need before sha mdl eff; do
    [[ -n "$rel" ]] || continue
    printf '%s · %s at %s, %s\n\n' "$s" "$shown" "$sha" "$result"
    res="$(case_result "$rel" "$sha")"
    if [[ -z "$res" ]]; then
      printf -- '- No local result of this run.\n\n'
      continue
    fi
    jq -r --arg d "$rel" '
      [.cases[] | select(.dir == $d) | .arms.with[]] | to_entries[] |
      "- Run \(.key + 1): \(if .value.passed == true and .value.error == null then "✅" else "❌" end) " +
      ([(.value.graders // [])[] | "\(.name): \(.explanation // "")"] + (if .value.error then ["error: \(.value.error)"] else [] end)
       | join("; ") | gsub("[\r\n]+"; " ") | gsub("<"; "&lt;") | .[0:300])
    ' "$res"
    printf '\n'
  done <<<"$rows"
  printf '</details>\n'
}

if [[ "$mode_cmd" == new ]]; then
  ((${#args[@]} == 2)) || die "usage: skill-test.sh new SKILL SLUG"
  skill="${args[0]}" slug="${args[1]}"
  [[ "$slug" =~ ^[a-z0-9]+(-[a-z0-9]+)*$ ]] || die "a slug is lowercase words joined by hyphens, such as wait-between-rounds"
  [[ -n "$(find "$root/skills" -path "*/$skill/SKILL.md" 2>/dev/null | head -1)" || -f "$root/.agents/skills/$skill/SKILL.md" ]] ||
    die "no skill named $skill under $root/skills or $root/.agents/skills"
  for d in "$root/evals/$skill"/*/; do
    [[ -d "$d" ]] || continue
    n="$(basename "$d")"
    ! change_case_name_ok "$n" || [[ "$(case_slug "$n")" != "$slug" ]] || die "evals/$skill/$n already uses the slug $slug"
  done
  dir="$root/evals/$skill/$(date -u +%Y%m%dT%H%M%SZ)-$slug"
  mkdir -p "$dir/graders"
  printf '%s: write a typical user request that never names the skill.\n' "$SKILL_TEST_STUB" >"$dir/prompt.md"
  printf -- '---\ntype: tool_used\ntool: Read\ninput_match: "TODO"\nmin: 1\n---\n%s: write a code grader for what the change makes the agent do: regex, tool_used, tool_order or file_exists.\n' \
    "$SKILL_TEST_STUB" >"$dir/graders/stub.md"
  echo "${dir#"$root"/}"
  exit 0
fi

if [[ "$mode_cmd" == comment ]]; then
  ((${#args[@]} <= 1)) || die "usage: skill-test.sh comment [PR] [--range RANGE] [--print]"
  pr="${args[0]:-}"
  g() { git -C "$root" "$@"; }
  [[ "$(cd "$(g rev-parse --show-toplevel)" && pwd -P)" == "$(cd "$root" && pwd -P)" ]] || die "$root is not the top level of its repository"
  if [[ -n "$pr" ]]; then
    [[ "$pr" =~ ^[1-9][0-9]*$ ]] || die "PR is a pull request number"
    read -r base_ref head_oid < <(cd "$root" && gh pr view "$pr" --json baseRefName,headRefOid -q '.baseRefName + " " + .headRefOid') ||
      die "gh could not read pull request $pr"
    [[ "$(g rev-parse HEAD)" == "$head_oid" ]] || die "HEAD is not the head of pull request $pr; push it, or check it out, first"
    [[ -n "$range" ]] || range="origin/$base_ref..HEAD"
  else
    [[ -n "$range" ]] || die "comment needs a PR number or --range"
    print_only=true
  fi
  [[ "$range" == *..* ]] || die "--range is a Git range such as origin/master..HEAD"
  [[ -z "$(g status --porcelain -- 'evals/*/*/history.jsonl')" ]] || die "commit every history.jsonl first: the comment must match the committed history"
  start="${range%%..*}" end="${range#*..}"
  base="$(g merge-base "$start" "${end:-HEAD}")" || die "no merge base for $range"
  cases=""
  while IFS= read -r f; do
    [[ "$f" =~ ^evals/([^/]+)/([^/]+)/ ]] || continue
    s="${BASH_REMATCH[1]}" t="${BASH_REMATCH[2]}"
    [[ "$s" != results ]] || continue
    if [[ "$t" == trigger || "$t" == skip ]]; then [[ "$f" == */history.jsonl ]] || continue; fi
    grep -qxF "evals/$s/$t" <<<"$cases" || cases="${cases}evals/$s/$t"$'\n'
  done < <(g diff --name-only --no-renames --diff-filter=AM "$base" "${end:-HEAD}" -- evals)
  [[ -n "$cases" ]] || die "no skill test case changed in $range"
  body="$(mktemp "${TMPDIR:-/tmp}/skill-test-comment.XXXXXX")"
  trap 'rm -f "$body"' EXIT
  # shellcheck disable=SC2086 # case folders have no spaces
  render_comment $cases >"$body"
  if [[ "$print_only" == true ]]; then cat "$body"; exit 0; fi
  cd "$root"
  me="$(gh api user --jq .login)" || die "gh could not read the signed-in user"
  id="$(gh api --paginate "repos/{owner}/{repo}/issues/$pr/comments" |
    jq -rs --arg me "$me" '[add[] | select(.user.login == $me and (.body | startswith("<!-- skill-test -->")))] | last | .id // empty')"
  if [[ -n "$id" ]]; then
    gh api -X PATCH "repos/{owner}/{repo}/issues/comments/$id" -F "body=@$body" --jq .html_url
  else
    gh pr comment "$pr" --body-file "$body"
  fi
  exit 0
fi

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
printf '%s\n' "$sha" >"$out/commit" # links the run details of a comment to this run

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
  declare -a ran=()
  printf '%-28s %-8s %s\n' skill test passes/runs >&2
  for row in "${rows[@]}"; do
    read -r s t <<<"$row"
    read -r p n c < <(case_stat "evals/$s/$t")
    total="$(jq -n "$total + $c")"
    append_history "$root/evals/$s/$t" "$p" "$n" "$c" trigger
    verdict=ok
    if ((p * 3 < n * 2)); then verdict=FAIL; status=1; fi
    printf '%-28s %-8s %s/%s %s\n' "$s" "$t" "$p" "$n" "$verdict" >&2
    ran+=("evals/$s/$t")
  done
  printf 'model %s, effort %s, commit %s, cost $%.3f\n\n' "$model" "$effort" "$sha" "$total" >&2
  render_comment "${ran[@]}"
  exit "$status"
fi

# change
s="$(basename "$(dirname "$case_dir")")"
if [[ -z "$(find "$root/skills" -path "*/$s/SKILL.md" 2>/dev/null | head -1)" && -f "$root/.agents/skills/$s/SKILL.md" ]]; then
  # A repository skill: the plugin loads only skills/, so stage every repository skill there.
  for d in "$root"/.agents/skills/*/; do
    [[ -f "$d/SKILL.md" ]] || continue
    n="$(basename "$d")"
    [[ -z "$(find "$work/plugin/skills" -path "*/$n/SKILL.md" | head -1)" ]] || die "the plugin already has a skill named $n"
    rsync -a "$d" "$work/plugin/skills/$n/"
  done
fi
slug="$(basename "$case_dir")"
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
printf 'skill-test: %s %s, head %s: %s, %s, cost $%.2f\n\n' "$s" "$slug" "$sha" "$head_note" "$verdict" "$c" >&2
render_comment "evals/$s/$slug"
[[ "$ok" == true ]]
