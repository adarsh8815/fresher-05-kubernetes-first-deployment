# Project 5: Kubernetes — First Deployment

## What You Will Learn
- Core Kubernetes objects: Pod, Deployment, Service
- ConfigMap and Secret management
- Horizontal Pod Autoscaler (HPA)
- Rolling updates and rollbacks
- Essential kubectl commands

## Files in This Project

| File | Resource | Purpose |
|------|----------|---------|
| `01-namespace.yaml` | Namespace | Isolated environment |
| `02-deployment.yaml` | Deployment | Run 2 replicas with health checks |
| `03-service.yaml` | Service | Expose the app externally |
| `04-configmap.yaml` | ConfigMap | Store non-sensitive config |
| `05-secret.yaml` | Secret | Store sensitive credentials |
| `06-hpa.yaml` | HPA | Auto-scale from 2 to 10 pods |

## How to Run

### Prerequisites
```bash
# Install Minikube (local Kubernetes)
# https://minikube.sigs.k8s.io/docs/start/
minikube start
kubectl cluster-info
```

### Deploy
```bash
git clone https://github.com/adarsh8815/fresher-05-kubernetes-first-deployment
cd fresher-05-kubernetes-first-deployment

kubectl apply -f k8s/
kubectl get all -n my-app

kubectl port-forward -n my-app svc/my-web-app-svc 8080:80
open http://localhost:8080
```

### Essential kubectl Commands
```bash
kubectl get pods -n my-app                    # List pods
kubectl get pods -n my-app -o wide            # With IP and node
kubectl describe pod <name> -n my-app         # Full details
kubectl logs <pod-name> -n my-app             # View logs
kubectl logs -f <pod-name> -n my-app          # Follow logs
kubectl exec -it <pod-name> -n my-app -- sh   # Shell access
kubectl scale deployment my-web-app -n my-app --replicas=5
kubectl set image deployment/my-web-app -n my-app web=nginx:1.25
kubectl rollout undo deployment/my-web-app -n my-app
kubectl delete -f k8s/
```

## Kubernetes vs Docker

| Feature | Docker | Kubernetes |
|---------|--------|------------|
| Purpose | Run containers | Manage containers at scale |
| Scaling | Manual | Automatic (HPA) |
| Self-healing | No | Yes (auto-restart) |
| Load balancing | Manual | Built-in |
| Use case | Development | Production clusters |

## Resume Line
> "Deployed containerized application on Kubernetes with Deployment, Service, ConfigMap, Secrets, and HPA for auto-scaling (2–10 pods). Performed rolling updates and rollbacks using kubectl."
