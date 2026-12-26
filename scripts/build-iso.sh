#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PROFILE="$ROOT/profiles/astra-minimal"
WORK_DIR="${WORK_DIR:-$ROOT/.build/archiso}"
OUTPUT_DIR="${OUTPUT_DIR:-$ROOT/out}"

if [[ "$(id -u)" -ne 0 ]]; then
  echo "Run this script as root: sudo bash scripts/build-iso.sh" >&2
  exit 1
fi
if ! command -v mkarchiso >/dev/null 2>&1; then
  echo "mkarchiso not found. Install the Arch Linux 'archiso' package first." >&2
  exit 1
fi

bash "$ROOT/scripts/validate-profile.sh"
mkdir -p "$WORK_DIR" "$OUTPUT_DIR"
mkarchiso -v -w "$WORK_DIR" -o "$OUTPUT_DIR" "$PROFILE"
echo "ISO build completed. Check: $OUTPUT_DIR"
