# Project 01 Examples

This directory contains additional examples and advanced configurations for the Hello Kubernetes project. Use these to explore beyond the basic project requirements and deepen your understanding.

## Example Files

- `hello-pod-complete.yaml` - Enhanced Pod manifest with production best practices
- `hello-pod-with-volumes.yaml` - Example with volume mounts (for extension exercises)
- `hello-pod-multi-container.yaml` - Example with multiple containers (for advanced learners)

## Learning Notes

### Key Concepts Demonstrated

**Production Best Practices**: The complete example shows:
1. **Health Checks**: Liveness and readiness probes for robust deployments
2. **Resource Management**: CPU and memory limits for resource efficiency
3. **Security Context**: Basic security configurations
4. **Metadata**: Proper labeling and annotations

### Common Learning Points

**YAML Mastery**: First-time YAML users often struggle with:
- Indentation errors (use spaces, not tabs)
- Resource names (must be DNS-compliant)
- Port configuration (container vs host ports)

**kubectl Skills**: Essential commands to master:
- `kubectl get` - List resources
- `kubectl describe` - Detailed resource information
- `kubectl logs` - Container logs
- `kubectl exec` - Execute commands in containers

### Self-Assessment Questions

After completing the basic project, ask yourself:
- Do I understand the difference between a container and a Pod?
- Can I troubleshoot basic issues using kubectl commands?
- What happens if I change the image to a different web server?
- How do resource limits affect Pod scheduling?

### Extension Ideas

**Beginner Extensions**:
- Try different container images (httpd, caddy, etc.)
- Experiment with different resource limits
- Add custom labels and see how they work with selectors

**Intermediate Extensions**:
- Create a Pod with multiple containers
- Mount a volume with custom HTML content
- Add comprehensive health checks

**Advanced Extensions**:
- Implement a sidecar pattern
- Use init containers for setup tasks
- Explore security contexts and Pod security policies

## Time Investment vs. Learning Depth

**Quick completion (15-20 min)**: Follow steps exactly
- **Learning outcome**: Basic familiarity with Pods and kubectl

**Thorough exploration (30-45 min)**: Try variations and extensions
- **Learning outcome**: Solid understanding of Pod concepts and troubleshooting

**Deep dive (60+ min)**: Explore examples and advanced configurations
- **Learning outcome**: Production-ready knowledge and confidence