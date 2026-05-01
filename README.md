# Embedded Flutter POC
Timeboxed (4 weeks) proof-of-concept: Run simple Flutter UI application on a Yocto-built image for Raspberry Pi 4 (primary target).
Development and initial testing will be done via QEMU; Testing on device will be done in the final stage of project.

## Team and constrains

- 5 team members, no prior Yocto experience, four-week timeline.
- Use prebuilt Flutter engine/artifacts (do not attempt full engine build).
- Use QEMU for early development; provide instructions for RPi4 physical testing.
- Use docker as a reproducible environment. Team builds images locally.
- CI/CD will be achieved through GitHub Actions
- Provide sstate cache and small image configuration to reduce build time.

## Targets and environment

- Primary hardware target: Raspberry Pi 4 (aarch64).
- Yocto-only images (no Debian).
- Display: primary runtime target = Wayland/Weston on RPi4 (recommended). For QEMU development you may use X11 sessions if simpler — see “Display recommendation” below.
- I/O for PoC: keyboard in QEMU; document GPIO mapping for physical buttons.
- Languages: Dart (Flutter) for UI; C/C++ and Python for native integrations and tooling where needed.

## MVP

- Deliver a Yocto layer/recipe that produces a QEMU-bootable RPi4 image containing a simple Flutter UI app that can be driven via keyboard in QEMU and has documented GPIO mapping for physical buttons. Provide Dockerfile(s) for reproducible host environment and clear instructions to port to RPi4.

## Deliverables

- Yocto meta-layer(s) + recipes to build a minimal RPi4 image (QEMU) with:
Weston (Wayland) compositor OR X server (see recommendation) and runtime environment for Flutter.
Flutter runtime/artifacts (prebuilt) integrated and the timer app installed as a service or autostart.
A packaged C/C++ logger library (CMake build) with unit tests and a Yocto recipe (.bb).
- Flutter timer app source (Dart) with keyboard input handling and instructions for mapping GPIO to app events on physical boards.
- Dockerfile(s) to provide reproducible developer environment; sstate cache (or instructions and small sstate snapshot) to speed builds.
- GitHub Actions workflows for repository checks: layer linting, unit tests, and build sanity checks (no full image builds by default).
- Short runbook: build & run steps in QEMU, how to test on physical RPi4, and “how we would publish images in production” (conceptual).
