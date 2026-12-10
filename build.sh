#!/bin/bash
set -e

ENV=${1:-dev}                      # dev or prod
DOCKER_USER="prakashraju2402"
IMAGE="$DOCKER_USER/$ENV"
TAG=${2:-latest}

echo "Building image: $IMAGE:$TAG"
docker build -t "$IMAGE:$TAG" .
echo "Build complete: $IMAGE:$TAG"
