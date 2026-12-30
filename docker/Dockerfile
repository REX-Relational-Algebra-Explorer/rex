# syntax=docker/dockerfile:1
# check=skip=FromPlatformFlagConstDisallowed

# Production image for REX. Build from the repository root:
#   docker build -f docker/Dockerfile -t rex .
#   docker run --rm -p 8080:8080 rex

## Stage 1 - compile the C++ engine to WebAssembly
# Must match .emscripten-version (build_wasm.sh checks it), as must ci.yml and cd.yml.
# The output is architecture independent, so this stage can always run on amd64.
FROM --platform=linux/amd64 emscripten/emsdk:7.0.0 AS wasm
WORKDIR /app
COPY .emscripten-version ./
COPY scripts/build_wasm.sh scripts/
COPY ra-engine/ ra-engine/
RUN bash scripts/build_wasm.sh /app/out

## Stage 2 - build the website bundle
FROM --platform=$BUILDPLATFORM node:24-alpine AS web
WORKDIR /app
# Install dependencies first so this layer is cached until the lockfile changes
COPY website/package.json website/package-lock.json ./
RUN npm ci
COPY website/ ./
COPY --from=wasm /app/out/ src/wasm/
# vite.config.ts uses /rex/ for GitHub Pages; the container serves from the root
RUN npm run build -- --base=/

## Stage 3 - serve the static files as a non-root user
FROM nginxinc/nginx-unprivileged:stable-alpine AS runtime
COPY docker/nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=web /app/dist/ /usr/share/nginx/html/
EXPOSE 8080
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s \
    CMD wget -q -O /dev/null http://127.0.0.1:8080/ || exit 1
