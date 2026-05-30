#!/bin/bash
set -e

IMAGE_NAME="dockerhubuser/devops-flask-app"
IMAGE_TAG="latest"

echo "Building Docker image..."
docker build -t ${IMAGE_NAME}:${IMAGE_TAG} .

echo "Docker image built successfully: ${IMAGE_NAME}:${IMAGE_TAG}"

echo "To tag for a specific version run: docker tag ${IMAGE_NAME}:${IMAGE_TAG} ${IMAGE_NAME}:v1.0.0"
echo "To push run: docker push ${IMAGE_NAME}:${IMAGE_TAG}"
