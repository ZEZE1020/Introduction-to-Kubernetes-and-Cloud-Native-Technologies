#!/bin/bash

# Project 01: Hello Kubernetes Verification Script
# This script verifies that the Hello Kubernetes lab objectives have been completed

# Source the shared helper functions
source ../../tests/helpers.sh

set -e  # Exit on any error

PROJECT_NAME="Hello Kubernetes"
NAMESPACE="default"
POD_NAME="hello-kubernetes"

echo "🔍 Verifying $PROJECT_NAME lab completion..."

# Main verification steps
main() {
    info "Starting verification for $PROJECT_NAME..."
    
    # 1. Check if the Pod exists
    check_resource_exists "pod" "$POD_NAME" || exit 1
    
    # 2. Wait for Pod to be ready
    wait_for_resource "pod" "$POD_NAME" "ready" 60 || exit 1
    
    # 3. Check Pod status
    local pod_status=$(kubectl get pod $POD_NAME -o jsonpath='{.status.phase}')
    if [ "$pod_status" = "Running" ]; then
        success "Pod $POD_NAME is in Running state"
    else
        error "Pod $POD_NAME is in $pod_status state (expected: Running)"
        exit 1
    fi
    
    # 4. Check Pod labels
    local app_label=$(kubectl get pod $POD_NAME -o jsonpath='{.metadata.labels.app}')
    if [ "$app_label" = "hello-kubernetes" ]; then
        success "Pod has correct app label"
    else
        warning "Pod app label is '$app_label' (expected: 'hello-kubernetes')"
    fi
    
    # 5. Check if nginx container is ready
    local container_ready=$(kubectl get pod $POD_NAME -o jsonpath='{.status.containerStatuses[0].ready}')
    if [ "$container_ready" = "true" ]; then
        success "Nginx container is ready"
    else
        error "Nginx container is not ready"
        exit 1
    fi
    
    # 6. Test HTTP connectivity
    test_http_connectivity "pod" "$POD_NAME" 80 "Welcome to nginx" || exit 1
    
    # 7. Check if logs are accessible
    if kubectl logs $POD_NAME > /dev/null 2>&1; then
        success "Pod logs are accessible"
    else
        warning "Could not access pod logs"
    fi
    
    success "All verification checks passed! 🎉"
    info "Lab $PROJECT_NAME completed successfully!"
    info ""
    info "What you've accomplished:"
    info "• Created your first Kubernetes Pod"
    info "• Verified the Pod is running and healthy"
    info "• Confirmed the nginx web server is accessible"
    info "• Learned basic kubectl commands for Pod management"
}

# Run main verification
main

exit 0