# Project XX: [Project Name]

> **Module Reference**: [Module Number] - [Module Name]  
> **Estimated Time**: XX-XX minutes  
> **Difficulty**: Beginner

## Objectives

By the end of this project, you will be able to:

- [ ] [Primary learning objective 1]
- [ ] [Primary learning objective 2]
- [ ] [Primary learning objective 3]

## Prerequisites

- Minikube or similar Kubernetes cluster running
- kubectl configured and connected to your cluster
- Basic understanding of [relevant concepts from modules]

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

### Step 1: [Step Title]

**Objective**: [What this step accomplishes]

**Instructions**:
1. [Detailed instruction 1]
2. [Detailed instruction 2]

**Commands**:
```bash
# Command 1 with explanation
kubectl [command]

# Command 2 with explanation  
kubectl [command]
```

**Expected Result**: [What you should see]

### Step 2: [Step Title]

[Continue with additional steps...]

## Verification

Run the automated verification script:

```bash
cd tests/
./verify.sh
```

Or verify manually:

```bash
# Check resource status
kubectl get [resources]

# Test functionality
kubectl [test command]
```

**Success Criteria**:
- [ ] [Verification point 1]
- [ ] [Verification point 2]
- [ ] [Verification point 3]

## Clean Up

When you're finished with the lab:

```bash
# Delete resources created in this lab
kubectl delete -f manifests/

# Verify cleanup
kubectl get all
```

## Extension Exercises

Ready to challenge yourself? Try these optional exercises to deepen your understanding:

1. **[Extension 1]**: [Description and learning goal]
2. **[Extension 2]**: [Description and learning goal]
3. **[Extension 3]**: [Description and learning goal]

**Advanced Challenge**: [More complex scenario that combines multiple concepts]

**Research Topic**: [Concept to explore further - provide starting points for investigation]

## Troubleshooting

### Common Issues

**Issue**: [Common problem]
**Solution**: [How to fix it]

**Issue**: [Another common problem]  
**Solution**: [How to fix it]

### Debug Commands

```bash
# General debugging commands
kubectl describe [resource-type] [resource-name]
kubectl logs [pod-name]
kubectl get events --sort-by=.metadata.creationTimestamp
```

## Key Concepts Reinforced

This lab reinforces these concepts from the course modules:

- **[Concept 1]**: [Brief explanation]
- **[Concept 2]**: [Brief explanation]
- **[Concept 3]**: [Brief explanation]

## Next Steps

- Review [Module X] if any concepts were unclear
- Challenge yourself with the extension exercises above
- Move on to [Project XX+1] to continue building your skills
- Experiment with different configurations and settings
- Share your learning experience with the community
- Apply these concepts to your own projects and use cases

---

**Self-Learning Reflection**: 
- What was the most challenging part of this project?
- What concepts do you want to explore further?
- How could you apply what you learned to a real-world scenario?

Take time to reflect on your learning—it helps consolidate knowledge and identify areas for deeper study.