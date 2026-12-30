#!/usr/bin/env bash
set -euo pipefail

# Builds the production image and runs it in the foreground (Ctrl+C to stop).
# Usage: bash scripts/run_docker.sh [port]    (default port: 8080)

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
ROOT_DIR="$(cd -- "${SCRIPT_DIR}/.." && pwd -P)"
IMAGE="rex"
PORT="${1:-8080}"

## Step 1 - build the image (cached layers make repeat builds fast)
echo "building the ${IMAGE} image"
docker build -f "${ROOT_DIR}/docker/Dockerfile" -t "${IMAGE}" "${ROOT_DIR}"

## Step 2 - run it; --rm removes the container once it stops
echo "REX is starting at http://localhost:${PORT} (Ctrl+C to stop)"
docker run --rm --init -p "${PORT}:8080" "${IMAGE}"
