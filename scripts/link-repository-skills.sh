#!/usr/bin/env bash
# Link the repository skills of a vendored repository into the repository that vendors it,
# so that Claude Code and Amp find them there. Rerun it after each update of the submodule.
#
# Usage: link-repository-skills.sh [--check] <repository root> <vendored path>
#   --check        change nothing; print each problem and exit 1
#   vendored path  the submodule's folder, relative to the repository root
#
# For each folder in <vendored path>/.claude/skills, it makes .claude/skills/<name> point at it,
# with a relative link. Claude Code reads .claude/skills; Amp reads it through the
# "amp.skills.path" setting in .amp/settings.json, which it writes when the file is missing.
# It removes links whose target is gone, such as a skill the vendored repository removed, and
# links left in .agents/skills by earlier versions. It never replaces a file or folder that is
# not a link: it reports it and exits 1.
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
source_dir="$root/$vendored/.claude/skills"
[[ -d "$source_dir" ]] || { echo "link-repository-skills: no $vendored/.claude/skills" >&2; exit 2; }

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
  link "$root/.claude/skills/$name" "../../$vendored/.claude/skills/$name"
done

for path in "$root"/.claude/skills/* "$root"/.agents/skills/*; do
  [[ -L "$path" ]] || continue
  [[ "$path" == "$root/.claude/skills/"* && -e "$path" ]] && continue
  if ((check)); then
    report "${path#"$root"/}: broken or outdated link"
  else
    rm "$path"
    echo "${path#"$root"/}: removed link"
  fi
done

settings="$root/.amp/settings.json"
if [[ ! -e "$settings" ]]; then
  if ((check)); then
    report ".amp/settings.json: missing, so Amp does not read .claude/skills"
  else
    mkdir -p "$root/.amp"
    printf '{\n  "amp.skills.path": ".claude/skills"\n}\n' > "$settings"
    echo ".amp/settings.json: written"
  fi
elif ! grep -Eq '"amp\.skills\.path"[[:space:]]*:[[:space:]]*"([^"]*:)?(\./)?\.claude/skills/?(:[^"]*)?"' "$settings"; then
  report ".amp/settings.json: add \".claude/skills\" to \"amp.skills.path\", so that Amp reads the repository skills"
fi

if ((check && problems)); then
  echo "Run link-repository-skills.sh $root $vendored to fix the links."
fi
exit "$problems"
