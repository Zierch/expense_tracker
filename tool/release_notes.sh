#!/usr/bin/env bash
# Prints the CHANGELOG.md section for one version, for release.yml.
#
#   tool/release_notes.sh <version>          -> the section body
#   tool/release_notes.sh <version> --title  -> "v<version> — <subtitle>"
#
# Exits non-zero when the version heading is missing or its body is empty, so a
# tag cannot be published without notes.
set -euo pipefail

version="${1:-}"
mode="${2:-body}"
file="CHANGELOG.md"

if [ -z "$version" ]; then
  echo "usage: tool/release_notes.sh <version> [--title]" >&2
  exit 2
fi

if [ ! -f "$file" ]; then
  echo "::error::$file is missing" >&2
  exit 1
fi

if [ "$mode" = "--title" ]; then
  awk -v ver="$version" '
    index($0, "## [" ver "]") == 1 {
      line = $0
      sub(/^## /, "", line)
      sub(/^\[[^]]*\][[:space:]]*/, "", line)
      sub(/^-[[:space:]]*[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9][[:space:]]*/, "", line)
      sub(/^—[[:space:]]*/, "", line)
      if (line != "") print "v" ver " — " line
      else print "v" ver
      found = 1
      exit
    }
    END { if (!found) print "v" ver }
  ' "$file"
  exit 0
fi

body="$(awk -v ver="$version" '
  index($0, "## [" ver "]") == 1 { inside = 1; next }
  inside && /^## / { exit }
  inside { print }
' "$file" | sed '/./,$!d')"

if ! printf '%s\n' "$body" | grep -q '[^[:space:]]'; then
  echo "::error::CHANGELOG.md has no release notes section for $version" >&2
  exit 1
fi

printf '%s\n' "$body"
