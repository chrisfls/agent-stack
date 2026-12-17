#!/usr/bin/env bash
# Check that commit subjects and pull request titles are plain sentences, such as "Add a budget for the
# idle context", never Conventional Commits' type and scope, such as "feat(budget): add a budget".
#
# The check fails on:
#   - each commit of HEAD that no remote holds yet, whose subject starts with a Conventional Commits type
#     (build, chore, ci, docs, feat, fix, perf, refactor, revert, style or test), an optional "(scope)"
#     and "!", then ": ". Merge commits are skipped. A pushed commit is left alone, because rewording it
#     would take a force push.
#   - with --pr, the open pull request of the current branch, when its title starts that way. It needs
#     `gh` and the network, and checks nothing when gh fails or finds no open pull request.
#
# Usage: check-subjects.sh [--pr] [repository root]
#
# Prints one line per problem and exits 1 when there is any, 0 otherwise. Reads no environment variables.
set -uo pipefail

pr=0
root=.
for arg in "$@"; do
  case "$arg" in
    --pr) pr=1 ;;
    -*) echo "check-subjects: unknown option $arg" >&2; exit 2 ;;
    *) root="$arg" ;;
  esac
done
g() { git -C "$root" "$@"; }
g rev-parse -q --verify HEAD >/dev/null || exit 0

pattern='^(build|chore|ci|docs|feat|fix|perf|refactor|revert|style|test)(\([^)]*\))?!?: '
problems=0

while IFS=$'\t' read -r hash subject; do
  [[ "$subject" =~ $pattern ]] || continue
  echo "commit $hash \"$subject\" starts with a Conventional Commits type; reword it as a plain sentence before you push, such as with git commit --amend for the last commit"
  problems=$((problems + 1))
done < <(g log --no-merges --format='%h%x09%s' HEAD --not --remotes)

timeout=()
command -v timeout >/dev/null 2>&1 && timeout=(timeout 20)
if ((pr)) && branch="$(g symbolic-ref -q --short HEAD)"; then
  if info="$(cd "$root" && "${timeout[@]+"${timeout[@]}"}" gh pr view "$branch" --json number,state,title,url \
    --jq 'select(.state == "OPEN") | "\(.number)\t\(.url)\t\(.title)"' 2>/dev/null)" && [[ -n "$info" ]]; then
    IFS=$'\t' read -r number url title <<<"$info"
    if [[ "$title" =~ $pattern ]]; then
      echo "pull request $url is titled \"$title\", which starts with a Conventional Commits type; retitle it as a plain sentence with gh pr edit $number --title"
      problems=$((problems + 1))
    fi
  fi
fi

((problems == 0))
