#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
ROOT_DIR="$(cd -- "${SCRIPT_DIR}/.." && pwd -P)"
WEB_DIR="${ROOT_DIR}/website"
CPP_DIR="${ROOT_DIR}/ra-engine"

# Steps to building a production version of the REX app:
## 1. build wasm app in website/src/wasm
## 2. clean install
## 3. build bundle

## Step 1 - build the wasm module into website/src/wasm (the default)
echo "building wasm"
bash "${SCRIPT_DIR}/build_wasm.sh"

## Step 2 - clean install dependencies

## move to the web directory
echo "clean-installing dependencies"
cd "${WEB_DIR}"
npm ci

## Step 3
echo "building the app "
npm run build

echo "finished"