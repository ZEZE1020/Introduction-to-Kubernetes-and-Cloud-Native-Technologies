# Project 01: Hello Kubernetes

> **Module Reference**: 01-Introduction & 03-Basics  
> **Estimated Time**: 20-30 minutes  
> **Difficulty**: Beginner

## Objectives

By the end of this project, you will be able to:

- [ ] Create your first Kubernetes Pod using YAML manifests
- [ ] Use kubectl to apply, inspect, and manage basic Kubernetes resources
- [ ] View container logs and understand Pod lifecycle
- [ ] Delete resources and clean up your cluster

## Prerequisites

- Minikube or similar Kubernetes cluster running
- kubectl configured and connected to your cluster
- Basic understanding of containers and YAML syntax

## Verify Prerequisites

Before starting, run these commands to ensure your environment is ready:

```bash
# Check cluster connectivity
kubectl cluster-info

# Verify you can list nodes
kubectl get nodes

# Check if you have necessary permissions
kubectl auth can-i create pods
```

Expected output: All commands should succeed without errors.

## Lab Instructions

### Step 1: Create Your First Pod

**Objective**: Create a simple Pod running an nginx web server

**Instructions**:
1. Examine the Pod manifest in `manifests/hello-pod.yaml`
2. Apply the manifest to create the Pod
3. Verify the Pod is running

**Commands**:
```bash
# Navigate to the project directory
cd /workspaces/Introduction-to-Kubernetes-and-Cloud-Native-Technologies/projects/01-hello-kubernetes

# Look at the Pod manifest
cat manifests/hello-pod.yaml

# Apply the manifest to create the Pod
kubectl apply -f manifests/hello-pod.yaml

# Check if the Pod is running
kubectl get pods
```

**Expected Result**: You should see a Pod named `hello-kubernetes` with status `Running`.

### Step 2: Inspect Your Pod

**Objective**: Learn how to gather information about running Pods

**Commands**:
```bash
# Get detailed information about the Pod
kubectl describe pod hello-kubernetes

# Check the Pod's labels and other metadata
kubectl get pod hello-kubernetes -o wide

# View the Pod in YAML format
kubectl get pod hello-kubernetes -o yaml
```

**Expected Result**: You'll see detailed information about your Pod including its status, IP address, and events.

### Step 3: View Container Logs

**Objective**: Access the logs from the container running inside your Pod

**Commands**:
```bash
# View the logs from the nginx container
kubectl logs hello-kubernetes

# Follow the logs in real-time (press Ctrl+C to stop)
kubectl logs -f hello-kubernetes
```

**Expected Result**: You should see nginx startup logs and access logs.

### Step 4: Access Your Application

**Objective**: Connect to the web server running inside your Pod

**Commands**:
```bash
# Port forward to access the nginx server
kubectl port-forward pod/hello-kubernetes 8080:80

# In a new terminal, test the connection
curl http://localhost:8080
```

**Expected Result**: You should see the default nginx welcome page HTML.

### Step 5: Execute Commands in the Pod

**Objective**: Learn how to run commands inside a running container

**Commands**:
```bash
# Execute a command inside the Pod
kubectl exec hello-kubernetes -- nginx -v

# Start an interactive shell session
kubectl exec -it hello-kubernetes -- /bin/bash

# Inside the container, try these commands:
# ls /usr/share/nginx/html/
# cat /usr/share/nginx/html/index.html
# exit
```

**Expected Result**: You can run commands and explore the filesystem inside the container.

## Verification

Run the automated verification script:

```bash
cd tests/
./verify.sh
```

Or verify manually:

```bash
# Check that the Pod exists and is running
kubectl get pod hello-kubernetes

# Verify the Pod responds to HTTP requests
kubectl port-forward pod/hello-kubernetes 8080:80 &
sleep 5
curl -s http://localhost:8080 | grep "Welcome to nginx"
pkill -f "kubectl port-forward"
```

**Success Criteria**:
- [ ] Pod `hello-kubernetes` exists and is in `Running` status
- [ ] Pod responds to HTTP requests on port 80
- [ ] You can view logs from the nginx container
- [ ] You can execute commands inside the Pod

## Clean Up

When you're finished with the lab:

```bash
# Delete the Pod
kubectl delete -f manifests/hello-pod.yaml

# Verify the Pod is deleted
kubectl get pods
```

## Extension Exercises

Ready to challenge yourself? Try these optional exercises to deepen your understanding:

1. **Modify the Pod**: Edit the YAML to use a different image like `httpd:alpine` and observe how it behaves differently
2. **Add Resource Limits**: Add CPU and memory limits to your Pod specification and see how they affect scheduling
3. **Multiple Containers**: Create a Pod with two containers (nginx + a sidecar container) - research multi-container patterns
4. **Custom HTML**: Mount a custom HTML file into the nginx container using a ConfigMap
5. **Health Checks**: Add liveness and readiness probes to make your Pod production-ready

**Challenge**: Can you create a Pod that serves your own custom web page? Research ConfigMaps and volume mounts!

## Troubleshooting

### Common Issues

**Issue**: Pod is stuck in `Pending` status
**Solution**: Check if your cluster has enough resources with `kubectl describe pod hello-kubernetes`

**Issue**: Pod is in `CrashLoopBackOff` status  
**Solution**: Check the logs with `kubectl logs hello-kubernetes` to see what's causing the crash

**Issue**: Port forwarding fails
**Solution**: Make sure no other process is using port 8080, or try a different port like `kubectl port-forward pod/hello-kubernetes 9090:80`

### Debug Commands

```bash
# See detailed Pod information and events
kubectl describe pod hello-kubernetes

# View container logs
kubectl logs hello-kubernetes

# Check recent cluster events
kubectl get events --sort-by=.metadata.creationTimestamp
```

## Key Concepts Reinforced

This lab reinforces these concepts from the course modules:

- **Pods**: The basic execution unit in Kubernetes, containing one or more containers
- **YAML Manifests**: Declarative way to define Kubernetes resources
- **kubectl**: The primary tool for interacting with Kubernetes clusters
- **Container Lifecycle**: How containers start, run, and can be inspected

## Next Steps

- Review Module 03 (Basics) if Pod concepts were unclear
- Try the extension exercises above to challenge yourself
- Move on to Project 02 (Deploy a Web App) to learn about Deployments and Services
- Experiment with different container images and configurations
- Check out the [examples directory](examples/) for advanced configurations and learning ideas
- Join the Kubernetes community to share your learning journey

---

**Learning Tip**: Take time to understand each concept before moving on. The goal isn't speed—it's building solid foundational knowledge that you can build upon.