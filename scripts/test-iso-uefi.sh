#!/usr/bin/env bash
set -euo pipefail

ISO="${1:-}"
if [[ -z "$ISO" || ! -s "$ISO" ]]; then
  echo "Usage: sudo bash scripts/test-iso-uefi.sh /path/to/astra.iso" >&2
  exit 2
fi
QEMU_BIN="${QEMU_BIN:-qemu-system-x86_64}"
BOOT_TIMEOUT="${BOOT_TIMEOUT:-300}"
OVMF_CODE="${OVMF_CODE:-/usr/share/OVMF/OVMF_CODE.fd}"
OVMF_VARS_TEMPLATE="${OVMF_VARS_TEMPLATE:-/usr/share/OVMF/OVMF_VARS.fd}"

if [[ ! -s "$OVMF_CODE" ]]; then
  for candidate in /usr/share/OVMF/OVMF_CODE_4M.fd /usr/share/edk2/ovmf/OVMF_CODE.fd /usr/share/edk2-ovmf/x64/OVMF_CODE.4m.fd; do
    if [[ -s "$candidate" ]]; then OVMF_CODE="$candidate"; break; fi
  done
fi
if [[ ! -s "$OVMF_VARS_TEMPLATE" ]]; then
  for candidate in /usr/share/OVMF/OVMF_VARS_4M.fd /usr/share/edk2/ovmf/OVMF_VARS.fd /usr/share/edk2-ovmf/x64/OVMF_VARS.4m.fd; do
    if [[ -s "$candidate" ]]; then OVMF_VARS_TEMPLATE="$candidate"; break; fi
  done
fi

command -v "$QEMU_BIN" >/dev/null 2>&1 || { echo "QEMU not found: $QEMU_BIN" >&2; exit 2; }
[[ -s "$OVMF_CODE" ]] || { echo "OVMF code firmware not found: $OVMF_CODE" >&2; exit 2; }
[[ -s "$OVMF_VARS_TEMPLATE" ]] || { echo "OVMF vars template not found: $OVMF_VARS_TEMPLATE" >&2; exit 2; }

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
cp "$OVMF_VARS_TEMPLATE" "$TMP/OVMF_VARS.fd"

set +e
timeout --signal=TERM "$BOOT_TIMEOUT" "$QEMU_BIN" \
  -machine q35,accel=tcg \
  -m 4096 -smp 2 -vga virtio \
  -drive if=pflash,format=raw,readonly=on,file="$OVMF_CODE" \
  -drive if=pflash,format=raw,file="$TMP/OVMF_VARS.fd" \
  -cdrom "$ISO" -boot order=d \
  -display none -serial "file:$TMP/serial.log" -monitor none -no-reboot
QEMU_STATUS=$?
set -e

if [[ -f "$TMP/serial.log" ]]; then
  cat "$TMP/serial.log"
fi
if grep -Fq 'ASTRA_PLASMA_WAYLAND_OK' "$TMP/serial.log" 2>/dev/null && grep -Fq 'ASTRA_UEFI_SMOKE_OK' "$TMP/serial.log" 2>/dev/null; then
  echo "UEFI smoke test passed: an authenticated Plasma Wayland user session is active."
  exit 0
fi

echo "UEFI smoke test failed: graphical target was not observed (QEMU status: $QEMU_STATUS)." >&2
exit 1
