docker-tools
===========

Shell helpers I keep running around Docker, 2015.
Bash, Docker 1.8+.

Scripts
-------
    build.sh   build + tag an image, multi-arch stub
    clean.sh   prune dangling images/containers/volumes
    logs.sh    follow container logs with colour
Usage
-----

    ./build.sh myapp 1.4.0
    ./clean.sh --dry-run
    ./logs.sh myapp-web
