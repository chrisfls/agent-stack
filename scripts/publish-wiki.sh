#!/usr/bin/env bash
# Copy the pages of docs/ on the default branch of origin into the repository's GitHub wiki, so that the
# wiki says what the repository says. Run it from the default branch after a pull request that changed
# docs/ merges. check-sync.sh runs it with --check, and fails while the wiki differs.
#
# Usage: publish-wiki.sh [--check] [--wiki URL] [repository root]
#   --check     change nothing; exit 1 and name each page that differs, 0 when the wiki is up to date
#   --wiki URL  the wiki's repository; defaults to origin's URL with .wiki.git in place of .git
# The repository root defaults to the current directory.
#
# It fetches origin first, then makes the wiki's *.md files the same as docs/*.md of origin's default
# branch: it adds and changes pages, and removes a page that docs/ has not, so never edit the wiki
# itself. It commits the difference as one commit and pushes it. Files that are not Markdown stay. A
# repository whose default branch has no docs/ has nothing to publish and passes.
# Exits 2 when it cannot fetch origin, reach the wiki or push, so that a missing network is no failure.
# Reads no environment variables.
set -uo pipefail

check=0 wiki=""
while [[ "${1:-}" == -* ]]; do
  case "$1" in
    --check) check=1 ;;
    --wiki) wiki="${2:?usage: publish-wiki.sh [--check] [--wiki URL] [repository root]}"; shift ;;
    *) echo "publish-wiki: unknown option $1" >&2; exit 2 ;;
  esac
  shift
done
root="$(cd "${1:-.}" && pwd)" || exit 2
g() { git -C "$root" "$@"; }
die() { echo "publish-wiki: $1" >&2; exit 2; }

timeout=()
command -v timeout >/dev/null 2>&1 && timeout=(timeout 60)

g fetch -q origin 2>/dev/null || die "could not fetch origin"
if b="$(g symbolic-ref -q --short refs/remotes/origin/HEAD 2>/dev/null)"; then :
elif g rev-parse -q --verify 'origin/master^{commit}' >/dev/null 2>&1; then b=origin/master
elif g rev-parse -q --verify 'origin/main^{commit}' >/dev/null 2>&1; then b=origin/main
else die "origin has no default branch"
fi
if [[ -z "$wiki" ]]; then
  url="$(g remote get-url origin)" || die "no origin"
  wiki="${url%/}"
  wiki="${wiki%.git}.wiki.git"
fi

work="$(mktemp -d "${TMPDIR:-/tmp}/publish-wiki.XXXXXX")"
trap 'rm -rf "$work"' EXIT
mkdir "$work/docs"
if g cat-file -e "$b:docs" 2>/dev/null; then
  g archive "$b" docs | tar -x -C "$work" || die "could not read docs/ of $b"
else
  exit 0
fi

"${timeout[@]+"${timeout[@]}"}" git clone -q "$wiki" "$work/wiki" 2>/dev/null || die "could not clone the wiki at $wiki"

# Name the pages that differ: new or changed in docs/, and extra in the wiki.
differs=0
for file in "$work"/docs/*.md; do
  [[ -f "$file" ]] || continue
  name="$(basename "$file")"
  if ! cmp -s "$file" "$work/wiki/$name"; then
    echo "$name: the wiki's differs from docs/$name of $b"
    differs=1
  fi
done
for file in "$work"/wiki/*.md; do
  [[ -f "$file" ]] || continue
  name="$(basename "$file")"
  if [[ ! -f "$work/docs/$name" ]]; then
    echo "$name: the wiki has it, and docs/ of $b does not"
    differs=1
  fi
done

((differs)) || exit 0
if ((check)); then
  echo "The wiki is out of date. Run scripts/publish-wiki.sh from the default branch to publish docs/."
  exit 1
fi

find "$work/wiki" -maxdepth 1 -name '*.md' -type f -delete
cp "$work"/docs/*.md "$work/wiki/"
git -C "$work/wiki" add -A -- '*.md'
git -C "$work/wiki" commit -q -m "Publish docs/ of $(g rev-parse --short "$b")" || die "could not commit to the wiki"
"${timeout[@]+"${timeout[@]}"}" git -C "$work/wiki" push -q origin HEAD 2>/dev/null || die "could not push to the wiki at $wiki"
echo "publish-wiki: published docs/ of $b to $wiki"
