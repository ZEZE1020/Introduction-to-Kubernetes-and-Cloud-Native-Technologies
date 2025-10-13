#!/bin/bash

# Setup Verification Script for Kubernetes Projects
# This script checks that all prerequisites are met before starting the hands-on labs

set +e  # Don't exit on error - we want to check everything and report

# Color codes for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;36m'
NC='\033[0m' # No Color

# Counters
PASSED=0
FAILED=0
WARNINGS=0

echo ""
echo "🔍 Kubernetes Projects - Prerequisites Check"
echo "=============================================="
echo ""

# Function to print success message
success() {
    echo -e "${GREEN}✅ $1${NC}"
    ((PASSED++))
}

# Function to print error message
error() {
    echo -e "${RED}❌ $1${NC}"
    ((FAILED++))
}

# Function to print warning message
warning() {
    echo -e "${YELLOW}⚠️  $1${NC}"
    ((WARNINGS++))
}

# Function to print info message
info() {
    echo -e "${BLUE}ℹ️  $1${NC}"
}

# Function to print section header
section() {
    echo ""
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${BLUE}$1${NC}"
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
}

# Check 1: kubectl installation
section "1. Checking kubectl"
if command -v kubectl &> /dev/null; then
    KUBECTL_VERSION=$(kubectl version --client --short 2>/dev/null | grep -oP 'v\d+\.\d+\.\d+' || kubectl version --client 2>/dev/null | grep -oP 'v\d+\.\d+\.\d+' | head -1)
    success "kubectl is installed (version: ${KUBECTL_VERSION:-unknown})"
else
    error "kubectl is not installed"
    info "Install kubectl: https://kubernetes.io/docs/tasks/tools/"
fi

# Check 2: Kubernetes cluster accessibility
section "2. Checking Kubernetes Cluster"
if kubectl cluster-info &> /dev/null; then
    success "Kubernetes cluster is accessible"
    
    # Get cluster info
    CLUSTER_CONTEXT=$(kubectl config current-context 2>/dev/null)
    info "Current context: ${CLUSTER_CONTEXT:-unknown}"
    
    # Check if it's minikube
    if echo "$CLUSTER_CONTEXT" | grep -iq "minikube"; then
        success "Using minikube cluster (recommended for these labs)"
    elif echo "$CLUSTER_CONTEXT" | grep -iq "kind"; then
        success "Using kind cluster (suitable for these labs)"
    elif echo "$CLUSTER_CONTEXT" | grep -iq "docker-desktop"; then
        success "Using Docker Desktop cluster (suitable for these labs)"
    else
        warning "Using cluster: $CLUSTER_CONTEXT (ensure it's appropriate for learning/testing)"
    fi
else
    error "Cannot connect to Kubernetes cluster"
    info "If using minikube, run: minikube start"
    info "If using Docker Desktop, enable Kubernetes in settings"
fi

# Check 3: Cluster node status
section "3. Checking Cluster Nodes"
if kubectl get nodes &> /dev/null; then
    NODE_COUNT=$(kubectl get nodes --no-headers 2>/dev/null | wc -l)
    READY_NODES=$(kubectl get nodes --no-headers 2>/dev/null | grep -c " Ready")
    
    if [ "$READY_NODES" -gt 0 ]; then
        success "Cluster has $READY_NODES ready node(s)"
        
        # Show node details
        info "Node details:"
        kubectl get nodes -o wide 2>/dev/null | head -2
    else
        error "No ready nodes found in cluster"
    fi
else
    error "Cannot retrieve node information"
fi

# Check 4: Cluster permissions
section "4. Checking Permissions"
PERMS_OK=true

if kubectl auth can-i create pods --all-namespaces &> /dev/null; then
    success "Can create pods"
else
    error "Cannot create pods"
    PERMS_OK=false
fi

if kubectl auth can-i create deployments --all-namespaces &> /dev/null; then
    success "Can create deployments"
else
    error "Cannot create deployments"
    PERMS_OK=false
fi

if kubectl auth can-i create services --all-namespaces &> /dev/null; then
    success "Can create services"
else
    error "Cannot create services"
    PERMS_OK=false
fi

if [ "$PERMS_OK" = false ]; then
    warning "Insufficient permissions - you may encounter issues with the labs"
fi

# Check 5: Essential tools
section "5. Checking Additional Tools"

# Check for curl
if command -v curl &> /dev/null; then
    success "curl is installed"
else
    warning "curl is not installed (needed for connectivity tests)"
    info "Install: sudo apt install curl (Ubuntu/Debian) or brew install curl (macOS)"
fi

# Check for minikube (informational)
if command -v minikube &> /dev/null; then
    MINIKUBE_VERSION=$(minikube version --short 2>/dev/null)
    success "minikube is installed (version: ${MINIKUBE_VERSION:-unknown})"
    
    # Check minikube status
    if minikube status &> /dev/null; then
        MINIKUBE_STATUS=$(minikube status -o json 2>/dev/null | grep -o '"Host":"[^"]*"' | cut -d'"' -f4)
        if [ "$MINIKUBE_STATUS" = "Running" ]; then
            success "minikube cluster is running"
        else
            warning "minikube is installed but not running (status: ${MINIKUBE_STATUS:-unknown})"
            info "Start it with: minikube start"
        fi
    fi
else
    info "minikube is not installed (optional, but recommended for these labs)"
    info "Install: https://minikube.sigs.k8s.io/docs/start/"
fi

# Check 6: Cluster resources
section "6. Checking Cluster Resources"
if kubectl top nodes &> /dev/null 2>&1; then
    success "Metrics server is available"
    info "Resource usage:"
    kubectl top nodes 2>/dev/null | head -2
else
    warning "Metrics server not available (optional, useful for monitoring)"
    info "For minikube, enable with: minikube addons enable metrics-server"
fi

# Check 7: Namespace access
section "7. Checking Namespace Access"
if kubectl get namespace default &> /dev/null; then
    success "Can access default namespace"
else
    error "Cannot access default namespace"
fi

# Check 8: Helper script
section "8. Checking Project Structure"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
if [ -f "$SCRIPT_DIR/tests/helpers.sh" ]; then
    success "Helper script found at tests/helpers.sh"
    
    # Test if it can be sourced
    if bash -c "source '$SCRIPT_DIR/tests/helpers.sh'" &> /dev/null; then
        success "Helper script can be sourced correctly"
    else
        error "Helper script exists but has errors"
    fi
else
    error "Helper script not found at tests/helpers.sh"
fi

# Final Summary
section "Setup Check Summary"
echo ""
echo -e "Results:"
echo -e "  ${GREEN}✅ Passed: $PASSED${NC}"
echo -e "  ${RED}❌ Failed: $FAILED${NC}"
echo -e "  ${YELLOW}⚠️  Warnings: $WARNINGS${NC}"
echo ""

if [ $FAILED -eq 0 ]; then
    echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${GREEN}🎉 All critical checks passed!${NC}"
    echo -e "${GREEN}You're ready to start the Kubernetes projects!${NC}"
    echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo ""
    echo "Next steps:"
    echo "  1. Read projects/README.md for an overview"
    echo "  2. Start with Project 01: cd projects/01-hello-kubernetes"
    echo "  3. Follow the instructions in the project README.md"
    echo ""
    exit 0
else
    echo -e "${RED}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${RED}⚠️  Setup incomplete - please fix the issues above${NC}"
    echo -e "${RED}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo ""
    echo "Common fixes:"
    echo "  • Install kubectl: https://kubernetes.io/docs/tasks/tools/"
    echo "  • Start minikube: minikube start"
    echo "  • Enable Kubernetes in Docker Desktop"
    echo "  • Check cluster status: kubectl cluster-info"
    echo ""
    exit 1
fi
