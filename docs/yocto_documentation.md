# Yocto Project — Decision Log
## Embedded Flutter POC | Raspberry Pi 4

This document covers the reasoning behind the key technical decisions made during initial project setup.


## Why Kirkstone

Kirkstone is Yocto's 4.0 Long Term Support release, maintained until April 2026. The `meta-raspberrypi` layer has well-tested, stable support on Kirkstone, and the majority of community troubleshooting resources, Stack Overflow answers, and worked examples are written against this release. For a team with no prior Yocto experience and a four-week deadline, that documentation coverage is a practical advantage that outweighs any feature differences in newer releases.

The newer LTS option was Scarthgap (5.0), but `meta-raspberrypi` layer compatibility and Flutter-related community validation are less established there. Mickledore (4.2) is non-LTS with a shorter support window and no advantage for this use case. Dunfell (3.1 LTS) was the older LTS and was ruled out because its GCC 9 toolchain is incompatible with the prebuilt Flutter engine artifacts that the project depends on.



## Why Docker with Ubuntu 22.04

Kirkstone's official supported build host is Ubuntu 22.04. The team's machines run Ubuntu 24.04, which is not a supported host for this Yocto release and introduces package version mismatches that break the build in non-obvious ways. Rather than ask five developers to downgrade their OS or maintain a dual-boot setup, the build environment runs inside a Docker container based on Ubuntu 22.04. Everyone gets the same environment regardless of what is on their host machine, and the same container definition can be dropped directly into GitHub Actions for CI/CD without modification.

The alternatives were a native Ubuntu 22.04 install, WSL2, Vagrant with VirtualBox, and the official Yocto Docker wrapper called CROPS. Native install is impractical for a team with existing machines. WSL2 is supported but introduces filesystem performance penalties that make Yocto builds noticeably slower, plus path-handling edge cases that add friction. Vagrant with VirtualBox is heavier and slower to provision, and less portable to CI. CROPS is the official solution but wraps the environment in an extra abstraction layer — using a plain Dockerfile keeps things transparent and gives the team direct control over what is installed.



## Why these layers

The six layers in `bblayers.conf` are the minimum required set for this target. `poky/meta` is OpenEmbedded-Core and is mandatory for any Yocto build — it provides the toolchain, kernel, and base userspace. `poky/meta-poky` and `poky/meta-yocto-bsp` are required dependencies of the Poky distribution configuration. `meta-openembedded/meta-oe` provides the extended package collection needed for Weston and the display stack. `meta-openembedded/meta-python` covers Python package recipes required by build tools and runtime components. `meta-raspberrypi` is the RPi4 BSP layer — without it, Yocto has no knowledge of RPi4 hardware, kernel configuration, GPU firmware, or device tree.

The community `meta-flutter` layer was evaluated and explicitly excluded because it attempts a full Flutter engine build from source, which conflicts with the project constraint to use prebuilt engine artifacts. Writing a custom BSP instead of using `meta-raspberrypi` was not considered a real option — it would take weeks to replicate what the layer already provides. `meta-openembedded/meta-networking` was noted as available but is outside the PoC scope and can be added if network functionality is needed later.



## Why sstate-cache and DL_DIR as persistent Docker volumes

Yocto's sstate cache records the output of every build task against a hash of its inputs. When inputs have not changed, the task result is restored from cache rather than recomputed. Without this, every container session triggers a full rebuild from scratch, which takes 2-4 hours on a cold build. Mounting the sstate cache and the download cache as named Docker volumes means they persist across container restarts and can be pre-populated by one team member and shared with others, eliminating redundant compilation across the team.

The alternative of bind-mounting to a fixed host path works technically but requires every developer to have the same directory structure on their machine. A remote sstate mirror on something like S3 is the right approach for a production CI/CD pipeline but introduces an external service dependency that is unnecessary for local development on a four-week project.



## Why BB_NUMBER_THREADS = 4 and PARALLEL_MAKE = -j 4

BitBake executes build tasks in parallel across packages. Setting the thread count to 4 gives a reasonable baseline for a 4-core machine and ensures consistent behaviour across the team rather than relying on Yocto's conservative defaults. Each developer should adjust this to match their machine's core count — `nproc` gives the right value. Shell expansion like `$(nproc)` cannot be used directly in `local.conf` because Yocto does not evaluate shell expressions there; the value must be a static integer.



## Why ENABLE_UART = 1

UART gives a serial console on RPi4 accessible from the very first kernel message, before the network stack or display pipeline is initialized. During physical device bring-up in week four, this is the primary debug channel — it requires only a USB-to-TTL adapter and works regardless of whether Weston has started or whether the board has a network address. Relying solely on HDMI requires a display connected at all times. Relying on SSH requires a fully booted system with network configured, which is not guaranteed during early hardware debugging.



*Reference: https://docs.yoctoproject.org/brief-yoctoprojectqs/index.html*
