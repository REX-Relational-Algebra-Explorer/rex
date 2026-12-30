#!/usr/bin/env bash

CPP_DIR="ra-engine"
WEB_DIR="website"
OUT_DIR="${WEB_DIR}"/src/wasm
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