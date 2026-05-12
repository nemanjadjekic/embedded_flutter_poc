```bash
#!/bin/bash

# setup.sh — Embedded Flutter POC
# Complete Yocto + Docker setup


set -e

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

info()    { echo -e "${GREEN}[INFO]${NC} $1"; }
warning() { echo -e "${YELLOW}[WARN]${NC} $1"; }
error()   { echo -e "${RED}[ERROR]${NC} $1"; exit 1; }


# 1. Check OS


info "Checking OS..."

if [ "$(uname)" != "Linux" ]; then
    error "This script only supports Linux hosts."
fi


# 2. Install Docker if missing


if command -v docker &> /dev/null; then
    info "Docker already installed: $(docker --version)"
else
    info "Installing Docker..."

    sudo apt-get update

    sudo apt-get install -y \
        ca-certificates \
        curl \
        gnupg

    sudo install -m 0755 -d /etc/apt/keyrings

    curl -fsSL https://download.docker.com/linux/ubuntu/gpg | \
        sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg

    echo \
      "deb [arch=$(dpkg --print-architecture) \
      signed-by=/etc/apt/keyrings/docker.gpg] \
      https://download.docker.com/linux/ubuntu \
      $(. /etc/os-release && echo "$VERSION_CODENAME") stable" | \
      sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

    sudo apt-get update

    sudo apt-get install -y \
        docker-ce \
        docker-ce-cli \
        containerd.io \
        docker-buildx-plugin \
        docker-compose-plugin

    sudo usermod -aG docker "$USER"

    info "Docker installed successfully."
    warning "Log out and back in before rerunning this script."

    exit 0
fi


# 3. Check docker compose


if ! docker compose version &> /dev/null; then
    error "docker compose is not available."
fi

info "docker compose: OK"


# 4. Clone main repo


REPO_URL="https://github.com/nemanjadjekic/embedded_flutter_poc"
TARGET_DIR="poc-flutter"

if [ -d "$TARGET_DIR" ]; then
    info "Folder '$TARGET_DIR' already exists."
else
    info "Cloning repository..."
    git clone "$REPO_URL" "$TARGET_DIR"
fi

cd "$TARGET_DIR"


# 5. Build Docker image


info "Building Docker image..."
docker compose build


# 6. Create cache folders


mkdir -p downloads
mkdir -p sstate-cache


# 7. Fix permissions


info "Fixing Docker volume permissions..."

docker compose run --rm --user root yocto-builder \
    chown -R yocto:yocto \
    /home/yocto/downloads \
    /home/yocto/sstate-cache


# 8. Clone Yocto layers


info "Cloning Yocto layers..."

docker compose run --rm yocto-builder bash -c '

cd /workdir

if [ ! -d poky ]; then
    git clone git://git.yoctoproject.org/poky \
        --branch kirkstone \
        --depth=1
fi

if [ ! -d meta-openembedded ]; then
    git clone git://git.openembedded.org/meta-openembedded \
        --branch kirkstone \
        --depth=1
fi

if [ ! -d meta-raspberrypi ]; then
    git clone https://github.com/agherzan/meta-raspberrypi \
        --branch kirkstone \
        --depth=1
fi

'


# 9. Configure Yocto build


info "Generating Yocto configuration..."

docker compose run --rm yocto-builder bash -c '

su - yocto -c "

cd /workdir

source poky/oe-init-build-env build

cat > conf/bblayers.conf << EOF
POKY_BBLAYERS_CONF_VERSION = \"2\"

BBPATH = \"\${TOPDIR}\"
BBFILES ?= \"\"

BBLAYERS ?= \" \\
  /workdir/poky/meta \\
  /workdir/poky/meta-poky \\
  /workdir/poky/meta-yocto-bsp \\
  /workdir/meta-openembedded/meta-oe \\
  /workdir/meta-openembedded/meta-python \\
  /workdir/meta-raspberrypi \\
  \"
EOF

cat >> conf/local.conf << EOF

MACHINE = \"qemuarm64\"

DL_DIR = \"/home/yocto/downloads\"
SSTATE_DIR = \"/home/yocto/sstate-cache\"

BB_NUMBER_THREADS = \"4\"
PARALLEL_MAKE = \"-j 4\"

ENABLE_UART = \"1\"
EOF

"

'


# 10. Enter container


info "Setup complete."
info "Entering Yocto container..."

docker compose run --rm yocto-builder bash -c "

su - yocto -c '

cd /workdir

source poky/oe-init-build-env build

echo
echo \"Yocto environment ready.\"
echo
echo \"Build minimal image:\"
echo \"  bitbake core-image-minimal\"
echo
echo \"Build Weston image:\"
echo \"  bitbake core-image-weston\"
echo
echo \"Run QEMU:\"
echo \"  runqemu qemuarm64\"
echo

exec bash
'
"
```

