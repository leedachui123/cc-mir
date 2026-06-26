#!/bin/bash
set -e

REGISTRY="117.72.9.106:5000"
IMAGE_NAME="${REGISTRY}/cc-mir"
IMAGE_TAG="${1:-latest}"
CONTAINER_NAME="cc-mir"

# 如果同名容器已存在，先停掉并删除
if docker ps -a --format '{{.Names}}' | grep -q "^${CONTAINER_NAME}$"; then
    echo "=== Removing existing container: ${CONTAINER_NAME} ==="
    docker rm -f "${CONTAINER_NAME}"
fi

echo "=== Starting container: ${CONTAINER_NAME} ==="
docker run -it --name "${CONTAINER_NAME}" \
    -v "${PWD}:/workspace" \
    -e CLAUDE_CODE_API_KEY="${CLAUDE_CODE_API_KEY:-}" \
    "${IMAGE_NAME}:${IMAGE_TAG}"
