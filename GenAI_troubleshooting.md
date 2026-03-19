# GenAI Troubleshooting Log

**Technical Opinion on the Effectiveness of GenAI:**
GenAI was highly effective as a targeted troubleshooting assistant for this coursework. It significantly accelerated the debugging process by rapidly parsing complex Kubernetes event logs. Specifically, when dealing with WSL file mounting errors, the AI quickly identified the root cause and translated it into actionable Helm configuration flags (hostRootFsMount.enabled=false) that would have otherwise required extensive manual research in the documentation.

Troubleshooting Sequence

First, an issue arose where the Grafana graphs were showing "No Data" after importing dashboard 1860. When asked how to fix the empty dashboard dropdowns and panels, GenAI suggested checking for the node-exporter pod, which was missing from the default Helm chart installation. This successfully identified the root cause of the missing metrics data and allowed the setup to proceed.

Next, a critical error occurred when the prometheus-node-exporter pod began crashing with a CreateContainerError. After providing GenAI with the kubectl describe pod logs, the AI quickly identified a WSL root mounting conflict (specifically, the error path "/" is mounted on "/"). GenAI provided a direct Helm upgrade command utilizing the flag --set prometheus-node-exporter.hostRootFsMount.enabled=false. This solution worked perfectly, allowing the pod to successfully bypass the WSL restriction and enter a "Running" state.

Finally, a connectivity issue prevented the port-forwarding of NGINX, throwing an "address already in use" error on port 8080. After pasting the exact error message into the chat, GenAI suggested modifying the port-forwarding command to map to local port 8081 (and subsequently 8082 for the cloud environment) instead. This adjustment worked immediately, allowing the wrk load test to successfully connect to the Virtual Network Function (VNF) without needing to manually hunt down and terminate background processes.
