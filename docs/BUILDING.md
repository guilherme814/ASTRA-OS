# Building ASTRA OS

## Current target

The first image targets x86_64 PCs with UEFI. It is a **live preview**, not an installer and not a stable operating system. It starts KDE Plasma through SDDM and uses a temporary `astra` live account.

## Build on Arch Linux

Install the official Archiso package and run the build as root:

```bash
sudo pacman -Syu --needed archiso
sudo bash scripts/build-iso.sh
```

The script runs structural checks before calling `mkarchiso`. The resulting ISO is written to `out/`; intermediate files are stored in `.build/archiso/`.

## Build through GitHub Actions

The workflow `.github/workflows/profile-validation.yml` runs:
1. Shell and profile structure checks.
2. An Arch Linux container build using the current `archiso` package.
3. Upload of the generated ISO as the `astra-os-live-x86_64` workflow artifact.

An artifact is evidence that the image was assembled, not that it boots correctly. The next validation step is a UEFI virtual-machine boot and a smoke test of Plasma, networking, audio and storage.

## Live session notes

- SDDM automatically starts the `astra` user session.
- The live user is created by systemd-sysusers and is not given a reusable password.
- NetworkManager and SDDM are enabled in the image customization hook; the current Archiso release still supports this hook but marks it deprecated. Keep it minimal and migrate when Archiso provides a supported replacement.
- The image is temporary; do not use it to store important files.
- SSH is included for troubleshooting tools but its service is not enabled by default.

## Troubleshooting

Keep the complete `mkarchiso` log. If package resolution fails, inspect the package name and the current Arch repositories before changing the profile. Do not replace a missing package with an unverified AUR package in the official image.
