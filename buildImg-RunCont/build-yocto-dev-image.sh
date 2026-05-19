#!/usr/bin/env bash
# ------------------
# Builds the Yocto development Docker image
# ------------------
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"
readonly SCRIPT_DIR

# Image tagging scheme: create two tags for the same image content:
# 1) Date tag: yocto-buildenv:YYYYMMDD
# 2) Git SHA tag: yocto-buildenv:<shortsha>
DATE_TAG="$(date +%Y%m%d)"
GIT_SHA="$(git -C "${SCRIPT_DIR}/.." rev-parse --short HEAD 2>/dev/null || echo "nogit")"

readonly IMAGE_REPO="yocto-buildenv"
readonly IMAGE_TAG_DATE="${IMAGE_REPO}:${DATE_TAG}"
readonly IMAGE_TAG_SHA="${IMAGE_REPO}:${GIT_SHA}"

echo "[INFO] Target images:"
echo "       - ${IMAGE_TAG_DATE}"
echo "       - ${IMAGE_TAG_SHA}"

# Guard: do not rebuild if the SHA-tagged image already exists locally
if docker image inspect "${IMAGE_TAG_SHA}" >/dev/null 2>&1; then
  echo "[INFO] Image already exists (${IMAGE_TAG_SHA}). Skipping build."
  exit 0
fi

DOCKER_TAGS=(
  -t "${IMAGE_TAG_DATE}"
  -t "${IMAGE_TAG_SHA}"
  -t "${IMAGE_REPO}:latest"
)

echo "[INFO] Building image..."
docker build \
  -f "${SCRIPT_DIR}/yocto-development.Dockerfile" \
  "${DOCKER_TAGS[@]}" \
  "${SCRIPT_DIR}"

echo "[INFO] Build finished."
echo "[INFO] You can now run: ./run-yocto-dev-env.sh"