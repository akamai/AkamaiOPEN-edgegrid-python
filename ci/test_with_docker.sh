#!/bin/sh
set -e
REPO_ROOT=$(git rev-parse --show-toplevel)
IMAGE="edgegrid-python-unittest:$(uuidgen | tr '[:upper:]' '[:lower:]')"

echo "Building docker image: $IMAGE in $REPO_ROOT/ci"
docker build -t "$IMAGE" "$REPO_ROOT/ci"

echo "Running unit tests inside the container..."
set -x
# umask 0000: provide permissive access rights to files created as root on the mounted volume (fallback if chown fails).
# The container runs as root, so on exit hand everything on the mounted volume back to the host user
# (e.g. .tox), allowing the workspace to be moved or cleaned without root privileges.
CMD="umask 0000 && trap 'RC=\$?; chown -R $(id -u):$(id -g) /testdir; exit \$RC' EXIT && . ~/.profile && pyenv global 3.11 3.12 3.13 3.14 && tox"
docker run --rm -v $REPO_ROOT:/testdir -w /testdir "$IMAGE" sh -c "$CMD"
