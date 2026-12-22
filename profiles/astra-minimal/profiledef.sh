#!/usr/bin/env bash
# Initial ASTRA OS Archiso profile. Validate against the installed archiso version.
iso_name="astra"
iso_label="ASTRA_$(date +%Y%m)"
iso_publisher="ASTRA OS"
iso_application="ASTRA OS Live Environment"
iso_version="0.1.0-dev"
install_dir="astra"
buildmodes=('iso')
bootmodes=('uefi-x64.systemd-boot.esp')
arch="x86_64"
pacman_conf="pacman.conf"
airootfs_image_type="squashfs"
file_permissions=()
