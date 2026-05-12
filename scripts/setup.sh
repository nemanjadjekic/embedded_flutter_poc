#!/bin/bash
# =============================================================
# setup.sh — Embedded Flutter POC
# Run this once on a new machine.
# Installs Docker, clones the repo, builds the container,
# and enters the Yocto build environment.
# =============================================================

set -e  # stop on first error

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

info()    { echo -e "${GREEN}[INFO]${NC} $1"; }
warning() { echo -e "${YELLOW}[WARN]${NC} $1"; }
error()   { echo -e "${RED}[ERROR]${NC} $1"; exit 1; }

# =============================================================
# 1. Check OS
# =============================================================
info "Checking OS..."
if [ "$(uname)" != "Linux" ]; then
    error "This script only runs on Linux (Ubuntu 22.04 / 24.04)"
fi

# =============================================================
# 2. Install Docker if not already installed
# =============================================================
if command -v docker &> /dev/null; then
    info "Docker already installed: $(docker --version)"
else
    info "Installing Docker..."

    sudo apt-get remove -y docker docker-engine docker.io containerd runc 2>/dev/null || true

    sudo apt-get update
    sudo apt-get install -y ca-certificates curl gnupg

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
        docker-ce docker-ce-cli containerd.io docker-compose-plugin

    sudo usermod -aG docker "$USER"

    info "Docker installed successfully."
    info "IMPORTANT: Log out and log back in so Docker works without sudo."
    info "Then run this script again."
    exit 0
fi

# =============================================================
# 3. Check docker compose
# =============================================================
if ! docker compose version &> /dev/null; then
    error "docker compose is not available. Please reinstall Docker."
fi
info "docker compose: OK"

# =============================================================
# 4. Clone repo if it does not exist
# =============================================================
REPO_URL="https://github.com/nemanjadjekic/embedded_flutter_poc"
TARGET_DIR="poc-flutter"

if [ -d "$TARGET_DIR" ]; then
    info "Folder '$TARGET_DIR' already exists, skipping clone."
    cd "$TARGET_DIR"
else
    info "Cloning repo into '$TARGET_DIR'..."
    git clone "$REPO_URL" "$TARGET_DIR"
    cd "$TARGET_DIR"
fi

# =============================================================
# 5. Check current branch
# =============================================================
CURRENT_BRANCH=$(git rev-parse --abbrev-ref HEAD)
info "Current branch: $CURRENT_BRANCH"
if [ "$CURRENT_BRANCH" = "main" ]; then
    warning "You are on the main branch. Switch to a feature branch before making changes:"
    warning "  git checkout feature/yocto-initial-setup"
fi

# =============================================================
# 6. Build Docker image
# =============================================================
info "Building Docker image (may take 2-3 minutes on first run)..."
docker compose build

# =============================================================
# 7. Fix permissions on Docker volumes
# =============================================================
info "Fixing permissions on Docker volumes..."
docker compose run --rm --user root yocto-builder \
    chown -R yocto:yocto /home/yocto/downloads /home/yocto/sstate-cache

# =============================================================
# 8. Enter the container
# =============================================================
info "Entering Yocto build container..."
info "Once inside, run the following commands to start a build:"
echo ""
echo "  cd /workdir"
echo "  source poky/oe-init-build-env build"
echo "  bitbake core-image-minimal"
echo ""

docker compose run yocto-builder bash -c "
    su - yocto -c '
        cd /workdir &&
        source poky/oe-init-build-env build &&
        exec bash
    '
"
