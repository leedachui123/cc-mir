#!/bin/bash
set -e

REGISTRY="117.72.9.106:5000"
IMAGE_NAME="cc-mir"
IMAGE_TAG="${1:-latest}"

LOCAL_IMAGE="${IMAGE_NAME}:${IMAGE_TAG}"
REMOTE_IMAGE="${REGISTRY}/${IMAGE_NAME}:${IMAGE_TAG}"

echo "=== Tagging: ${LOCAL_IMAGE} -> ${REMOTE_IMAGE} ==="
docker tag "${LOCAL_IMAGE}" "${REMOTE_IMAGE}"

echo "=== Pushing: ${REMOTE_IMAGE} ==="
docker push "${REMOTE_IMAGE}"

echo "=== Released: ${REMOTE_IMAGE} ==="
