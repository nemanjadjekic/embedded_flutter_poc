#!/usr/bin/env bash
# ------------------
# Runs Yocto development environment
# ------------------
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"
readonly SCRIPT_DIR

readonly DOCKER_COMPOSE_PATH="${SCRIPT_DIR}/docker-compose-yocto.yml"
readonly SERVICE_NAME="yocto-dev"

# Default image tag: short git SHA (precise/reproducible).
GIT_SHA="$(git -C "${SCRIPT_DIR}/.." rev-parse --short HEAD 2>/dev/null || echo "nogit")"
: "${DOCKER_IMAGE_NAME:=yocto-buildenv:${GIT_SHA}}"

echo "[INFO] Starting Yocto environment with image: ${DOCKER_IMAGE_NAME}"

if ! docker image inspect "${DOCKER_IMAGE_NAME}" >/dev/null 2>&1; then
  echo "[WARN] Image not found locally: ${DOCKER_IMAGE_NAME}"
  echo "[WARN] Run: ./build-yocto-dev-image.sh"
fi

export DOCKER_IMAGE_NAME
docker compose -f "${DOCKER_COMPOSE_PATH}" run --rm "${SERVICE_NAME}"