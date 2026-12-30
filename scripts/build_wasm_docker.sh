#!/usr/bin/env bash
set -euo pipefail

# Builds the wasm module into website/src/wasm using Emscripten from Docker,
# so Docker is the only thing you need installed.
# The first run downloads the Emscripten image (about 870 MB); later runs reuse it.

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
ROOT_DIR="$(cd -- "${SCRIPT_DIR}/.." && pwd -P)"
VERSION="$(tr -d '[:space:]' < "${ROOT_DIR}/.emscripten-version")"

# -u makes the output files belong to you instead of root
docker run --rm \
    -u "$(id -u):$(id -g)" \
    -v "${ROOT_DIR}:/src" \
    "emscripten/emsdk:${VERSION}" \
    bash /src/scripts/build_wasm.sh
