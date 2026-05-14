#!/usr/bin/env bash
set -euo pipefail

# Change these if you want
IMAGE_NAME="yocto-buildenv:ubuntu-22.04"
CONTAINER_NAME="yocto-buildenv"

# Directory where your Dockerfile is located (this script’s directory)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Build only if the image does not exist
if ! docker image inspect "${IMAGE_NAME}" >/dev/null 2>&1; then
  echo "Image ${IMAGE_NAME} not found. Building..."
  docker build -t "${IMAGE_NAME}" "${SCRIPT_DIR}"
else
  echo "Image ${IMAGE_NAME} already exists. Skipping build."
fi

# Run the container (interactive shell)
docker run --rm -it \
  --name "${CONTAINER_NAME}" \
  "${IMAGE_NAME}"
