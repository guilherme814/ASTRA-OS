#!/usr/bin/env bash
# ASTRA OS Archiso profile. Keep this aligned with the current archiso release.
# shellcheck disable=SC2034
iso_name="astra"
iso_label="ASTRA_$(date --date="@${SOURCE_DATE_EPOCH:-$(date +%s)}" +%Y%m)"
iso_publisher="ASTRA OS"
iso_application="ASTRA OS Live Environment"
iso_version="0.1.0-dev"
install_dir="astra"
buildmodes=('iso')
bootmodes=('uefi.systemd-boot')
pacman_conf="pacman.conf"
airootfs_image_type="squashfs"
airootfs_image_tool_options=('-comp' 'zstd' '-b' '1M')
file_permissions=()
