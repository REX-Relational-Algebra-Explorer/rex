#!/usr/bin/env bash

# exits if something fails
set -e

echo "building website"

# moving into the node directory to build dist
cd website

echo "installing node dependencies"
npm ci

# moving to root to build wasm module
cd ..

# build wasm module
echo "building wasm module"
em++ ra-engine/*.cpp -o rex.js -sEXIT_RUNTIME=0 -sSTACK_SIZE=8MB -sWASM=1 -sMODULARIZE=1 -sEXPORT_ES6=1 -sENVIRONMENT=web,worker -sEXPORTED_RUNTIME_METHODS=ccall,cwrap -sEXPORTED_FUNCTIONS=_main,_bridge_addTable,_bridge_run_query,_bridge_get_result -std=c++20 -Wall -Wextra -pedantic

# move it to /website/dist
echo "moving wasm module to /website/dist"
mkdir -p website/src/wasm/
mv rex.js website/src/wasm/
mv rex.wasm website/src/wasm/

# move to /website to build frontend
cd website

# build the frontend
echo "building the react frontend"
npm run build

# all done
echo "build finished"