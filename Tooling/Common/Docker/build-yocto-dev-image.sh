#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &> /dev/null && pwd)"

DOCKER_COMPOSE_PATH="${SCRIPT_DIR}/docker-compose-yocto.yml"
SERVICE_NAME="yocto-dev"

export DOCKER_IMAGE_NAME="yocto-buildenv-image"

DATE_TAG="$(date +%Y%m%d)"
GIT_SHA="$(git -C "${SCRIPT_DIR}/.." rev-parse --short HEAD 2> /dev/null || echo "nogit")"

IMAGE_SHA="${DOCKER_IMAGE_NAME}:${GIT_SHA}"
readonly IMAGE_SHA

if docker image inspect "${IMAGE_SHA}" > /dev/null 2>&1; then
    echo "[INFO] Image already exists: ${IMAGE_SHA}"
    exit 0
fi

echo "[INFO] Building image..."

docker compose \
    -f "${DOCKER_COMPOSE_PATH}" \
    build "${SERVICE_NAME}"

docker tag "${DOCKER_IMAGE_NAME}:latest" "${IMAGE_SHA}"
docker tag "${DOCKER_IMAGE_NAME}:latest" "${DOCKER_IMAGE_NAME}:${DATE_TAG}"

echo "[INFO] Created tags:"
echo "  ${DOCKER_IMAGE_NAME}:latest"
echo "  ${IMAGE_SHA}"
echo "  ${DOCKER_IMAGE_NAME}:${DATE_TAG}"
