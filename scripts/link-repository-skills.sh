#!/usr/bin/env bash
# Link a repository's repository skills so that both Amp and Claude Code find them.
# Rerun it after adding or removing a repository skill, and after each update of a submodule.
#
# Usage: link-repository-skills.sh [--check] <repository root> [<vendored path>]
#   --check        change nothing; print each problem and exit 1
#   vendored path  a submodule's folder, relative to the repository root, whose repository
#                  skills this repository uses too
#
# Repository skills live in .agents/skills, which Amp reads. With a vendored path, it makes
# .agents/skills/<name> point at each folder in <vendored path>/.agents/skills, because neither
# harness finds skills inside a submodule. Then it makes .claude/skills/<name> point at each
# entry of .agents/skills, because Claude Code reads only .claude/skills. All links are relative.
# It removes links whose target is gone, and the .amp/settings.json that earlier versions wrote
# to make Amp read .claude/skills. It never replaces a file or folder that is not a link: it
# reports it and exits 1.
# Reads no environment variables.
set -euo pipefail
shopt -s nullglob

check=0
[[ "${1:-}" == --check ]] && { check=1; shift; }
if [[ $# -lt 1 || $# -gt 2 ]]; then
  echo "usage: link-repository-skills.sh [--check] <repository root> [<vendored path>]" >&2
  exit 2
fi
root="$(cd "$1" && pwd)"
vendored="${2:-}"
vendored="${vendored%/}"
if [[ -n "$vendored" && ! -d "$root/$vendored/.agents/skills" ]]; then
  echo "link-repository-skills: no $vendored/.agents/skills" >&2
  exit 2
fi

problems=0
report() {
  echo "$1"
  problems=1
}

link() { # link <path> <target>
  local path="$1" target="$2" name="${1#"$root"/}"
  if [[ -L "$path" && "$(readlink "$path")" == "$target" ]]; then return; fi
  if [[ -e "$path" && ! -L "$path" ]]; then
    report "$name: not a link, so it was left alone; move it to .agents/skills or rename it"
  elif ((check)); then
    report "$name: missing or not a link to $target"
  else
    mkdir -p "$(dirname "$path")"
    ln -sfn "$target" "$path"
    echo "$name: linked"
  fi
}

unlink_stale() { # unlink_stale <path>
  if ((check)); then
    report "${1#"$root"/}: broken or outdated link"
  else
    rm "$1"
    echo "${1#"$root"/}: removed link"
  fi
}

if [[ -n "$vendored" ]]; then
  for skill in "$root/$vendored"/.agents/skills/*/; do
    name="$(basename "$skill")"
    link "$root/.agents/skills/$name" "../../$vendored/.agents/skills/$name"
  done
fi

for path in "$root"/.agents/skills/*; do
  [[ -L "$path" && ! -e "$path" ]] && { unlink_stale "$path"; continue; }
  name="$(basename "$path")"
  link "$root/.claude/skills/$name" "../../.agents/skills/$name"
done

for path in "$root"/.claude/skills/*; do
  name="$(basename "$path")"
  if [[ ! -L "$path" ]]; then
    [[ -e "$root/.agents/skills/$name" ]] || report ".claude/skills/$name: not a link; move it to .agents/skills"
    continue
  fi
  if [[ ! -e "$path" || "$(readlink "$path")" != "../../.agents/skills/$name" ]]; then
    unlink_stale "$path"
  fi
done

settings="$root/.amp/settings.json"
old_settings=$'{\n  "amp.skills.path": ".claude/skills"\n}'
if [[ -f "$settings" && "$(cat "$settings")" == "$old_settings" ]]; then
  if ((check)); then
    report ".amp/settings.json: still makes Amp read .claude/skills, which only links .agents/skills"
  else
    rm "$settings"
    rmdir "$root/.amp" 2>/dev/null || true
    echo ".amp/settings.json: removed"
  fi
elif [[ -f "$settings" ]] && grep -q '"amp\.skills\.path"[^"]*"[^"]*\.claude/skills' "$settings"; then
  report ".amp/settings.json: remove .claude/skills from \"amp.skills.path\"; Amp reads .agents/skills"
fi

if ((check && problems)); then
  echo "Run link-repository-skills.sh $root${vendored:+ $vendored} to fix the links."
fi
exit "$problems"
