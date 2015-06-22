#!/bin/sh
# build.sh <app> <version> — build, tag, optional push
set -eu

APP=${1:?usage: build.sh <app> <version>}
VER=${2:?usage: build.sh <app> <version>}
REG=${REG:-registry.local:5000}

echo ">> docker build -t ${REG}/${APP}:${VER} ."
docker build -t "${REG}/${APP}:${VER}" .

echo ">> tag latest"
docker tag "${REG}/${APP}:${VER}" "${REG}/${APP}:latest"

if [ "${PUSH:-0}" = "1" ]; then
    echo ">> push"
    docker push "${REG}/${APP}:${VER}"
    docker push "${REG}/${APP}:latest"
fi
