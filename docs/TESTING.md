# ASTRA OS — Test plan

## Automated checks

- [x] Profile structure and required files (runs #79 and #80, 2026-12-25).
- [ ] Shell syntax for all project scripts.
- [ ] Duplicate package detection.
- [x] Archiso package resolution and complete ISO build (runs #79 and #80, 2026-12-25).
- [x] Artifact checksum generated and verified after download in CI (runs #79 and #80, 2026-12-25).
- [ ] Record ISO file size and SHA-256 in the PR evidence.

## UEFI virtual-machine smoke test

After an ISO artifact exists, boot it in a disposable UEFI VM and verify:

1. The boot menu appears and the live kernel reaches graphical.target.
2. SDDM automatically logs in the live user and the Plasma Wayland XDG autostart probe writes `ASTRA_PLASMA_WAYLAND_OK`; the root smoke service forwards this marker to the serial log. The UEFI test must require both this marker and `ASTRA_UEFI_SMOKE_OK`.
3. The desktop is usable at 1280×720 and 1920×1080.
4. NetworkManager detects a virtual Ethernet adapter and obtains connectivity.
5. Audio devices are visible to PipeWire.
6. Dolphin can inspect a temporary filesystem and removable-media support is present.
7. Suspend, reboot and shutdown behavior are recorded; do not assume VM results imply laptop support.

## Previously verified CI evidence

- Runs [#79](https://github.com/guilherme814/ASTRA-OS/actions/runs/51748904994) and [#80](https://github.com/guilherme814/ASTRA-OS/actions/runs/51748907714), both for branch head `095d92cf49e9d9d85485e1bc0e0a3003ee59941a`, completed successfully on 2026-12-25. Both passed profile validation, ISO build, and the QEMU/OVMF smoke job, including the post-download `sha256sum --check SHA256SUMS` step.
- Run #79 artifact `astra-os-live-x86_64`: 1,757,712,243 bytes; GitHub artifact ZIP digest `sha256:36b94130f0320761014415a80ed0cd8a43875e84811e3d13a235c0c8dabd80e0`. Run #80 artifact: 1,757,712,430 bytes; ZIP digest `sha256:c1ffd8be2bb69f48f41e0f31de0b0f735f673a891ddc4801d0943ace0ed20f94`. These are ZIP artifact digests, not the ISO's own SHA-256.
- Earlier runs `51537824782`, `51537830489` and `51537834432` exposed the checksum path issue; the relative-path fix is now verified by runs #79 and #80.
- QEMU/OVMF reached `graphical.target`; serial log contains `ASTRA_UEFI_SMOKE_OK`; SDDM and NetworkManager services were active.
- Runs #79/#80 validated the earlier service-level marker only; they did not validate an authenticated Plasma/Wayland session. A new XDG autostart probe and serial marker have now been added to the branch. This stronger test is pending its first CI run. End-to-end DHCP/DNS, audio playback, disk I/O, reboot and shutdown also remain pending.

## Hardware test matrix

Record exact CPU, GPU, RAM, firmware mode, display resolution, boot time, idle RAM, graphics driver, network chipset and any failures. Test at least one Intel GPU, one AMD GPU and one older low-memory machine before publishing hardware requirements.

## Release gate

Do not call the image stable or recommend installing it to a primary disk until a repeatable ISO build, UEFI VM smoke test, installer safety review, update/rollback test and physical hardware tests have passed.
