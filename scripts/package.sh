#!/usr/bin/env bash
# Build the download for one kit, or for all of them:
#
#   scripts/package.sh                          every kit
#   scripts/package.sh impact-speakers-network  one kit
#
# Writes build/<kit>-v<version>.zip, holding one folder named after the kit. The
# version comes from .release-please-manifest.json.
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
build="$root/build"
kits=(impact-membership-solutions impact-speakers-network impact-business-connect)

if [ $# -gt 0 ]; then
  found=""
  for kit in "${kits[@]}"; do [ "$kit" = "$1" ] && found=1; done
  [ -n "$found" ] || { echo "Unknown kit: $1. Use one of: ${kits[*]}" >&2; exit 1; }
  kits=("$1")
fi

mkdir -p "$build"

for kit in "${kits[@]}"; do
  version="$(jq -er --arg kit "$kit" '.[$kit]' "$root/.release-please-manifest.json")"
  zip="$build/$kit-v$version.zip"
  rm -f "$zip"

  # Hidden files are operating system leftovers. They never ship.
  (cd "$root" && find "$kit" -type f ! -path '*/.*' ! -name Thumbs.db | LC_ALL=C sort | zip -qX "$zip" -@)

  names="$(unzip -Z1 "$zip")"
  [ "$(cut -d/ -f1 <<<"$names" | sort -u)" = "$kit" ] || { echo "$zip must hold one folder: $kit" >&2; exit 1; }
  for need in brand.tokens.json brand.yaml CHANGELOG.md; do
    grep -qxF "$kit/$need" <<<"$names" || { echo "$zip is missing $need" >&2; exit 1; }
  done
  echo "built build/$(basename "$zip") ($(wc -l <<<"$names" | tr -d ' ') files)"
done
