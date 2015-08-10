#!/bin/sh
# clean.sh [--dry-run] — prune old stuff
set -eu

DRY=${1:-}
run() {
    if [ "$DRY" = "--dry-run" ]; then
        echo "would: $*"
    else
        eval "$*"
    fi
}

run "docker container prune -f"
run "docker image prune -a -f"
run "docker volume prune -f"
echo "done."
