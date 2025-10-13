# Project 02: Deploy a Web App

> **Module Reference**: 03-Basics & 04-Deploy  
> **Estimated Time**: 45-60 minutes  
> **Difficulty**: Beginner

## Objectives

By the end of this project, you will be able to:

- [ ] Create and manage Kubernetes Deployments
- [ ] Understand the difference between Pods and Deployments
- [ ] Create Services to expose applications
- [ ] Scale applications up and down
- [ ] Perform rolling updates and rollbacks

## Prerequisites

- Minikube or similar Kubernetes cluster running
- kubectl configured and connected to your cluster
- Completion of Project 01 (Hello Kubernetes) or equivalent knowledge
- Basic understanding of web applications and HTTP

## Verify Prerequisites

Before starting, run these commands to ensure your environment is ready:

```bash
# Check cluster connectivity
kubectl cluster-info

# Verify you can list nodes
kubectl get nodes

# Ensure you have sufficient resources
kubectl top nodes
```

Expected output: All commands should succeed without errors.

## Lab Instructions

### Step 1: Create a Deployment

**Objective**: Deploy a simple web application using a Deployment instead of a single Pod

**Instructions**:
1. Examine the Deployment manifest in `manifests/webapp-deployment.yaml`
2. Apply the manifest to create the Deployment
3. Observe how Kubernetes creates multiple Pods

**Commands**:
```bash
# Navigate to the project directory
cd /workspaces/Introduction-to-Kubernetes-and-Cloud-Native-Technologies/projects/02-deploy-webapp

# Look at the Deployment manifest
cat manifests/webapp-deployment.yaml

# Apply the Deployment
kubectl apply -f manifests/webapp-deployment.yaml

# Check the Deployment status
kubectl get deployments

# See the Pods created by the Deployment
kubectl get pods -l app=webapp
```

**Expected Result**: You should see a Deployment with 3 replicas and 3 running Pods.

### Step 2: Create a Service

**Objective**: Expose your web application so it can be accessed from outside the cluster

**Instructions**:
1. Examine the Service manifest in `manifests/webapp-service.yaml`
2. Apply the Service manifest
3. Test connectivity to your application

**Commands**:
```bash
# Look at the Service manifest
cat manifests/webapp-service.yaml

# Apply the Service
kubectl apply -f manifests/webapp-service.yaml

# Check the Service
kubectl get services

# Get detailed information about the Service
kubectl describe service webapp-service
```

**Expected Result**: You should see a Service of type NodePort exposing your application.

### Step 3: Access Your Application

**Objective**: Access your web application through the Service

**Commands**:
```bash
# Get the NodePort assigned to your service
kubectl get service webapp-service -o jsonpath='{.spec.ports[0].nodePort}'

# If using minikube, get the cluster IP
minikube ip

# Access the application (replace <NODEPORT> with actual port number)
# If using minikube:
minikube service webapp-service --url

# Or use port-forwarding for easier access
kubectl port-forward service/webapp-service 8080:80

# Test the application in a new terminal
curl http://localhost:8080
```

**Expected Result**: You should see a response from your web application.

### Step 4: Scale Your Application

**Objective**: Learn how to scale applications up and down

**Commands**:
```bash
# Scale up to 5 replicas
kubectl scale deployment webapp --replicas=5

# Watch the scaling process
kubectl get pods -l app=webapp -w

# Press Ctrl+C to stop watching, then verify the scaling
kubectl get deployment webapp

# Scale back down to 2 replicas
kubectl scale deployment webapp --replicas=2

# Verify the scaling down
kubectl get pods -l app=webapp
```

**Expected Result**: You should see the number of Pods increase and decrease as you scale.

### Step 5: Rolling Update

**Objective**: Update your application with zero downtime using rolling updates

**Commands**:
```bash
# Check the current image version
kubectl describe deployment webapp | grep Image

# Update to a new version (we'll change to nginx:1.22-alpine)
kubectl set image deployment/webapp nginx=nginx:1.22-alpine

# Watch the rolling update process
kubectl rollout status deployment/webapp

# Verify the update
kubectl describe deployment webapp | grep Image
```

**Expected Result**: The deployment should update with zero downtime.

### Step 6: Rollback (if needed)

**Objective**: Learn how to rollback to a previous version

**Commands**:
```bash
# Check rollout history
kubectl rollout history deployment/webapp

# If you want to rollback to the previous version
kubectl rollout undo deployment/webapp

# Check the rollback status
kubectl rollout status deployment/webapp
```

**Expected Result**: The deployment should rollback to the previous image version.

## Verification

Run the automated verification script:

```bash
cd tests/
./verify.sh
```

Or verify manually:

```bash
# Check that the Deployment exists and has correct replicas
kubectl get deployment webapp

# Verify the Service exists and is accessible
kubectl get service webapp-service

# Test application accessibility
kubectl port-forward service/webapp-service 8080:80 &
sleep 5
curl -s http://localhost:8080
pkill -f "kubectl port-forward"
```

**Success Criteria**:
- [ ] Deployment `webapp` exists with desired number of replicas
- [ ] Service `webapp-service` exists and routes traffic to Pods
- [ ] Application is accessible via the Service
- [ ] Scaling operations work correctly
- [ ] Rolling updates can be performed

## Clean Up

When you're finished with the lab:

```bash
# Delete all resources created in this lab
kubectl delete -f manifests/

# Verify cleanup
kubectl get deployments,services,pods -l app=webapp
```

## Extension Exercises

Ready to take your skills to the next level? Try these optional challenges:

1. **Health Checks**: Add comprehensive liveness and readiness probes to your Deployment
2. **Resource Management**: Add CPU and memory limits and requests, then test what happens when you exceed them
3. **ConfigMap Integration**: Create a ConfigMap to store application configuration and mount it into your Pods
4. **Horizontal Pod Autoscaler**: Set up automatic scaling based on CPU usage (requires metrics server)
5. **Ingress Controller**: Create an Ingress resource to expose your application with custom domains
6. **Multi-Environment**: Create separate "dev" and "prod" deployments with different configurations
7. **Rolling Update Strategy**: Experiment with different update strategies and observe their behavior

**Advanced Challenge**: Can you create a complete web application stack with a frontend, backend, and database? Research StatefulSets for the database component!

## Troubleshooting

### Common Issues

**Issue**: Pods are in `Pending` state
**Solution**: Check cluster resources with `kubectl describe pod <pod-name>` and ensure sufficient CPU/memory

**Issue**: Service can't reach Pods  
**Solution**: Verify Pod labels match Service selector using `kubectl get pods --show-labels`

**Issue**: Rolling update stuck
**Solution**: Check Pod readiness and resource availability with `kubectl describe deployment webapp`

### Debug Commands

```bash
# Check Deployment status and events
kubectl describe deployment webapp

# Check Pod logs
kubectl logs -l app=webapp

# Check Service endpoints
kubectl get endpoints webapp-service

# Check recent cluster events
kubectl get events --sort-by=.metadata.creationTimestamp
```

## Key Concepts Reinforced

This lab reinforces these concepts from the course modules:

- **Deployments**: Higher-level abstraction that manages ReplicaSets and Pods
- **Services**: Stable network endpoints for accessing Pods
- **Labels and Selectors**: How Services find and route traffic to Pods
- **Rolling Updates**: Zero-downtime deployment strategy
- **Scaling**: Adjusting the number of application replicas

## Next Steps

- Review Module 04 (Deploy) if Deployment concepts were unclear
- Challenge yourself with the extension exercises above
- Move on to Project 03 (Services & Networking) when it's available to learn about Ingress
- Practice creating your own applications with different configurations
- Explore the [examples directory](examples/) for production-ready patterns and advanced configurations
- Explore advanced Kubernetes concepts like StatefulSets and DaemonSets
- Share your learning progress with the community

---

**Reflection Questions**: 
- How do Deployments differ from Pods in terms of reliability?
- What happens if you delete a Pod that's managed by a Deployment?
- When would you use different Service types (ClusterIP vs NodePort vs LoadBalancer)?

Take time to understand these concepts deeply—they're fundamental to production Kubernetes!