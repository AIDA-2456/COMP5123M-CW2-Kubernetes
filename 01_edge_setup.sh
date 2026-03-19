#!/bin/bash
# Edge Environment Setup (K3s)

# 1. Deploy NGINX VNF
kubectl create deployment nginx --image=nginx
kubectl expose deployment nginx --type=NodePort --port=80

# 2. Install Monitoring Stack (with WSL rootfs bypass)
helm install monitoring prometheus-community/kube-prometheus-stack \
  --set prometheus.prometheusSpec.retention=6h \
  --set prometheus-node-exporter.hostRootFsMount.enabled=false

# 3. Port Forwarding for Testing and Monitoring
kubectl port-forward svc/nginx 8081:80 &
kubectl port-forward svc/monitoring-grafana 3000:80 &
