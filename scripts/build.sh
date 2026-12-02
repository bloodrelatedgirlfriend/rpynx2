#!/bin/sh
# Run the Switch build in the pinned container (docker/Dockerfile).
# Works on Apple Silicon (native arm64 image) and x86-64 Linux.
#   scripts/build.sh            build dist/renpy-loader.nro
#   scripts/build.sh python     build static CPython for Switch (runtime/python)
#   scripts/build.sh renpy      build Ren'Py 8.5.3 for Switch (runtime/renpy)
#   scripts/build.sh runtime    link dist/renpy-runtime.nro
#   scripts/build.sh clean      any other make target
set -eu
cd "$(dirname "$0")/.."

if [ -n "${DEVKITPRO:-}" ] && [ -f /.dockerenv ]; then
  # Already inside the devkitPro container (set up by the workflow): build directly
  make -j4 "$@"
else
  # Local/host path: keep the original Docker-based build
  hash=$( (shasum -a 256 2>/dev/null || sha256sum) < docker/Dockerfile | cut -c1-12)
  IMAGE="rsl-build:$hash"
  docker image inspect "$IMAGE" >/dev/null 2>&1 || docker build -t "$IMAGE" docker
  docker run --rm -v "$PWD:/build/${PWD##*/}" -w "/build/${PWD##*/}" ounce-devkit make -j4 "$@"
fi
