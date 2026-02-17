#!/bin/bash

# Deployment script for TempConv application to GKE
# Project ID: pristine-skein-485913-i9

set -e

PROJECT_ID="pristine-skein-485913-i9"
REGION="us-central1"
ZONE="us-central1-a"
CLUSTER_NAME="poker-cluster"
ARTIFACT_REGISTRY="us-central1-docker.pkg.dev"
REPOSITORY="tempconv"

echo "========================================="
echo "TempConv Kubernetes Deployment Script"
echo "========================================="
echo ""

# Step 1: Set the project
echo "Step 1: Setting GCP project..."
gcloud config set project $PROJECT_ID

# Step 2: Build and push Backend Docker image
echo ""
echo "Step 2: Building and pushing Backend Docker image..."
cd backend
gcloud builds submit --tag $ARTIFACT_REGISTRY/$PROJECT_ID/$REPOSITORY/tempconv-backend:latest
cd ..

# Step 3: Build and push Frontend Docker image
echo ""
echo "Step 3: Building and pushing Frontend Docker image..."
cd frontend
gcloud builds submit --tag $ARTIFACT_REGISTRY/$PROJECT_ID/$REPOSITORY/tempconv-frontend:latest
cd ..

# Step 4: Use existing GKE cluster
echo ""
echo "Step 4: Using existing GKE cluster: $CLUSTER_NAME..."

# Step 5: Get cluster credentials
echo ""
echo "Step 5: Getting cluster credentials..."
gcloud container clusters get-credentials $CLUSTER_NAME --zone=$ZONE

# Step 6: Create namespace
echo ""
echo "Step 6: Creating namespace..."
kubectl apply -f k8s/namespace.yaml

# Step 7: Apply ConfigMap
echo ""
echo "Step 7: Applying ConfigMap..."
kubectl apply -f k8s/configmap.yaml -n tempconv

# Step 8: Deploy Backend
echo ""
echo "Step 8: Deploying Backend..."
kubectl apply -f k8s/backend-deployment.yaml -n tempconv

# Step 9: Deploy Frontend
echo ""
echo "Step 9: Deploying Frontend..."
kubectl apply -f k8s/frontend-deployment.yaml -n tempconv

# Step 10: Apply Ingress (optional)
echo ""
echo "Step 10: Applying Ingress..."
kubectl apply -f k8s/ingress.yaml -n tempconv

# Step 11: Wait for deployments
echo ""
echo "Step 11: Waiting for deployments to be ready..."
kubectl wait --for=condition=available --timeout=300s deployment/tempconv-backend -n tempconv
kubectl wait --for=condition=available --timeout=300s deployment/tempconv-frontend -n tempconv

# Step 12: Get service information
echo ""
echo "========================================="
echo "Deployment Complete!"
echo "========================================="
echo ""
echo "Services:"
kubectl get services -n tempconv
echo ""
echo "Pods:"
kubectl get pods -n tempconv
echo ""
echo "To get the external IP for frontend service:"
echo "kubectl get service tempconv-frontend-service -n tempconv"
echo ""
echo "To view logs:"
echo "kubectl logs -f deployment/tempconv-backend -n tempconv"
echo "kubectl logs -f deployment/tempconv-frontend -n tempconv"
