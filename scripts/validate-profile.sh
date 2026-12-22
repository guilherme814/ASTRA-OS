#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PROFILE="$ROOT/profiles/astra-minimal"
OVERLAY="$PROFILE/airootfs"

required_files=(
  "$PROFILE/profiledef.sh"
  "$PROFILE/packages.x86_64"
  "$PROFILE/pacman.conf"
  "$OVERLAY/etc/sddm.conf.d/10-astra-live.conf"
  "$OVERLAY/usr/lib/sysusers.d/astra-live.conf"
  "$OVERLAY/usr/lib/tmpfiles.d/astra-live.conf"
  "$OVERLAY/etc/systemd/system-preset/90-astra-live.preset"
  "$ROOT/docs/ARCHITECTURE.md"
  "$ROOT/docs/ROADMAP.md"
)
for file in "${required_files[@]}"; do
  if [[ ! -s "$file" ]]; then
    echo "Missing required profile file: $file" >&2
    exit 1
  fi
done

bash -n "$PROFILE/profiledef.sh"
while IFS= read -r -d '' script; do
  bash -n "$script"
done < <(find "$ROOT/scripts" -type f -name '*.sh' -print0)

grep -q "^iso_name=\"astra\"$" "$PROFILE/profiledef.sh"
grep -q "^bootmodes=('uefi.systemd-boot')$" "$PROFILE/profiledef.sh"
grep -q '^[core]$' "$PROFILE/pacman.conf"
grep -q '^[extra]$' "$PROFILE/pacman.conf"
grep -q '^plasma-desktop$' "$PROFILE/packages.x86_64"
grep -q '^sddm$' "$PROFILE/packages.x86_64"
grep -q '^networkmanager$' "$PROFILE/packages.x86_64"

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

grep -q '^User=astra$' "$OVERLAY/etc/sddm.conf.d/10-astra-live.conf"
grep -q '^Session=plasma.desktop$' "$OVERLAY/etc/sddm.conf.d/10-astra-live.conf"
grep -q '^u astra ' "$OVERLAY/usr/lib/sysusers.d/astra-live.conf"
grep -q '^enable sddm.service

echo "ASTRA profile structure and shell syntax checks passed."
 "$OVERLAY/etc/systemd/system-preset/90-astra-live.preset"
grep -q '^enable NetworkManager.service

echo "ASTRA profile structure and shell syntax checks passed."
 "$OVERLAY/etc/systemd/system-preset/90-astra-live.preset"

echo "ASTRA profile structure and shell syntax checks passed."
