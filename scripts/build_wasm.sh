#!/usr/bin/env bash
set -euo pipefail

# Declaring directories
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
ROOT_DIR="$(cd -- "${SCRIPT_DIR}/.." && pwd -P)"
CPP_DIR="${ROOT_DIR}/ra-engine"

# require the Emscripten version pinned in .emscripten-version
REQUIRED_VERSION="$(tr -d '[:space:]' < "${ROOT_DIR}/.emscripten-version")"
if ! command -v em++ > /dev/null; then
    echo "error: em++ not found, REX needs Emscripten ${REQUIRED_VERSION}" >&2
    echo "install emsdk: https://emscripten.org/docs/getting_started/downloads.html" >&2
    echo "or build with Docker instead: bash scripts/build_wasm_docker.sh" >&2
    exit 1
fi
FOUND_VERSION="$(em++ -dumpversion)"
if [[ "${FOUND_VERSION}" != "${REQUIRED_VERSION}" ]]; then
    echo "error: REX needs Emscripten ${REQUIRED_VERSION}, but em++ is ${FOUND_VERSION}" >&2
    echo "to fix it, run these from your emsdk directory:" >&2
    echo "    ./emsdk install ${REQUIRED_VERSION}" >&2
    echo "    ./emsdk activate ${REQUIRED_VERSION}" >&2
    echo "    source ./emsdk_env.sh" >&2
    echo "or build with Docker instead: bash scripts/build_wasm_docker.sh" >&2
    exit 1
fi

# determine if an arg was passed
ARG="${1:-}"

# if the arg is empty
if [[ -z "${ARG}" ]]; then
    OUT_DIR="${ROOT_DIR}/website/src/wasm"

# if the user passed a complete path
elif [[ "${ARG}" = /* ]]; then
    OUT_DIR="${ARG}"

# if the user passed just a directory (no slashes)
else 
    OUT_DIR=${PWD}"/${ARG}"
fi

echo "saving build output to ${OUT_DIR}"
mkdir -p "${OUT_DIR}"

# -ffile-prefix-map keeps local folder paths out of the output, so builds match across machines
em++ "${CPP_DIR}"/*.cpp \
    -ffile-prefix-map="${ROOT_DIR}"=. \
    -o "${OUT_DIR}"/rex.js \
    -sEXIT_RUNTIME=0 \
    -sSTACK_SIZE=8MB \
    -sWASM=1 \
    -sMODULARIZE=1 \
    -sEXPORT_ES6=1 \
    -sENVIRONMENT=web,worker \
    -sEXPORTED_RUNTIME_METHODS=ccall,cwrap \
    -sEXPORTED_FUNCTIONS=_main,_bridge_addTable,_bridge_run_query,_bridge_get_result \
    -std=c++20 \
    -Wall \
    -Wextra \
    -pedantic