#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PROFILE="$ROOT/profiles/astra-minimal"

test -s "$PROFILE/profiledef.sh"
test -s "$PROFILE/packages.x86_64"
test -s "$PROFILE/pacman.conf"
test -s "$ROOT/docs/ARCHITECTURE.md"
test -s "$ROOT/docs/ROADMAP.md"

bash -n "$PROFILE/profiledef.sh"

grep -q '^arch="x86_64"$' "$PROFILE/profiledef.sh"
grep -q "^bootmodes=('uefi-x64.systemd-boot.esp')$" "$PROFILE/profiledef.sh"
grep -q '^\[core\]$' "$PROFILE/pacman.conf"
grep -q '^\[extra\]$' "$PROFILE/pacman.conf"

# Reject blank package names, comments are allowed, duplicates are not.
mapfile -t packages < <(sed 's/#.*//' "$PROFILE/packages.x86_64" | sed '/^[[:space:]]*$/d' | tr -d '[:space:]')
if (("${#packages[@]}" == 0)); then
  echo "No packages declared" >&2
  exit 1
fi
duplicates="$(printf '%s\n' "${packages[@]}" | sort | uniq -d)"
if [[ -n "$duplicates" ]]; then
  echo "Duplicate packages: $duplicates" >&2
  exit 1
fi

echo "ASTRA minimal profile structure checks passed."
