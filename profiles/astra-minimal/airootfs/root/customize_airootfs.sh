#!/usr/bin/env bash
# Archiso v92 still supports this customization hook, although it is deprecated.
# Keep the hook tiny and migrate to a supported Archiso mechanism when available.
set -euo pipefail

systemctl enable NetworkManager.service
systemctl enable sddm.service
systemctl enable astra-uefi-smoke-success.service
systemctl set-default graphical.target
