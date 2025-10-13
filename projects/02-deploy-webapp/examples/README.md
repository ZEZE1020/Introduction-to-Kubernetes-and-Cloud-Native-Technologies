# Project 02 Examples

This directory contains advanced examples and configurations for the Deploy a Web App project. Use these to explore production-ready deployments and deepen your understanding of Kubernetes workloads.

## Example Files

- `webapp-deployment-complete.yaml` - Production-ready Deployment with comprehensive best practices
- `webapp-service-complete.yaml` - Enhanced Service with additional configuration options
- `webapp-configmap.yaml` - ConfigMap example for configuration management
- `webapp-hpa.yaml` - Horizontal Pod Autoscaler for automatic scaling

## Learning Notes

### Production Deployment Patterns

**Deployment Best Practices** demonstrated in the complete example:
1. **Rolling Update Strategy**: Zero-downtime deployments with configurable rollout parameters
2. **Comprehensive Health Checks**: Both liveness and readiness probes with proper timing
3. **Resource Management**: CPU and memory requests and limits for efficient scheduling
4. **Security Context**: Container and Pod-level security configurations
5. **Metadata and Labels**: Proper organization and discovery mechanisms

### Common Learning Challenges

**Service Networking**: Understanding the relationship between:
- Pod labels and Service selectors
- Service ports vs. target ports vs. NodePorts
- ClusterIP vs. NodePort vs. LoadBalancer service types
- Endpoints and how they're automatically managed

**Deployment Operations**: Mastering the lifecycle:
- Creating and scaling deployments
- Rolling updates and rollback procedures
- Monitoring rollout status
- Troubleshooting failed deployments

### Self-Assessment Questions

After completing the basic project, challenge yourself:
- Why use Deployments instead of standalone Pods?
- How does service discovery work with labels and selectors?
- What happens during a rolling update?
- How would you troubleshoot a failed deployment?
- When would you use different Service types?

### Extension Learning Paths

**Configuration Management**:
- Explore ConfigMaps for application settings
- Learn about Secrets for sensitive data
- Practice mounting configuration as files vs. environment variables

**Scaling and Performance**:
- Implement Horizontal Pod Autoscaler
- Understand resource requests vs. limits
- Explore different scaling strategies

**Advanced Deployments**:
- Blue-green deployment patterns
- Canary deployments with traffic splitting
- StatefulSets for stateful applications

### Troubleshooting Guide

**Common Issues and Self-Help**:

1. **Pods stuck in Pending**
   - Check: `kubectl describe pod <pod-name>`
   - Usually: Insufficient cluster resources
   - Solution: Adjust resource requests or check cluster capacity

2. **Service not accessible**
   - Check: `kubectl get endpoints <service-name>`
   - Usually: Label selector mismatch
   - Solution: Verify Service selector matches Pod labels

3. **Rolling update stuck**
   - Check: `kubectl rollout status deployment/<name>`
   - Usually: New pods failing readiness checks
   - Solution: Verify new image works and readiness probe is correct

4. **NodePort not accessible**
   - Check: Network policies and firewall rules
   - Solution: Use port-forward for testing, understand your network setup

## Learning Investment vs. Depth

**Basic completion (30-45 min)**: Follow project steps
- **Outcome**: Understanding of Deployments and Services

**Thorough exploration (60-90 min)**: Include scaling and updates
- **Outcome**: Confidence with production operations

**Advanced study (120+ min)**: Explore examples and extensions
- **Outcome**: Production-ready deployment skills

## Real-World Applications

These concepts apply directly to:
- **Web application deployments**: Frontend and backend services
- **Microservices architecture**: Service-to-service communication
- **CI/CD pipelines**: Automated deployment strategies
- **Production operations**: Scaling, monitoring, and updates

The patterns you learn here are used by companies like Netflix, Spotify, and thousands of others running production Kubernetes workloads.