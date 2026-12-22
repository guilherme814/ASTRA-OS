# ASTRA OS — Test plan

## Automated checks

- [ ] Profile structure and required files.
- [ ] Shell syntax for all project scripts.
- [ ] Duplicate package detection.
- [ ] Archiso package resolution and complete ISO build.
- [ ] Artifact checksum and size recorded.

## UEFI virtual-machine smoke test

After an ISO artifact exists, boot it in a disposable UEFI VM and verify:

1. The boot menu appears and the live kernel reaches graphical.target.
2. SDDM starts and automatically opens the ASTRA Plasma session.
3. The desktop is usable at 1280×720 and 1920×1080.
4. NetworkManager detects a virtual Ethernet adapter and obtains connectivity.
5. Audio devices are visible to PipeWire.
6. Dolphin can inspect a temporary filesystem and removable-media support is present.
7. Suspend, reboot and shutdown behavior are recorded; do not assume VM results imply laptop support.

## Hardware test matrix

Record exact CPU, GPU, RAM, firmware mode, display resolution, boot time, idle RAM, graphics driver, network chipset and any failures. Test at least one Intel GPU, one AMD GPU and one older low-memory machine before publishing hardware requirements.

## Release gate

Do not call the image stable or recommend installing it to a primary disk until a repeatable ISO build, UEFI VM smoke test, installer safety review, update/rollback test and physical hardware tests have passed.
