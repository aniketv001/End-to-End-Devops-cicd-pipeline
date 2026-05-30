#!/bin/bash
set -e

echo "Applying Kubernetes Namespace..."
kubectl apply -f k8s/namespace.yaml

echo "Deploying Application..."
kubectl apply -f k8s/deployment.yaml

echo "Deploying Service..."
kubectl apply -f k8s/service.yaml

echo "Deployment applied successfully."
