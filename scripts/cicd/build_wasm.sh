#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
ROOT_DIR="$(cd -- "${SCRIPT_DIR}/../.." && pwd -P)"

# declare directory paths
CPP_DIR="${ROOT_DIR}/ra-engine"
WEB_DIR="${ROOT_DIR}/website"
OUT_DIR="${WEB_DIR}/src/wasm"

# check if the output directory exists
mkdir -p "${OUT_DIR}"

# compile all cpp code into a wasm module
# -o writes to /src/wasm in the website directory
echo "building wasm module"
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