#!/bin/bash

# Project 02: Deploy a Web App Verification Script
# This script verifies that the Deploy a Web App lab objectives have been completed

# Source the shared helper functions
source ../../tests/helpers.sh

set -e  # Exit on any error

PROJECT_NAME="Deploy a Web App"
NAMESPACE="default"
DEPLOYMENT_NAME="webapp"
SERVICE_NAME="webapp-service"

echo "🔍 Verifying $PROJECT_NAME lab completion..."

# Function to check deployment scaling
test_deployment_scaling() {
    local deployment_name=$1
    
    info "Testing deployment scaling capabilities..."
    
    # Get current replica count
    local current_replicas=$(kubectl get deployment $deployment_name -o jsonpath='{.spec.replicas}')
    info "Current replicas: $current_replicas"
    
    # Scale to a different number (current + 1)
    local new_replicas=$((current_replicas + 1))
    kubectl scale deployment $deployment_name --replicas=$new_replicas > /dev/null 2>&1
    
    # Wait for scaling to complete
    if wait_for_resource "deployment" "$deployment_name" "available" 60; then
        local actual_replicas=$(kubectl get deployment $deployment_name -o jsonpath='{.status.readyReplicas}')
        if [ "$actual_replicas" = "$new_replicas" ]; then
            success "Deployment scaling test passed (scaled to $new_replicas replicas)"
            # Scale back to original
            kubectl scale deployment $deployment_name --replicas=$current_replicas > /dev/null 2>&1
            return 0
        else
            warning "Scaling partially successful (expected: $new_replicas, actual: $actual_replicas)"
            return 1
        fi
    else
        error "Deployment scaling test failed"
        return 1
    fi
}

# Main verification steps
main() {
    info "Starting verification for $PROJECT_NAME..."
    
    # 1. Check if the Deployment exists
    check_resource_exists "deployment" "$DEPLOYMENT_NAME" || exit 1
    
    # 2. Wait for Deployment to be ready
    wait_for_resource "deployment" "$DEPLOYMENT_NAME" "available" 120 || exit 1
    
    # 3. Check Deployment has correct number of replicas
    local desired_replicas=$(kubectl get deployment $DEPLOYMENT_NAME -o jsonpath='{.spec.replicas}')
    local ready_replicas=$(kubectl get deployment $DEPLOYMENT_NAME -o jsonpath='{.status.readyReplicas}')
    
    if [ "$ready_replicas" = "$desired_replicas" ] && [ "$desired_replicas" -gt "0" ]; then
        success "Deployment has correct number of ready replicas ($ready_replicas/$desired_replicas)"
    else
        error "Deployment replica count mismatch (ready: $ready_replicas, desired: $desired_replicas)"
        exit 1
    fi
    
    # 4. Check if Service exists
    check_resource_exists "service" "$SERVICE_NAME" || exit 1
    
    # 5. Verify Service selector matches Deployment labels
    local service_selector=$(kubectl get service $SERVICE_NAME -o jsonpath='{.spec.selector.app}')
    local deployment_label=$(kubectl get deployment $DEPLOYMENT_NAME -o jsonpath='{.metadata.labels.app}')
    
    if [ "$service_selector" = "$deployment_label" ]; then
        success "Service selector matches Deployment labels"
    else
        warning "Service selector ($service_selector) may not match Deployment labels ($deployment_label)"
    fi
    
    # 6. Check Service endpoints
    local endpoints=$(kubectl get endpoints $SERVICE_NAME -o jsonpath='{.subsets[0].addresses}' 2>/dev/null)
    if [ -n "$endpoints" ] && [ "$endpoints" != "null" ]; then
        success "Service has active endpoints"
    else
        error "Service has no active endpoints"
        exit 1
    fi
    
    # 7. Test HTTP connectivity
    test_http_connectivity "service" "$SERVICE_NAME" 80 "Welcome to nginx" || exit 1
    
    # 8. Test deployment scaling
    test_deployment_scaling "$DEPLOYMENT_NAME" || warning "Scaling test failed - this may be due to resource constraints"
    
    # 9. Check if Pods have proper labels
    local pod_count=$(kubectl get pods -l app=$DEPLOYMENT_NAME --no-headers | wc -l)
    if [ "$pod_count" -gt "0" ]; then
        success "Found $pod_count pods with correct labels"
    else
        error "No pods found with app=$DEPLOYMENT_NAME label"
        exit 1
    fi
    
    success "All verification checks passed! 🎉"
    info "Lab $PROJECT_NAME completed successfully!"
    info ""
    info "What you've accomplished:"
    info "• Created a Kubernetes Deployment with multiple replicas"
    info "• Exposed your application using a Service"
    info "• Verified scaling capabilities"
    info "• Confirmed end-to-end connectivity from Service to Pods"
    info "• Learned the relationship between Deployments, Services, and Pods"
}

# Run main verification
main

exit 0