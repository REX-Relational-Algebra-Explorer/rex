#!/usr/bin/env bash
set -euo pipefail

# Declaring directories
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
ROOT_DIR="$(cd -- "${SCRIPT_DIR}/.." && pwd -P)"
CPP_DIR="${ROOT_DIR}/ra-engine"

# determine if an arg was passed
ARG="${1:-}"

# if the arg is empty
if [[ -z "${ARG}" ]]; then
    OUT_DIR="${ROOT_DIR}/out/wasm"

# if the user passed a complete path
elif [[ "${ARG}" = /* ]]; then
    OUT_DIR="${ROOT_DIR}/${ARG}"

# if the user passed just a directory (no slashes)
else 
    OUT_DIR=${PWD}"/${ARG}"
fi

echo "saving build output to ${OUT_DIR}"
mkdir -p "${OUT_DIR}"

em++ "${CPP_DIR}"/*.cpp \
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