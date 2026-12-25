# ASTRA OS — Test plan

## Automated checks

- [ ] Profile structure and required files.
- [ ] Shell syntax for all project scripts.
- [ ] Duplicate package detection.
- [ ] Archiso package resolution and complete ISO build.
- [ ] Artifact checksum generated and verified after download in CI.
- [ ] Record ISO file size and SHA-256 in the PR evidence.

## UEFI virtual-machine smoke test

After an ISO artifact exists, boot it in a disposable UEFI VM and verify:

1. The boot menu appears and the live kernel reaches graphical.target.
2. SDDM service is active. A real automatic login and usable Plasma/Wayland session are separate pending acceptance tests; the current serial marker does not prove them.
3. The desktop is usable at 1280×720 and 1920×1080.
4. NetworkManager detects a virtual Ethernet adapter and obtains connectivity.
5. Audio devices are visible to PipeWire.
6. Dolphin can inspect a temporary filesystem and removable-media support is present.
7. Suspend, reboot and shutdown behavior are recorded; do not assume VM results imply laptop support.

## Previously verified CI evidence

- Build and profile-validation jobs passed for branch head `79836df87bc72d14144f595c1b2630b795977270` (run `51278033914`).
- Later runs `51537824782`, `51537830489` and `51537834432` built the ISO and generated `SHA256SUMS`, but checksum verification failed because the manifest stored an `out/` path while the downloaded file was at the artifact root. The workflow now generates the manifest from inside `out/`; this fix is awaiting CI confirmation.
- QEMU/OVMF reached `graphical.target`; serial log contains `ASTRA_UEFI_SMOKE_OK`; SDDM and NetworkManager services were active.
- The smoke test did not validate a logged-in Plasma desktop, end-to-end DHCP/DNS, audio playback, disk I/O, reboot or shutdown.

## Hardware test matrix

Record exact CPU, GPU, RAM, firmware mode, display resolution, boot time, idle RAM, graphics driver, network chipset and any failures. Test at least one Intel GPU, one AMD GPU and one older low-memory machine before publishing hardware requirements.

## Release gate

Do not call the image stable or recommend installing it to a primary disk until a repeatable ISO build, UEFI VM smoke test, installer safety review, update/rollback test and physical hardware tests have passed.
