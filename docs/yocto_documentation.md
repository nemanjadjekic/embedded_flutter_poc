# Yocto Project — Decision Log
## Embedded Flutter POC | Raspberry Pi 4

This document covers the reasoning behind the key technical decisions made during initial project setup and development.

## DevOps part

## Why Scarthgap

The project initially started on Kirkstone (4.0 LTS) but migrated to Scarthgap (5.0 LTS) during week two. Kirkstone's LTS support window ended in April 2026, meaning it no longer receives security patches or bug fixes. Continuing on an unsupported release is not appropriate even for a four-week PoC that may evolve into a production system. Scarthgap is the current active LTS release with support extending to 2028, and `meta-raspberrypi` has stable, tested support on this release.

The migration from Kirkstone to Scarthgap required updating the layer compatibility declaration in `meta-flutter-poc/conf/layer.conf`, recloning the external layers on the `scarthgap` branch, and clearing the build directory. The Flutter engine SHA and recipe structure did not change. Dunfell (3.1 LTS) was the older LTS option and was ruled out because its GCC 9 toolchain is incompatible with the prebuilt Flutter engine artifacts the project depends on. Mickledore (4.2) is non-LTS with a shorter support window and no practical advantage for this use case.

---

## Why Docker with Ubuntu 22.04

Scarthgap supports Ubuntu 22.04 and 24.04 as build hosts. The team's machines run Ubuntu 24.04, but the build environment runs inside a Docker container based on Ubuntu 22.04 to ensure a consistent, identical environment across all five team members regardless of what is installed on their host machines. The same container definition is reused in GitHub Actions for CI/CD without modification.

The alternatives were a native Ubuntu install, WSL2, Vagrant with VirtualBox, and the official Yocto Docker wrapper called CROPS. Native install is impractical for a team with existing machines. WSL2 is supported but introduces filesystem performance penalties that make Yocto builds noticeably slower, plus path-handling edge cases that add friction. Vagrant with VirtualBox is heavier and slower to provision, and less portable to CI. CROPS is the official solution but wraps the environment in an extra abstraction layer — using a plain Dockerfile keeps things transparent and gives the team direct control over what is installed.

---

## Why these layers

The six external layers in `bblayers.conf` are the minimum required set for this target. `poky/meta` is OpenEmbedded-Core and is mandatory for any Yocto build — it provides the toolchain, kernel, and base userspace. `poky/meta-poky` and `poky/meta-yocto-bsp` are required dependencies of the Poky distribution configuration. `meta-openembedded/meta-oe` provides the extended package collection needed for Weston and the display stack. `meta-openembedded/meta-python` covers Python package recipes required by build tools and runtime components. `meta-raspberrypi` is the RPi4 BSP layer — without it, Yocto has no knowledge of RPi4 hardware, kernel configuration, GPU firmware, or device tree.

The community `meta-flutter` layer was evaluated and explicitly excluded because it attempts a full Flutter engine build from source, which conflicts with the project constraint to use prebuilt engine artifacts. Writing a custom BSP instead of using `meta-raspberrypi` was not considered a real option — it would take weeks to replicate what the layer already provides. `meta-openembedded/meta-networking` was noted as available but is outside the PoC scope and can be added if network functionality is required later.

---

## Why a custom layer — meta-flutter-poc

Beyond the external layers, the project requires a custom layer called `meta-flutter-poc`. This is where all project-specific content lives — it keeps application recipes cleanly separated from upstream BSP and distro layers, making the project-specific work independently reviewable and versionable.

The layer contains three components. The image recipe (`flutter-poc-image.bb`) extends `core-image-weston` and declares what goes into the final image, acting as the single point of truth for image contents. The Flutter engine recipe (`flutter-engine.bb`) packages the prebuilt engine artifacts for aarch64 — specifically `libflutter_engine.so` and `icudtl.dat` downloaded directly from Google's infra using the engine SHA that corresponds to the Flutter SDK version the team is using (Flutter 3.32.6, engine SHA `72f2b18bb094f92f62a3113a8075240ebb59affa`). The engine SHA is pinned explicitly in the recipe so that the build is fully reproducible and tied to a specific, known-good Flutter version. A timer app recipe will be added once the Dart application is delivered by the Flutter developer on the team.

The alternative of putting application recipes directly into an existing layer was not done because it would mix project-specific content with upstream layer content, making future maintenance and layer updates harder to manage.

---

## Why sstate-cache and DL_DIR as persistent Docker volumes

Yocto's sstate cache records the output of every build task against a hash of its inputs. When inputs have not changed, the task result is restored from cache rather than recomputed. Without this, every container session triggers a full rebuild from scratch, which takes 2-4 hours on a cold build. Mounting the sstate cache and the download cache as named Docker volumes means they persist across container restarts and can be pre-populated by one team member and shared with others, eliminating redundant compilation across the team.

The alternative of bind-mounting to a fixed host path works technically but requires every developer to have the same directory structure on their machine. A remote sstate mirror on something like S3 is the right approach for a production CI/CD pipeline but introduces an external service dependency that is unnecessary for local development on a four-week project.

---

## Why BB_NUMBER_THREADS = 4 and PARALLEL_MAKE = -j 4

BitBake executes build tasks in parallel across packages. Setting the thread count to 4 gives a reasonable baseline for a 4-core machine and ensures consistent behaviour across the team rather than relying on Yocto's conservative defaults. Each developer should adjust this to match their machine's core count — `nproc` gives the right value. Shell expansion like `$(nproc)` cannot be used directly in `local.conf` because Yocto does not evaluate shell expressions there; the value must be a static integer.

---

## Why ENABLE_UART = 1

UART gives a serial console on RPi4 accessible from the very first kernel message, before the network stack or display pipeline is initialized. During physical device bring-up in week four, this is the primary debug channel — it requires only a USB-to-TTL adapter and works regardless of whether Weston has started or whether the board has a network address. Relying solely on HDMI requires a display connected at all times. Relying on SSH requires a fully booted system with network configured, which is not guaranteed during early hardware debugging.

---

## Why Wayland/Weston and not X11

Flutter on embedded Linux supports multiple display backends. Wayland with Weston is the recommended path for RPi4 because Flutter has a native Wayland backend, Weston is a lightweight compositor designed for embedded use, and the entire stack avoids the overhead of X11. X11 is available as a fallback for QEMU development sessions where display forwarding over SSH is convenient, but it is not used on the physical device. DRM/KMS direct rendering without a compositor is also possible with Flutter but requires more configuration and offers no practical advantage for a PoC.

---

*Reference: https://docs.yoctoproject.org/brief-yoctoprojectqs/index.html*
