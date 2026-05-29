#!/bin/bash
# Kubernetes Practice Commands — Run step by step

echo "=== Step 1: Check cluster ==="
kubectl cluster-info
kubectl get nodes

echo ""
echo "=== Step 2: Deploy all resources ==="
kubectl apply -f k8s/

echo ""
echo "=== Step 3: Check status ==="
kubectl get all -n my-app

echo ""
echo "=== Step 4: Pod details ==="
kubectl get pods -n my-app -o wide
kubectl describe pod -n my-app -l app=my-web-app

echo ""
echo "=== Step 5: View logs ==="
kubectl logs -n my-app -l app=my-web-app --tail=20

echo ""
echo "=== Step 6: Access the app locally ==="
kubectl port-forward -n my-app svc/my-web-app-svc 8080:80 &
echo "Open: http://localhost:8080"

echo ""
echo "=== Step 7: Scale up ==="
kubectl scale deployment my-web-app -n my-app --replicas=4
kubectl get pods -n my-app -w

echo ""
echo "=== Step 8: Rolling update ==="
kubectl set image deployment/my-web-app -n my-app web=nginx:1.25
kubectl rollout status deployment/my-web-app -n my-app

echo ""
echo "=== Step 9: Rollback ==="
kubectl rollout undo deployment/my-web-app -n my-app
kubectl rollout history deployment/my-web-app -n my-app

echo ""
echo "=== Step 10: Clean up ==="
# kubectl delete namespace my-app
