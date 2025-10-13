#!/bin/bash

# Project Verification Script Template
# This script verifies that the lab objectives have been completed successfully

# Source the shared helper functions
source ../../tests/helpers.sh

set -e  # Exit on any error

PROJECT_NAME="[PROJECT_NAME]"
NAMESPACE="default"

echo "🔍 Verifying $PROJECT_NAME lab completion..."

# Main verification steps
main() {
    info "Starting verification for $PROJECT_NAME..."
    
    # TODO: Add specific verification steps for your project
    # Example verification steps:
    
    # 1. Check if required resources exist
    # check_resource_exists "deployment" "my-app" "$NAMESPACE" || exit 1
    
    # 2. Wait for resources to be ready
    # wait_for_resource "deployment" "my-app" "available" 120 "$NAMESPACE" || exit 1
    
    # 3. Check service connectivity and response
    # test_http_connectivity "service" "my-service" 80 "expected-text-in-response" "$NAMESPACE" || exit 1
    
    # 4. Verify a specific configuration in a resource
    # local replicas=$(kubectl get deployment my-app -n "$NAMESPACE" -o jsonpath='{.spec.replicas}')
    # if [ "$replicas" = "3" ]; then
    #     success "Deployment has the correct replica count (3)"
    # else
    #     error "Deployment has incorrect replica count (expected: 3, actual: $replicas)"
    #     exit 1
    # fi
    
    success "All verification checks passed! 🎉"
    info "Lab $PROJECT_NAME completed successfully!"
}

# Run main verification
main

exit 0