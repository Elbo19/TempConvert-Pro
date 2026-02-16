# Kubernetes Deployment Guide

This guide explains how to deploy the TempConv application to Google Kubernetes Engine (GKE).

## Prerequisites

1. **gcloud CLI** installed and authenticated
2. **kubectl** installed
3. **Docker** installed
4. **GCP Project**: pristine-skein-485913-i9
5. **Billing enabled** on your GCP project

## Quick Deployment

### Option 1: Automated Script

```bash
# Make the script executable
chmod +x deploy.sh

# Run the deployment script
./deploy.sh
```

### Option 2: Manual Step-by-Step

#### Step 1: Set GCP Project

```bash
gcloud config set project pristine-skein-485913-i9
```

#### Step 2: Build and Push Docker Images

```bash
# Backend
cd backend
gcloud builds submit --tag gcr.io/pristine-skein-485913-i9/tempconv-backend:latest
cd ..

# Frontend
cd frontend
gcloud builds submit --tag gcr.io/pristine-skein-485913-i9/tempconv-frontend:latest
cd ..
```

#### Step 3: Create GKE Cluster

```bash
gcloud container clusters create tempconv-cluster \
    --region=us-central1 \
    --num-nodes=2 \
    --machine-type=e2-medium \
    --enable-autoscaling \
    --min-nodes=1 \
    --max-nodes=3
```

#### Step 4: Get Cluster Credentials

```bash
gcloud container clusters get-credentials tempconv-cluster --region=us-central1
```

#### Step 5: Deploy to Kubernetes

```bash
# Create namespace
kubectl apply -f k8s/namespace.yaml

# Apply ConfigMap
kubectl apply -f k8s/configmap.yaml -n tempconv

# Deploy Backend
kubectl apply -f k8s/backend-deployment.yaml -n tempconv

# Deploy Frontend
kubectl apply -f k8s/frontend-deployment.yaml -n tempconv

# Apply Ingress (optional)
kubectl apply -f k8s/ingress.yaml -n tempconv
```

#### Step 6: Get External IP

```bash
kubectl get service tempconv-frontend-service -n tempconv
```

Wait for the `EXTERNAL-IP` to be assigned (may take a few minutes).

## Kubernetes Resources

### Deployments
- **Backend**: 2 replicas running on port 8080
- **Frontend**: 2 replicas running on port 80

### Services
- **Backend Service**: ClusterIP (internal only)
- **Frontend Service**: LoadBalancer (external access)

### Resource Limits
- **Memory**: 64Mi request, 256Mi limit
- **CPU**: 100m request, 500m limit

## Useful Commands

### View Resources

```bash
# All resources in namespace
kubectl get all -n tempconv

# Pods
kubectl get pods -n tempconv

# Services
kubectl get services -n tempconv

# Deployments
kubectl get deployments -n tempconv
```

### View Logs

```bash
# Backend logs
kubectl logs -f deployment/tempconv-backend -n tempconv

# Frontend logs
kubectl logs -f deployment/tempconv-frontend -n tempconv

# Specific pod logs
kubectl logs <pod-name> -n tempconv
```

### Scale Deployments

```bash
# Scale backend
kubectl scale deployment tempconv-backend --replicas=3 -n tempconv

# Scale frontend
kubectl scale deployment tempconv-frontend --replicas=3 -n tempconv
```

### Update Deployments

```bash
# After pushing new image
kubectl rollout restart deployment/tempconv-backend -n tempconv
kubectl rollout restart deployment/tempconv-frontend -n tempconv

# Check rollout status
kubectl rollout status deployment/tempconv-backend -n tempconv
```

### Delete Resources

```bash
# Delete all resources in namespace
kubectl delete namespace tempconv

# Delete specific deployment
kubectl delete deployment tempconv-backend -n tempconv

# Delete cluster (WARNING: This will delete everything)
gcloud container clusters delete tempconv-cluster --region=us-central1
```

## Architecture

```
                   Internet
                      |
                      v
              [Load Balancer]
                      |
        +-------------+-------------+
        |                          |
        v                          v
  [Frontend Pod 1]           [Frontend Pod 2]
  (Nginx + Flutter)          (Nginx + Flutter)
        |                          |
        +-------------+-------------+
                      |
                      v
            [Backend Service]
                      |
        +-------------+-------------+
        |                          |
        v                          v
  [Backend Pod 1]            [Backend Pod 2]
  (Go API Server)            (Go API Server)
```

## Troubleshooting

### Pods not starting

```bash
kubectl describe pod <pod-name> -n tempconv
kubectl logs <pod-name> -n tempconv
```

### Service not accessible

```bash
kubectl get endpoints -n tempconv
kubectl describe service tempconv-frontend-service -n tempconv
```

### Image pull errors

```bash
# Verify images exist in GCR
gcloud container images list --repository=gcr.io/pristine-skein-485913-i9

# Check pod events
kubectl describe pod <pod-name> -n tempconv
```

## Cost Optimization

- Use **e2-medium** machines (cost-effective)
- Enable **autoscaling** (scale down when idle)
- Set **resource limits** (prevent overconsumption)
- Delete cluster when not in use:
  ```bash
  gcloud container clusters delete tempconv-cluster --region=us-central1
  ```

## Security Best Practices

1. Use **private GKE cluster** for production
2. Enable **Workload Identity**
3. Use **Network Policies** to restrict pod communication
4. Enable **Binary Authorization**
5. Use **Secret Manager** for sensitive data

## Next Steps

1. Set up **HTTPS** with cert-manager
2. Configure **Cloud CDN** for frontend
3. Add **Cloud Monitoring** and **Logging**
4. Set up **CI/CD** with Cloud Build
5. Implement **blue-green deployments**
