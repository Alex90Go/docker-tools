#!/bin/sh
# logs.sh <container> — tail with level colouring
set -eu

C=${1:?usage: logs.sh <container>}

docker logs -f "$C" | sed -e \
    's/\[ERROR\]/\x1b[31m[ERROR]\x1b[0m/g' \
    -e 's/\[WARN\]/\x1b[33m[WARN]\x1b[0m/g' \
    -e 's/\[INFO\]/\x1b[32m[INFO]\x1b[0m/g'
