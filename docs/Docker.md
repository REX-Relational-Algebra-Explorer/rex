# Docker

REX runs entirely in the browser, so the production image is just the built website served by nginx. It is built in stages, and only the finished static files end up in the final image.

## To build and run
From the root of the project:
```
bash scripts/run_docker.sh
```
Then open http://localhost:8080. To use a different port, pass it as an argument: `bash scripts/run_docker.sh 3000`.

Changes to the code are not picked up while the container is running. Stop it with Ctrl+C and run the script again, or use `npm run dev` in `website` while developing.

## Stages of the Docker build
**Stage 1 (`wasm`):** Compile the C++ engine in `ra-engine` to WebAssembly with Emscripten

**Stage 2 (`web`):** Install the npm dependencies and build the website with Node/Vite

**Stage 3 (`runtime`):** Serve the static files with nginx, as a non-root user on port 8080

## Files
- `docker/Dockerfile`: the stages above
- `docker/nginx.conf`: compression and caching settings
- `docker/Dockerfile.dockerignore`: the list of files the build is allowed to use. If the Dockerfile needs to copy something new, add it here too.

## Building only the WASM files
`bash scripts/build_wasm_docker.sh` rebuilds `website/src/wasm` using Emscripten from Docker, so you don't have to install it.

## Changing the Emscripten version
Update all of these together. A build fails if its version doesn't match `.emscripten-version`.
- `.emscripten-version`
- `docker/Dockerfile`
- `.github/workflows/ci.yml`
- `.github/workflows/cd.yml`

### References
* [Getting Started with Docker](https://docs.docker.com/learn/paths/get-started-with-docker-containers/)
* [Multi-stage builds](https://docs.docker.com/build/building/multi-stage/)
