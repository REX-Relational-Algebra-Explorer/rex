#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
ROOT_DIR="$(cd -- "${SCRIPT_DIR}/../.." && pwd -P)"

# declaring the website directory root
WEB_DIR="${ROOT_DIR}/website"

# exits if something fails
set -e

echo "building app"

# moving to the website dir (where the frontend is)
cd "${WEB_DIR}"

# clean installing dependencies
echo "installing node dependencies"
npm ci

# creating the production-ready bundle
echo "building app bundle" 
npm run build