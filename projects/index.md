# Kubernetes Projects Index

Welcome to the hands-on project section of the Kubernetes and Cloud-Native Technologies learning path! These projects are designed to reinforce the theoretical concepts you've learned in the modules with practical, hands-on experience. Perfect for self-paced learning and skill building.

## 🎯 Learning Path

Our projects follow a progressive learning path that maps directly to course modules:

```
Module 01: Introduction → Project 01: Hello Kubernetes
Module 03: Basics      → Project 01: Hello Kubernetes  
Module 04: Deploy      → Project 02: Deploy a Web App
Module 06: Networking  → Project 03: Services & Ingress (Coming Soon)
Module 07: Storage     → Project 04: Persistent Storage (Coming Soon)
```

## 📋 Available Projects

### 🟢 Ready to Use

| Project | Level | Time | Skills Covered |
|---------|-------|------|----------------|
| **[01-hello-kubernetes](01-hello-kubernetes/)** | Beginner | 20-30 min | Pods, kubectl basics, logs, debugging |
| **[02-deploy-webapp](02-deploy-webapp/)** | Beginner | 45-60 min | Deployments, Services, scaling, rolling updates |

### 🟡 Coming Soon

| Project | Level | Time | Skills Covered |
|---------|-------|------|----------------|
| **03-services-ingress** | Beginner | 60-90 min | Service types, Ingress, networking |
| **04-persistent-storage** | Intermediate | 45-60 min | PVCs, StatefulSets, data persistence |
| **05-config-secrets** | Intermediate | 30-50 min | ConfigMaps, Secrets, environment variables |
| **06-observability** | Intermediate | 60-90 min | Logging, metrics, monitoring basics |
| **07-helm-basics** | Intermediate | 90-120 min | Package management, templating |
| **08-cloud-deployment** | Advanced | 120+ min | Cloud platforms, CI/CD, GitOps |

## 🚀 Getting Started

### Prerequisites
Before starting any project, ensure you have:
- **Local Kubernetes cluster** (minikube recommended)
- **kubectl** installed and configured
- **Basic terminal/command-line knowledge**
- **Text editor** for viewing YAML files

### Quick Setup
```bash
# Install and start minikube
minikube start

# Verify cluster is ready
kubectl cluster-info
kubectl get nodes

# Clone this repository and navigate to projects
cd projects/
```

## 📚 How Projects Connect to Modules

### Module 01: Introduction
- **Why this matters**: Provides context for why we need Kubernetes
- **Projects**: Start with Project 01 after reading this module
- **Key connection**: Understand the "why" before the "how"

### Module 03: Basics (Containers and Docker)
- **Why this matters**: Containers are what Kubernetes manages
- **Projects**: Project 01 shows containers running inside Pods
- **Key connection**: See how Docker containers become Kubernetes Pods

### Module 04: Deploy (Deployments and Services)
- **Why this matters**: Learn production-ready deployment patterns
- **Projects**: Project 02 implements everything covered in this module
- **Key connection**: Practice creating robust, scalable applications

### Module 06: Networking
- **Why this matters**: Understand how services communicate
- **Projects**: Project 03 (coming soon) will cover Ingress and advanced networking
- **Key connection**: Build on Service concepts from Project 02

## 🎓 Learning Methodology

### Self-Learning Approach
1. **Theory First**: Read the relevant module content
2. **Hands-On Practice**: Complete the corresponding project
3. **Reflection**: Use extension exercises to deepen understanding
4. **Application**: Apply concepts to your own scenarios
5. **Iterate**: Revisit projects as you learn advanced concepts

### Tips for Successful Self-Learning
- **Set realistic goals**: Allow extra time for exploration and troubleshooting
- **Learn from mistakes**: Every error is a learning opportunity
- **Document your journey**: Keep notes of what you learn and challenges you face
- **Practice consistently**: Regular practice is better than marathon sessions
- **Connect with others**: Join online communities to share experiences
- **Celebrate progress**: Acknowledge your achievements along the way

## 🔧 Project Structure

Each project follows a consistent structure:

```
projects/XX-project-name/
├── README.md              # Step-by-step instructions
├── manifests/             # Kubernetes YAML files
│   ├── deployment.yaml
│   └── service.yaml
├── tests/                 # Automated verification
│   └── verify.sh
├── examples/              # Advanced examples and learning resources
│   └── README.md
└── assets/                # Screenshots, diagrams
```

## 🎯 Self-Assessment and Progress Tracking

### Track Your Learning
- **Self-Assessment**: Use verification scripts to check your work objectively
- **Progressive Difficulty**: Each project builds on previous skills systematically
- **Extension Exercises**: Challenge yourself with advanced scenarios
- **Personal Projects**: Apply what you learn to your own use cases

### Learning Milestones
Complete projects to earn personal achievement badges:
- 🏆 **Kubernetes Beginner**: Complete Projects 01-02
- 🚀 **Kubernetes Practitioner**: Complete Projects 01-04 (when available)
- ⭐ **Kubernetes Advanced**: Complete all projects with extensions

Track your progress in a personal learning journal or use the verification scripts as checkpoints.

## 🆘 Getting Help

### Self-Help Resources
1. **Project README**: Detailed troubleshooting sections
2. **Verification Scripts**: Run `./tests/verify.sh` for immediate feedback
3. **Learning Modules**: Review relevant theoretical content
4. **Online Communities**: Kubernetes Slack, Reddit r/kubernetes, Stack Overflow
5. **Official Documentation**: kubernetes.io for authoritative information

### When to Seek Community Help
- Stuck for more than 30 minutes on the same issue
- Verification script fails and error messages aren't clear
- Want to understand "why" something works, not just "how"
- Looking for alternative approaches or best practices

### How to Ask for Help in Communities
Include in your question:
- Which project and step you're on
- What you expected to happen
- What actually happened (including error messages)
- What you've already tried
- Your environment details (OS, minikube version, etc.)

## 🎖️ Personal Achievement System

Complete verification for each project to earn digital badges:
- 🏆 **Kubernetes Beginner**: Complete Projects 01-02
- 🚀 **Kubernetes Practitioner**: Complete Projects 01-04
- ⭐ **Kubernetes Advanced**: Complete all projects with extensions

Share your achievements on LinkedIn, Twitter, or your personal blog to showcase your growing Kubernetes skills!

## 🔄 Continuous Improvement

These projects are living documents. Contribute improvements by:
- Reporting unclear instructions
- Suggesting additional extension exercises
- Sharing common issues you encountered
- Contributing new project ideas

## 🌟 Next Steps

Ready to begin? Here's your path:

1. **Setup**: Ensure you have minikube and kubectl working
2. **Module 01**: Read the Introduction module for context
3. **Project 01**: Start with [Hello Kubernetes](01-hello-kubernetes/)
4. **Module 03**: Read about container basics  
5. **Project 02**: Move to [Deploy a Web App](02-deploy-webapp/)
6. **Keep Learning**: Continue with subsequent modules and projects

Remember: **Learn by doing**. These projects transform theoretical knowledge into practical skills that you'll use in real Kubernetes environments.

---

**Happy Learning!** 🎉

*These projects are designed to be challenging enough to teach you, but achievable enough to keep you motivated. If something seems too difficult, review the relevant module content first.*