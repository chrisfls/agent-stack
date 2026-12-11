#!/usr/bin/env bash
# Link the repository skills of a vendored repository into the repository that vendors it,
# so that Amp and Claude Code find them there. Rerun it after each update of the submodule.
#
# Usage: link-repository-skills.sh [--check] <repository root> <vendored path>
#   --check        change nothing; print each missing, wrong or broken link and exit 1
#   vendored path  the submodule's folder, relative to the repository root
#
# For each folder in <vendored path>/.agents/skills, it makes .agents/skills/<name> point at it,
# and .claude/skills/<name> point at .agents/skills/<name>, with relative links. It removes links
# whose target is gone, such as a skill the vendored repository removed. It never replaces a file
# or folder that is not a link: it reports it and exits 1.
# Reads no environment variables.
set -euo pipefail
shopt -s nullglob

check=0
[[ "${1:-}" == --check ]] && { check=1; shift; }
if [[ $# -ne 2 ]]; then
  echo "usage: link-repository-skills.sh [--check] <repository root> <vendored path>" >&2
  exit 2
fi
root="$(cd "$1" && pwd)"
vendored="${2%/}"
source_dir="$root/$vendored/.agents/skills"
[[ -d "$source_dir" ]] || { echo "link-repository-skills: no $vendored/.agents/skills" >&2; exit 2; }

problems=0
report() {
  echo "$1"
  problems=1
}

link() { # link <path> <target>
  local path="$1" target="$2" name="${1#"$root"/}"
  if [[ -L "$path" && "$(readlink "$path")" == "$target" ]]; then return; fi
  if [[ -e "$path" && ! -L "$path" ]]; then
    report "$name: not a link, so it was left alone; rename this skill or the vendored one"
  elif ((check)); then
    report "$name: missing or not a link to $target"
  else
    mkdir -p "$(dirname "$path")"
    ln -sfn "$target" "$path"
    echo "$name: linked"
  fi
}

for skill in "$source_dir"/*/; do
  name="$(basename "$skill")"
  link "$root/.agents/skills/$name" "../../$vendored/.agents/skills/$name"
  link "$root/.claude/skills/$name" "../../.agents/skills/$name"
done

for path in "$root"/.agents/skills/* "$root"/.claude/skills/*; do
  [[ -L "$path" && ! -e "$path" ]] || continue
  if ((check)); then
    report "${path#"$root"/}: broken link"
  else
    rm "$path"
    echo "${path#"$root"/}: removed broken link"
  fi
done

if ((check && problems)); then
  echo "Run link-repository-skills.sh $root $vendored to fix the links."
fi
exit "$problems"
