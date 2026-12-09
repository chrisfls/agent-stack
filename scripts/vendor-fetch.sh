#!/usr/bin/env bash
# Copy the files listed in vendor/sources.tsv from their pinned commits.
# Fetches only the listed blobs, never a full checkout. Reads no environment variables.
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
manifest="$root/vendor/sources.tsv"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT

while IFS=$'\t' read -r repo commit src dest; do
  [[ -z "$repo" || "$repo" == \#* ]] && continue
  if [[ -z "$dest" || "$dest" == /* || "$dest" == *..* ]]; then
    echo "vendor-fetch: bad destination '$dest' for $repo" >&2
    exit 1
  fi
  cache="$work/$(printf '%s' "$repo@$commit" | sha256sum | cut -c1-16)"
  if [[ ! -d "$cache" ]]; then
    git init -q --bare "$cache"
    git -C "$cache" fetch -q --depth 1 --filter=blob:none "$repo" "$commit"
  fi
  mkdir -p "$root/$(dirname "$dest")"
  git -C "$cache" show "$commit:$src" > "$root/$dest"
  echo "$dest <- $repo@${commit:0:12}:$src"
done < "$manifest"
