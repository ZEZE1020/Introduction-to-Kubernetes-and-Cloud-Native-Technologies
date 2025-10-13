#!/bin/bash

# Shared helper functions for project verification scripts

# Color codes for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# --- Logging Functions ---

# Prints a success message
success() {
    echo -e "${GREEN}✅ $1${NC}"
}

# Prints an error message
error() {
    echo -e "${RED}❌ $1${NC}"
}

# Prints a warning message
warning() {
    echo -e "${YELLOW}⚠️  $1${NC}"
}

# Prints an info message
info() {
    echo -e "ℹ️  $1"
}

# --- Kubernetes Helper Functions ---

# Checks if a resource exists
check_resource_exists() {
    local resource_type=$1
    local resource_name=$2
    
    info "Checking if $resource_type/$resource_name exists..."
    if kubectl get "$resource_type" "$resource_name" > /dev/null 2>&1; then
        success "$resource_type/$resource_name exists"
        return 0
    else
        error "$resource_type/$resource_name does not exist"
        return 1
    fi
}

# Waits for a resource to meet a specific condition
wait_for_resource() {
    local resource_type=$1
    local resource_name=$2
    local condition=$3
    local timeout=${4:-120}
    
    info "Waiting for $resource_type/$resource_name to be $condition..."
    if kubectl wait --for=condition="$condition" "$resource_type/$resource_name" --timeout=${timeout}s > /dev/null 2>&1; then
        success "$resource_type/$resource_name is $condition"
        return 0
    else
        error "$resource_type/$resource_name failed to become $condition within ${timeout}s"
        return 1
    fi
}

# Tests HTTP connectivity to a pod or service
test_http_connectivity() {
    local resource_type=$1
    local resource_name=$2
    local port=${3:-80}
    local expected_text=${4:-"nginx"}
    
    info "Testing HTTP connectivity to $resource_type/$resource_name..."
    
    # Start port-forward in background
    kubectl port-forward "$resource_type/$resource_name" 8080:"$port" > /dev/null 2>&1 &
    local pf_pid=$!
    
    # Ensure port-forward is killed on exit
    trap "kill $pf_pid 2>/dev/null" EXIT
    
    # Wait for port-forward to establish
    sleep 5
    
    # Test HTTP connection with retry
    for i in {1..5}; do
        if curl -s --max-time 5 http://localhost:8080 | grep -iq "$expected_text"; then
            success "HTTP connectivity test passed"
            kill $pf_pid 2>/dev/null
            trap - EXIT
            return 0
        fi
        sleep 2
    done
    
    error "HTTP connectivity test failed"
    kill $pf_pid 2>/dev/null
    trap - EXIT
    return 1
}

# --- Initial Check ---
info "Shared helper functions loaded."
if ! kubectl version > /dev/null 2>&1; then
    error "kubectl not found or not configured. Please check your Kubernetes setup."
    exit 1
fi
