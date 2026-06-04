#!/bin/bash

if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    echo "ERROR: This script must be sourced."
    echo "Use:"
    echo "    source env.sh [qemu|rpi4]"
    exit 1
fi

TARGET=${1:-qemu}

case "$TARGET" in
    qemu)
        MACHINE_NAME="qemuarm64"
        ;;
    rpi4)
        MACHINE_NAME="raspberrypi4-64"
        ;;
    *)
        echo "Unknown target: $TARGET"
        return 1
        ;;
esac

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

export FLUTTER_HOME=/opt/flutter
export PUB_CACHE=/opt/pub-cache
export PATH=$FLUTTER_HOME/bin:$PATH

source "$ROOT_DIR/sources/poky/oe-init-build-env" "$ROOT_DIR/build"

# layers
bitbake-layers add-layer "$ROOT_DIR/sources/meta-openembedded/meta-oe" 2>/dev/null || true
bitbake-layers add-layer "$ROOT_DIR/sources/meta-openembedded/meta-python" 2>/dev/null || true
bitbake-layers add-layer "$ROOT_DIR/sources/meta-openembedded/meta-networking" 2>/dev/null || true
bitbake-layers add-layer "$ROOT_DIR/sources/meta-flutter" 2>/dev/null || true
bitbake-layers add-layer "$ROOT_DIR/sources/meta-raspberrypi" 2>/dev/null || true
bitbake-layers add-layer "$ROOT_DIR/meta-timer-app" 2>/dev/null || true

cat > conf/local.conf <<EOF
MACHINE = "${MACHINE_NAME}"

PACKAGE_CLASSES = "package_rpm"

DISTRO_FEATURES:append = " wayland usrmerge opengl systemd pam"

MACHINE_FEATURES:remove = "wifi bluetooth"

VIRTUAL-RUNTIME_init_manager = "systemd"

BB_NUMBER_THREADS = "$(nproc)"
PARALLEL_MAKE = "-j$(nproc)"

LICENSE_FLAGS_ACCEPTED = "commercial synaptics-killswitch"

EXTRA_IMAGE_FEATURES += "ssh-server-openssh debug-tweaks"

INHERIT += "extrausers"
EXTRA_USERS_PARAMS = "usermod -P '' root;"

PACKAGECONFIG:append:pn-qemu-system-native = " sdl"

EOF

echo "Configured MACHINE=${MACHINE_NAME}"
