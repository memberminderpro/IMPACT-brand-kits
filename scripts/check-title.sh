#!/usr/bin/env bash
# Check that a title that makes a release names what changed:
#
#   git diff --name-only --no-renames main... | scripts/check-title.sh "fix(ibc): correct the navy"
#
# Reads the changed files from standard input. Titles that make no release pass.
set -euo pipefail

title="$1"
pattern='^([a-z]+)(\(([^)]*)\))?(!?): .+'
if ! [[ "$title" =~ $pattern ]]; then
  echo "Not a Conventional Commit title: $title" >&2
  exit 1
fi
type="${BASH_REMATCH[1]}"
scope="${BASH_REMATCH[3]}"
breaking="${BASH_REMATCH[4]}"

case "$type" in
  feat|fix|perf|revert|deps) ;;
  *) [ -n "$breaking" ] || { echo "No release from this title: $title"; exit 0; } ;;
esac

ims="" isn="" ibc="" site="" setup=""
while IFS= read -r file; do
  case "$file" in
    impact-membership-solutions/*) ims=ims ;;
    impact-speakers-network/*)     isn=isn ;;
    impact-business-connect/*)     ibc=ibc ;;
    impact-brand-kit-site/*)       site=site ;;
    setup/*|scripts/package.sh)    setup=setup ;;
  esac
done

want="$(printf '%s\n' $ims $isn $ibc | sort | paste -sd, -)"
want="${want:-${site:-$setup}}"
have="$(tr ',' '\n' <<<"$scope" | tr -d ' ' | sort | paste -sd, -)"

if [ -z "$want" ]; then
  echo "This title makes a release, but no kit, site or setup file changed: $title" >&2
  echo "Use docs, chore, ci or another type that makes no release." >&2
  exit 1
fi
if [ "$have" != "$want" ]; then
  echo "The title must name what changed. Use the scope ($want): $type($want)$breaking: ..." >&2
  echo "Title: $title" >&2
  exit 1
fi
echo "Title ok: $title"
