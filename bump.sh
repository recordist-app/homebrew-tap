#!/usr/bin/env bash
# Moves the cask to a new Mac release: rewrites version and sha256 in Casks/recordist.rb, nothing else.
#   ./bump.sh 1.1.10 <sha256 of Recordist_1.1.10_aarch64.dmg>
# The SHA-256 is the one recordist.app/get/mac/info shows for that version. Commit and push are left to the caller.
set -euo pipefail
V="${1:?usage: bump.sh <version> <sha256>}"
SHA="$(printf '%s' "${2:?usage: bump.sh <version> <sha256>}" | tr 'A-F' 'a-f')"
[[ $V =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo "bump.sh: a version like 1.1.10, not '$V'" >&2; exit 1; }
[[ $SHA =~ ^[0-9a-f]{64}$ ]] || { echo "bump.sh: a SHA-256 is 64 hex characters" >&2; exit 1; }
CASK="$(cd "$(dirname "$0")" && pwd)/Casks/recordist.rb"
tmp="$(mktemp)"
awk -v v="$V" -v sha="$SHA" '
  /^  version "[^"]*"$/ { print "  version \"" v "\""; nv++; next }
  /^  sha256 "[0-9a-f]+"$/ { print "  sha256 \"" sha "\""; ns++; next }
  { print }
  END { if (nv != 1 || ns != 1) exit 3 }
' "$CASK" > "$tmp" || { rm -f "$tmp"; echo "bump.sh: no single version and sha256 line in $CASK; nothing changed" >&2; exit 1; }
cat "$tmp" > "$CASK"; rm -f "$tmp"
grep -n '^  version \|^  sha256 ' "$CASK"
