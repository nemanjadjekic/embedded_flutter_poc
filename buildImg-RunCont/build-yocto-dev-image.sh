#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"
readonly SCRIPT_DIR

# Image tagging scheme: DATE + short git hash
# Example: yocto-buildenv:20260517-35f1c9e
DATE_TAG="$(date +%Y%m%d)"
GIT_SHA="$(git -C "${SCRIPT_DIR}/.." rev-parse --short HEAD 2>/dev/null || echo "nogit")"
IMAGE_NAME="yocto-buildenv:${DATE_TAG}-${GIT_SHA}"

echo "[INFO] Target image: ${IMAGE_NAME}"

# Guard: do not rebuild if image with this tag already exists
if docker image inspect "${IMAGE_NAME}" >/dev/null 2>&1; then
  echo "[INFO] Image already exists. Skipping build."
  exit 0
fi

echo "[INFO] Building image..."
docker build \
  -t "${IMAGE_NAME}" \
  -f "${SCRIPT_DIR}/yocto-development.Dockerfile" \
  "${SCRIPT_DIR}"

echo "[INFO] Build finished."
echo "[INFO] You can now run: run-yocto-dev-env.sh"
