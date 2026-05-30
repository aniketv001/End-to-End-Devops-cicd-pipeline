#!/bin/bash
set -e

NAMESPACE="devops-demo"

echo "Verifying Pods..."
kubectl get pods -n ${NAMESPACE}

echo "Verifying Deployments..."
kubectl get deployments -n ${NAMESPACE}

echo "Verifying Services..."
kubectl get services -n ${NAMESPACE}

echo "Verification complete."
