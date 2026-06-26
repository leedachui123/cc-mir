#!/bin/bash
set -e

IMAGE_NAME="cc-mir"
IMAGE_TAG="${1:-latest}"

echo "=== Building image: ${IMAGE_NAME}:${IMAGE_TAG} ==="
docker build -t "${IMAGE_NAME}:${IMAGE_TAG}" .
echo "=== Done: ${IMAGE_NAME}:${IMAGE_TAG} ==="

# Call release script
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
"${SCRIPT_DIR}/release.sh" "${IMAGE_TAG}"
