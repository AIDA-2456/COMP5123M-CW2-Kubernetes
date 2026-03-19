# COMP5123M - Coursework 2: Cloud and Edge Network Functions

This repository contains the deployment scripts and troubleshooting logs for evaluating Kubernetes performance in simulated cloud (Minikube) and edge (K3s) environments. 

## Repository Structure
* **`scripts/`**: Contains the bash commands used to provision the clusters, deploy the NGINX Virtual Network Function (VNF), configure the Prometheus/Grafana monitoring stack, and execute the load tests.
* **`GenAI_troubleshooting.md`**: Documents the use of Generative AI in an assistive troubleshooting role to resolve configuration and deployment errors during the experiment.

## Technologies Used
* **Orchestration**: Minikube (Cloud), K3s (Edge)
* **VNF**: NGINX
* **Monitoring**: Prometheus, Grafana (kube-prometheus-stack)
* **Load Generation**: `wrk`
