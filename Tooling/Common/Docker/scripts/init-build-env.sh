#!/usr/bin/env bash
# Initializes Yocto build environment for this repo.
# Usage:
#   source Tooling/Common/Docker/scripts/init-build-env.sh [build_dir]
#
# IMPORTANT: must be sourced so environment variables persist in your shell.

set -e

BUILD_DIR="${1:-build}"

REPO_ROOT="$(git rev-parse --show-toplevel)"
cd "$REPO_ROOT"

echo "[init] Repo root: $REPO_ROOT"

echo "[init] Sync + update submodules..."
git submodule sync --recursive
git submodule update --init --recursive

echo "[init] Ensure build dir exists: $BUILD_DIR"
mkdir -p "$BUILD_DIR"
.
# shellcheck disable=SC1091
source "$REPO_ROOT/sources/poky/oe-init-build-env" "$REPO_ROOT/$BUILD_DIR"

echo "[init] Yocto environment ready."
echo "[init] Now run: bitbake <image-recipe>"
