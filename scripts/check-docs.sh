#!/usr/bin/env bash
# Check that the pages of docs/, which publish-wiki.sh copies to the repository's GitHub wiki, stay
# true to the code they describe.
#
# Each docs/<Page>.md opens with a line that lists the repository paths it describes, files or folders
# separated by spaces, or none:
#   <!-- covers: hooks/ scripts/session-context.sh -->
# The check fails when:
#   - a page has no such first line, or covers a path that does not exist, because it moved or went;
#   - a commit in RANGE changes a covered path, and not the page, unless the commit carries the trailer
#       Docs: unchanged (<reason>)
#     A commit that changes the page, or that carries the trailer, passes. Merge commits are skipped.
#
# Usage: check-docs.sh [repository root] [RANGE]
#   RANGE is a Git range such as origin/master..HEAD, which is the default: the commits of the branch
#   since its merge base with the default branch of origin. A repository with no docs/ passes.
#
# Prints one line per problem and exits 1 when there is any, 0 otherwise. Reads no environment variables.
set -uo pipefail

root="$(cd "${1:-.}" && pwd)" || exit 2
range="${2:-}"
g() { git -C "$root" "$@"; }
[[ -d "$root/docs" ]] || exit 0
[[ "$(g rev-parse --show-toplevel 2>/dev/null)" -ef "$root" ]] || { echo "check-docs: $root is not the top level of its repository" >&2; exit 2; }

problems=0
report() {
  echo "$1"
  problems=$((problems + 1))
}

# The paths that a page covers, one per line, from its first line. Fails when the line is missing.
covers() { # file
  local first
  first="$(head -n 1 "$1")"
  [[ "$first" =~ ^'<!-- covers:'(.*)' -->'$ || "$first" =~ ^'<!-- covers:'(.*)'-->'$ ]] || return 1
  tr -s ' ' '\n' <<<"${BASH_REMATCH[1]}" | grep -v '^$' || true
}

pages=()
for file in "$root"/docs/*.md; do
  [[ -f "$file" ]] || continue
  page="docs/$(basename "$file")"
  if ! paths="$(covers "$file")"; then
    report "$page: its first line must be <!-- covers: <path> ... --> with the repository paths it describes, or <!-- covers: --> for none"
    continue
  fi
  while IFS= read -r path; do
    [[ -n "$path" ]] || continue
    [[ -e "$root/$path" ]] || report "$page: covers $path, which does not exist; it moved or was removed, so update the page and its covers line"
  done <<<"$paths"
  pages+=("$page")
done

# Each commit that changes a covered path.
if [[ -z "$range" ]]; then
  if b="$(g symbolic-ref -q --short refs/remotes/origin/HEAD 2>/dev/null)"; then :
  elif g rev-parse -q --verify 'origin/master^{commit}' >/dev/null 2>&1; then b=origin/master
  elif g rev-parse -q --verify 'origin/main^{commit}' >/dev/null 2>&1; then b=origin/main
  else
    report "docs/: no default branch of origin to count the branch's commits from; give a RANGE"
    ((problems)) && exit 1
  fi
  range="$b..HEAD"
fi
[[ "$range" == *..* ]] || { echo "check-docs: RANGE is a Git range such as origin/master..HEAD" >&2; exit 2; }
start="$(g rev-parse -q --verify "${range%%..*}^{commit}")" || { echo "check-docs: no such commit: ${range%%..*}" >&2; exit 2; }
end="${range#*..}"
end="$(g rev-parse -q --verify "${end#.}^{commit}")" || { echo "check-docs: no such commit: ${range#*..}" >&2; exit 2; }
base="$(g merge-base "$start" "$end" 2>/dev/null)" || base="$start"

for c in $(g rev-list --no-merges "$base..$end"); do
  g log -1 --format='%(trailers:key=Docs,valueonly,unfold)' "$c" | grep -Eqi '^unchanged \([^)]+\)[[:space:]]*$' && continue
  changed="$(g diff-tree --no-commit-id --name-only -r --no-renames --root "$c")"
  for page in ${pages[@]+"${pages[@]}"}; do
    grep -qx "$page" <<<"$changed" && continue
    # The page as it is at the end of the range, so that a new page covers its own commit's paths too.
    g cat-file -e "$end:$page" 2>/dev/null || continue
    hit=""
    while IFS= read -r path; do
      [[ -n "$path" ]] || continue
      hit="$(awk -v p="${path%/}" '$0 == p || index($0, p "/") == 1 { print; exit }' <<<"$changed")"
      [[ -n "$hit" ]] && break
    done < <(covers "$root/$page")
    [[ -n "$hit" ]] && report "$page: commit $(g rev-parse --short "$c") changes $hit, a path that $page covers, but not $page. Update the page in that commit, or give the commit the trailer Docs: unchanged (<reason>)"
  done
done

((problems == 0))
