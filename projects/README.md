# Kubernetes Hands-On Projects

This directory contains beginner-friendly hands-on projects designed to complement the learning modules with practical experience. Each project builds on concepts from the theoretical modules and provides step-by-step guidance for working with real Kubernetes clusters. These are self-paced learning exercises perfect for individual study.

## Prerequisites

Before starting any project, ensure you have:

- **Local Kubernetes cluster**: We recommend minikube for these labs
- **kubectl**: Kubernetes command-line tool configured and connected to your cluster
- **Basic terminal/command-line knowledge**
- **Text editor** for viewing and editing YAML files

## Quick Setup Guide

### Automated Setup Check ✨

We provide an automated script to verify your environment is ready:

```bash
# Run from the projects directory
cd projects/
./setup-check.sh
```

This script will check:
- ✅ kubectl installation and version
- ✅ Kubernetes cluster accessibility
- ✅ Node status and resources
- ✅ Required permissions
- ✅ Additional tools (curl, minikube)
- ✅ Project file structure

### Option 1: Minikube (Recommended)
```bash
# Install minikube (if not already installed)
# See: https://minikube.sigs.k8s.io/docs/start/

# Start minikube cluster
minikube start

# Verify cluster is running
kubectl cluster-info
kubectl get nodes

# Run setup check
cd projects/
./setup-check.sh
```

### Option 2: Docker Desktop
```bash
# Enable Kubernetes in Docker Desktop settings
# Verify cluster is running
kubectl cluster-info
kubectl get nodes

# Run setup check
cd projects/
./setup-check.sh
```

### Option 3: Cloud Clusters (Advanced)
You can use managed Kubernetes services like GKE, AKS, or EKS, but be aware of potential costs and ensure proper cleanup after labs.

## Project Structure

Each project follows a consistent structure:

```
projects/XX-project-name/
├── README.md              # Lab instructions and objectives
├── manifests/             # Kubernetes YAML files for the lab
│   ├── deployment.yaml
│   └── service.yaml
├── tests/                 # Verification scripts
│   └── verify.sh
├── solution/              # Complete solution (for instructors)
│   └── complete-manifests/
└── assets/                # Screenshots, diagrams, etc.
```

## Available Projects

| Project | Module | Estimated Time | Difficulty |
|---------|--------|---------------|------------|
| [01-hello-kubernetes](01-hello-kubernetes/) | Introduction & Basics | 20-30 min | Beginner |
| [02-deploy-webapp](02-deploy-webapp/) | Basics & Deployment | 45-60 min | Beginner |

*More projects coming soon...*

## How to Use These Projects

1. **Read the module content first**: Each project references specific concepts from the learning modules
2. **Set up your cluster**: Follow the setup guide above
3. **Follow the project README**: Each project has detailed step-by-step instructions
4. **Verify your work**: Use the provided verification scripts or manual checks
5. **Explore extensions**: Try the optional extension exercises to deepen your understanding
6. **Learn at your own pace**: Take breaks, revisit concepts, and don't rush

## Troubleshooting

### Running the Setup Check

If you encounter any issues, **always start by running the setup check**:

```bash
cd projects/
./setup-check.sh
```

This will identify common problems and suggest fixes.

### Common Issues

**Verification script fails with "helper script not found":**
```bash
# Make sure you're running the script from the correct location
cd projects/XX-project-name/tests/
./verify.sh

# Or check that the helper script exists:
ls -la ../../tests/helpers.sh
```

**Cluster not responding:**
```bash
kubectl cluster-info
# If this fails, restart your cluster:
minikube stop && minikube start

# Or check minikube status:
minikube status
```

**Resources stuck in Pending state:**
```bash
# Describe the resource to see why:
kubectl describe pod <pod-name>

# Check recent events:
kubectl get events --sort-by=.metadata.creationTimestamp

# Check cluster resources:
kubectl top nodes  # Requires metrics-server
```

**Port forwarding issues:**
```bash
# Kill existing port-forward processes
pkill -f "kubectl port-forward"
# Then retry your port-forward command
```

### Getting Help

- Check the troubleshooting section in each project's README
- Use `kubectl describe` and `kubectl logs` to diagnose issues
- Refer back to the relevant learning module for concept clarification
- Search online communities like Stack Overflow or Kubernetes Slack
- Check the GitHub Issues section for common problems and solutions

## Self-Learning Tips

- **Start small**: Complete Project 01 thoroughly before moving to Project 02
- **Understand, don't just copy**: Read each command and understand what it does
- **Experiment**: Try variations of the commands to see what happens
- **Keep notes**: Document what you learn and any issues you encounter
- **Practice regularly**: Repetition helps cement the concepts
- **Join communities**: Connect with other learners on Reddit, Discord, or Slack

## Contributing

If you find issues with any project or have suggestions for improvements, please refer to the main repository's [CONTRIBUTING.md](../CONTRIBUTING.md). Your feedback helps improve the learning experience for everyone!