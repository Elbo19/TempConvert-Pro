#!/bin/bash

# Alternative Deployment script using local Docker builds
# Project ID: pristine-skein-485913-i9

set -e

PROJECT_ID="pristine-skein-485913-i9"
REGION="us-central1"
CLUSTER_NAME="tempconv-cluster"

echo "========================================="
echo "TempConv Kubernetes Deployment Script"
echo "Using Local Docker Builds"
echo "========================================="
echo ""

# Step 1: Set the project
echo "Step 1: Setting GCP project..."
gcloud config set project $PROJECT_ID

# Step 2: Build Backend Docker image locally
echo ""
echo "Step 2: Building Backend Docker image locally..."
cd backend
docker build -t gcr.io/$PROJECT_ID/tempconv-backend:latest .
echo "Pushing Backend image to GCR..."
docker push gcr.io/$PROJECT_ID/tempconv-backend:latest
cd ..

# Step 3: Build Frontend Docker image locally
echo ""
echo "Step 3: Building Frontend Docker image locally..."
cd frontend
docker build -t gcr.io/$PROJECT_ID/tempconv-frontend:latest .
echo "Pushing Frontend image to GCR..."
docker push gcr.io/$PROJECT_ID/tempconv-frontend:latest
cd ..

# Step 4: Create GKE cluster (skip if already exists)
echo ""
echo "Step 4: Creating GKE cluster (if not exists)..."
if ! gcloud container clusters describe $CLUSTER_NAME --region=$REGION &> /dev/null; then
    echo "Creating new GKE cluster..."
    gcloud container clusters create $CLUSTER_NAME \
        --region=$REGION \
        --num-nodes=2 \
        --machine-type=e2-medium \
        --enable-autoscaling \
        --min-nodes=1 \
        --max-nodes=3
    echo "Cluster created successfully!"
else
    echo "Cluster already exists, skipping creation."
fi

# Step 5: Get cluster credentials
echo ""
echo "Step 5: Getting cluster credentials..."
gcloud container clusters get-credentials $CLUSTER_NAME --region=$REGION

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
kubectl wait --for=condition=available --timeout=300s deployment/tempconv-backend -n tempconv || true
kubectl wait --for=condition=available --timeout=300s deployment/tempconv-frontend -n tempconv || true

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
echo "kubectl get service tempconv-frontend-service -n tempconv -w"
echo ""
echo "Note: It may take a few minutes for the LoadBalancer to assign an external IP."
echo ""
echo "To view logs:"
echo "kubectl logs -f deployment/tempconv-backend -n tempconv"
echo "kubectl logs -f deployment/tempconv-frontend -n tempconv"
