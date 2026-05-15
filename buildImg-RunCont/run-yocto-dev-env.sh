#!/usr/bin/env bash

# ------------------
# Runs Yocto development environment
# ------------------

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" &> /dev/null && pwd)"
readonly SCRIPT_DIR

DOCKER_COMPOSE_PATH="${SCRIPT_DIR}/docker-compose-yocto.yml"
SERVICE_NAME="yocto-dev"
IMAGE_NAME="yocto-buildenv:v1"

echo "[INFO] Starting Yocto environment..."

if ! docker image inspect "${IMAGE_NAME}" >/dev/null 2>&1; then
  echo "[WARN] Image not found. Run build script first."
fi

docker compose -f "${DOCKER_COMPOSE_PATH}" run --rm "${SERVICE_NAME}"