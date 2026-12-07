#!/bin/sh
set -e
REPO_ROOT=$(git rev-parse --show-toplevel)
IMAGE="edgegrid-python-unittest:$(uuidgen | tr '[:upper:]' '[:lower:]')"

echo "Building docker image: $IMAGE in $REPO_ROOT/ci"
docker build -t "$IMAGE" "$REPO_ROOT/ci"

echo "Running unit tests inside the container..."
set -x
# Run as the host user so that generated files (e.g. .tox) belong to it from the start.
# HOME must be writable for that user (pip and virtualenv caches).
docker run --rm --user "$(id -u):$(id -g)" -e HOME=/tmp -v "$REPO_ROOT":/testdir -w /testdir "$IMAGE" tox
