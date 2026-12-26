#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PROFILE="$ROOT/profiles/astra-minimal"
OVERLAY="$PROFILE/airootfs"

required_files=(
  "$PROFILE/profiledef.sh"
  "$PROFILE/packages.x86_64"
  "$PROFILE/pacman.conf"
  "$PROFILE/efiboot/loader/loader.conf"
  "$PROFILE/efiboot/loader/entries/01-astra-linux.conf"
  "$OVERLAY/etc/sddm.conf.d/10-astra-live.conf"
  "$OVERLAY/usr/lib/sysusers.d/astra-live.conf"
  "$OVERLAY/usr/lib/tmpfiles.d/astra-live.conf"
  "$OVERLAY/root/customize_airootfs.sh"
  "$OVERLAY/etc/systemd/system-preset/90-astra-live.preset"
  "$OVERLAY/etc/mkinitcpio.conf.d/archiso.conf"
  "$ROOT/scripts/test-iso-uefi.sh"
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

grep -Fqx 'iso_name="astra"' "$PROFILE/profiledef.sh"
grep -Fqx "bootmodes=('uefi.systemd-boot')" "$PROFILE/profiledef.sh"
grep -Fqx '[core]' "$PROFILE/pacman.conf"
grep -Fqx '[extra]' "$PROFILE/pacman.conf"
grep -Fqx 'plasma-desktop' "$PROFILE/packages.x86_64"
grep -Fqx 'sddm' "$PROFILE/packages.x86_64"
grep -Fqx 'networkmanager' "$PROFILE/packages.x86_64"
grep -Fqx 'default 01-astra-linux.conf' "$PROFILE/efiboot/loader/loader.conf"
grep -Fqx 'linux /%INSTALL_DIR%/boot/%ARCH%/vmlinuz-linux' "$PROFILE/efiboot/loader/entries/01-astra-linux.conf"
grep -Fq 'systemd.unit=graphical.target' "$PROFILE/efiboot/loader/entries/01-astra-linux.conf"
grep -Fqx 'HOOKS=(base udev microcode modconf memdisk archiso archiso_loop_mnt archiso_pxe_common archiso_pxe_nbd archiso_pxe_http archiso_pxe_nfs block filesystems keyboard)' "$OVERLAY/etc/mkinitcpio.conf.d/archiso.conf"
grep -Fq 'console=ttyS0,115200n8' "$PROFILE/efiboot/loader/entries/01-astra-linux.conf"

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

grep -Fqx 'User=astra' "$OVERLAY/etc/sddm.conf.d/10-astra-live.conf"
grep -Fqx 'Session=plasma.desktop' "$OVERLAY/etc/sddm.conf.d/10-astra-live.conf"
grep -q '^u astra ' "$OVERLAY/usr/lib/sysusers.d/astra-live.conf"
grep -Fqx 'systemctl enable sddm.service' "$OVERLAY/root/customize_airootfs.sh"
grep -Fqx 'systemctl enable NetworkManager.service' "$OVERLAY/root/customize_airootfs.sh"
grep -Fqx 'systemctl set-default graphical.target' "$OVERLAY/root/customize_airootfs.sh"
grep -Fqx 'enable sddm.service' "$OVERLAY/etc/systemd/system-preset/90-astra-live.preset"
grep -Fqx 'enable NetworkManager.service' "$OVERLAY/etc/systemd/system-preset/90-astra-live.preset"

echo "ASTRA profile structure and shell syntax checks passed."
