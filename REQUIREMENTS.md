## High-level functional requirements (prioritized)

- REQ-F01 (MUST): Bootable Yocto image (RPi4 machine or qemuarm64) that launches the Flutter UI app in QEMU.
Acceptance: following README steps, a developer can boot the QEMU image and see the Flutter UI and manipulate UI with the keyboard keys.
- REQ-F02 (MUST): Flutter UI application included in image and started automatically (or via simple launch command). Application must support increase/decrease time via keyboard in QEMU.
Acceptance: key mapping documented; pressing mapped keys changes the timer value in UI.
- REQ-F03 (SHOULD): Documented path to map physical GPIO buttons on RPi4 to the app; include example systemd service, udev rules, or small daemon that translates button presses to app IPC events.
Acceptance: README contains step-by-step GPIO wiring and a demo script for a button-to-key mapping (manual physical testing).
- REQ-F04 (SHOULD): C/C++ logger library included as a Yocto recipe and SDK artifact. Thread-safe, log levels, and API headers available.
Acceptance: library builds via CMake, unit tests run in CI (locally), and Yocto produces a package containing lib and headers.
- REQ-F05 (SHOULD / optional): Generate Yocto SDK (populate_sdk) for building native components outside Yocto.
Acceptance: SDK installer is present in build/tmp/deploy/sdk and, when installed and environment-setup script sourced, can build the example logger.
- REQ-F06 (MUST): Dockerfiles that reproduce the minimal host environment for Yocto and helper scripts to use sstate cache; team can build locally using docker-based environment.
Acceptance: README shows how to spin up the docker container and kick off bitbake (or run helper scripts).
- REQ-F07 (SHOULD): GitHub Actions workflows to run lint and unit tests. Heavy image builds excluded by default (optional manual triggers).
Acceptance: PRs run unit tests and layer-lint; failures block merges until fixed.

## Non-functional requirements

- REQ-NF01 (MUST): Provide sstate cache or clear instructions and a small-image configuration to keep build times reasonable for students.
- REQ-NF02 (SHOULD): Document reproducible build steps and requirements (host OS, disk, RAM, approximate build times).
- REQ-NF03 (COULD): Provide a conceptual runbook describing how you would host Docker images and Yocto artifacts in production (no immediate hosting required).

## Acceptance criteria (MVP)

- Build bitbake image (using provided sstate cache/instructions or within Docker), boot QEMU, and view the Flutter UI application.
- Increase/decrease timer using keyboard; README documents GPIO mapping for physical buttons.
- Build and run the C/C++ logger locally using provided Yocto SDK (if produced) or via cross toolchain steps described.
- Unit tests for native components (logger) run in CI (or locally) and pass.
