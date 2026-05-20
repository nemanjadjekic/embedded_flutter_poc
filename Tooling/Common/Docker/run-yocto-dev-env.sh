#!/usr/bin/env bash
# ---------------------------------------
# Runs Yocto development environment
# ---------------------------------------
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &> /dev/null && pwd)"

DOCKER_COMPOSE_PATH="${SCRIPT_DIR}/docker-compose-yocto.yml"
SERVICE_NAME="yocto-dev"

export DOCKER_IMAGE_NAME="yocto-buildenv-image"

echo "[INFO] Running container from image: ${DOCKER_IMAGE_NAME}:latest"

docker compose \
    -f "${DOCKER_COMPOSE_PATH}" \
    run --rm "${SERVICE_NAME}"
