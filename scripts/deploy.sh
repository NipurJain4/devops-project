#!/bin/bash

# DevOps Deployment Script
# This script automates the deployment process

set -e  # Exit on any error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Configuration
DOCKER_IMAGE="web-app"
KUBERNETES_NAMESPACE="default"
ENVIRONMENT=${1:-"dev"}

# Functions
log_info() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

log_warn() {
    echo -e "${YELLOW}[WARN]${NC} $1"
}

log_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

check_dependencies() {
    log_info "Checking dependencies..."
    
    if ! command -v docker &> /dev/null; then
        log_error "Docker is not installed"
        exit 1
    fi
    
    if ! command -v kubectl &> /dev/null; then
        log_error "kubectl is not installed"
        exit 1
    fi
    
    log_info "All dependencies are available"
}

build_docker_image() {
    log_info "Building Docker image..."
    
    docker build -t ${DOCKER_IMAGE}:latest -f docker/Dockerfile .
    
    if [ $? -eq 0 ]; then
        log_info "Docker image built successfully"
    else
        log_error "Failed to build Docker image"
        exit 1
    fi
}

deploy_to_kubernetes() {
    log_info "Deploying to Kubernetes..."
    
    # Apply Kubernetes manifests
    kubectl apply -f kubernetes/ -n ${KUBERNETES_NAMESPACE}
    
    # Wait for deployment to be ready
    kubectl rollout status deployment/web-app -n ${KUBERNETES_NAMESPACE}
    
    if [ $? -eq 0 ]; then
        log_info "Deployment successful"
    else
        log_error "Deployment failed"
        exit 1
    fi
}

show_deployment_info() {
    log_info "Deployment Information:"
    echo "Environment: ${ENVIRONMENT}"
    echo "Namespace: ${KUBERNETES_NAMESPACE}"
    echo "Image: ${DOCKER_IMAGE}:latest"
    
    log_info "Getting service information..."
    kubectl get services -n ${KUBERNETES_NAMESPACE}
    
    log_info "Getting pod status..."
    kubectl get pods -n ${KUBERNETES_NAMESPACE} -l app=web-app
}

# Main execution
main() {
    log_info "Starting deployment process for environment: ${ENVIRONMENT}"
    
    check_dependencies
    build_docker_image
    deploy_to_kubernetes
    show_deployment_info
    
    log_info "Deployment completed successfully!"
}

# Help function
show_help() {
    echo "Usage: $0 [ENVIRONMENT]"
    echo ""
    echo "ENVIRONMENT: Target environment (default: dev)"
    echo ""
    echo "Examples:"
    echo "  $0 dev     # Deploy to development"
    echo "  $0 prod    # Deploy to production"
    echo ""
}

# Check for help flag
if [[ "$1" == "-h" || "$1" == "--help" ]]; then
    show_help
    exit 0
fi

# Run main function
main
