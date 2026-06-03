#!/bin/bash

if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    echo "ERROR: This script must be sourced."
    echo "Use:"
    echo "    source env.sh"
    exit 1
fi

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

export FLUTTER_HOME=/opt/flutter
export PUB_CACHE=/opt/pub-cache
export PATH=$FLUTTER_HOME/bin:$PATH

source "$ROOT_DIR/sources/poky/oe-init-build-env" "$ROOT_DIR/build"

# Add layers (ignore if already added)
bitbake-layers add-layer "$ROOT_DIR/sources/meta-openembedded/meta-oe" 2>/dev/null || true
bitbake-layers add-layer "$ROOT_DIR/sources/meta-openembedded/meta-python" 2>/dev/null || true
bitbake-layers add-layer "$ROOT_DIR/sources/meta-openembedded/meta-networking" 2>/dev/null || true
bitbake-layers add-layer "$ROOT_DIR/sources/meta-flutter" 2>/dev/null || true
bitbake-layers add-layer "$ROOT_DIR/sources/meta-raspberrypi" 2>/dev/null || true
bitbake-layers add-layer "$ROOT_DIR/meta-timer-app" 2>/dev/null || true

cat > conf/local.conf <<EOF
#
# Machine
#
MACHINE = "qemuarm64"

#
# Packaging
#
PACKAGE_CLASSES = "package_rpm"

#
# Systemd + Wayland + OpenGL
#
DISTRO_FEATURES:append = " wayland usrmerge opengl systemd pam"

VIRTUAL-RUNTIME_init_manager = "systemd"

#
# Build settings
#
BB_NUMBER_THREADS = "$(nproc)"
PARALLEL_MAKE = "-j$(nproc)"

#
# Licensing
#
LICENSE_FLAGS_ACCEPTED = "commercial"

#
# Image features
#
EXTRA_IMAGE_FEATURES += "ssh-server-openssh"

#
# Flutter application bundle
#
FLUTTER_BUNDLE_DIR = "\${TOPDIR}/../UI/timer_app/build/linux/arm64/release/bundle"

#
# QEMU graphics
#
PACKAGECONFIG:append:pn-qemu-system-native = " sdl"

#
# Debugging
#
INHERIT += "rm_work"
EOF

echo
echo "Yocto environment initialized."
echo "Build directory: $(pwd)"
echo "Generated: conf/local.conf"
