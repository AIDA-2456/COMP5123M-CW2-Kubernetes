#!/bin/bash
# Cloud Environment Setup (Minikube)

# 1. Start Minikube with simulated cloud resources
minikube start --cpus=4 --memory=4096

# 2. Deploy NGINX VNF
kubectl create deployment nginx-cloud --image=nginx
kubectl expose deployment nginx-cloud --type=NodePort --port=80

# 3. Install Monitoring Stack (with WSL rootfs bypass)
helm install monitoring prometheus-community/kube-prometheus-stack \
  --set prometheus.prometheusSpec.retention=6h \
  --set prometheus-node-exporter.hostRootFsMount.enabled=false

# 4. Port Forwarding for Testing and Monitoring
kubectl port-forward svc/nginx-cloud 8082:80 &
kubectl port-forward svc/monitoring-grafana 3000:80 &
