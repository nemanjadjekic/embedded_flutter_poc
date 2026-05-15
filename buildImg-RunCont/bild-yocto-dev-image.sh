#!/usr/bin/env bash
set -e

IMAGE_NAME="yocto-buildenv:v1"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" &> /dev/null && pwd)"
readonly SCRIPT_DIR

echo "[INFO] Building image: ${IMAGE_NAME}"

docker build \
  -t "${IMAGE_NAME}" \
  -f "${SCRIPT_DIR}/yocto-development.Dockerfile" \
  "${SCRIPT_DIR}"

echo "[INFO] Build finished."
echo "[INFO] You can now run: run-yocto-dev-env.sh"