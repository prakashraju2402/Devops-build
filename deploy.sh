#!/bin/bash
set -e

ENV=${1:-dev}                      # dev or prod
DOCKER_USER="prakashraju2402"
export IMAGE_NAME="$DOCKER_USER/$ENV"
export IMAGE_TAG=${2:-latest}

echo "Deploying $IMAGE_NAME:$IMAGE_TAG"
docker rm -f devops-build-app 2>/dev/null || true
docker compose pull
docker compose up -d --remove-orphans
docker image prune -f
echo "Deployed. App is running on port 80"
