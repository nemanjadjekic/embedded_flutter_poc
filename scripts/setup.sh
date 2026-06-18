#!/usr/bin/env bash
# =============================================================
# init-yocto.sh — Embedded Flutter POC
# Clones Yocto layers (scarthgap) and drops into build shell.
# Run once after cloning the repo.
# Usage: ./scripts/init-yocto.sh
# =============================================================
set -euo pipefail

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

info()    { echo -e "${GREEN}[INFO]${NC} $1"; }
warning() { echo -e "${YELLOW}[WARN]${NC} $1"; }
error()   { echo -e "${RED}[ERROR]${NC} $1"; exit 1; }

# Root of the repo (one level up from scripts/)
WORKDIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "${WORKDIR}"


# 1. Clone Yocto layers if not present

clone_if_missing() {
    local url="$1"
    local dir="$2"
    if [ ! -d "${WORKDIR}/${dir}/.git" ]; then
        info "Cloning ${dir}..."
        git clone "${url}" --branch scarthgap --depth=1 "${WORKDIR}/${dir}"
    else
        info "${dir} already present, skipping."
    fi
}

info "Fetching Yocto layers (scarthgap)..."
clone_if_missing "https://git.yoctoproject.org/poky"                 "poky"
clone_if_missing "https://github.com/openembedded/meta-openembedded" "meta-openembedded"
clone_if_missing "https://github.com/agherzan/meta-raspberrypi"      "meta-raspberrypi"


# 2. Create cache directories

mkdir -p "${WORKDIR}/downloads"
mkdir -p "${WORKDIR}/sstate-cache"
info "Cache directories ready."


# 3. Source Yocto environment

info "Sourcing Yocto build environment..."

set +u
source "${WORKDIR}/poky/oe-init-build-env" "${WORKDIR}/build"
set -u

# 4. Write bblayers.conf

cat > "${WORKDIR}/build/conf/bblayers.conf" << EOF
POKY_BBLAYERS_CONF_VERSION = "2"

BBPATH = "\${TOPDIR}"
BBFILES ?= ""

BBLAYERS ?= " \\
  ${WORKDIR}/poky/meta \\
  ${WORKDIR}/poky/meta-poky \\
  ${WORKDIR}/poky/meta-yocto-bsp \\
  ${WORKDIR}/meta-openembedded/meta-oe \\
  ${WORKDIR}/meta-openembedded/meta-python \\
  ${WORKDIR}/meta-raspberrypi \\
  ${WORKDIR}/meta-flutter-poc \\
  "
EOF


# 5. Append project settings to local.conf (only once)

if ! grep -q "Flutter POC settings" "${WORKDIR}/build/conf/local.conf" 2>/dev/null; then
    cat >> "${WORKDIR}/build/conf/local.conf" << EOF

# --- Flutter POC settings ---
MACHINE = "qemuarm64"
DL_DIR = "${WORKDIR}/downloads"
SSTATE_DIR = "${WORKDIR}/sstate-cache"
BB_NUMBER_THREADS = "4"
PARALLEL_MAKE = "-j 4"
ENABLE_UART = "1"
EOF
    info "local.conf updated."
else
    info "local.conf already configured, skipping."
fi


# Done — already inside build/ thanks to oe-init-build-env

echo ""
echo "  Yocto environment ready (Scarthgap 5.0 | qemuarm64)"
echo ""
echo "  Build image:   bitbake flutter-poc-image"
echo "  Build weston:  bitbake core-image-weston"
echo "  Run QEMU:      runqemu qemuarm64 nographic nonetwork"
echo ""
exec bash
