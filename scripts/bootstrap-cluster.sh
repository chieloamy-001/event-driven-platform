#!/bin/bash

# Exit on error
set -e

CLUSTER_NAME="event-driven-platform"

echo "🚀 Starting Cluster Bootstrap..."

# 1. Create Kind Cluster
if ! kind get clusters | grep -q "^$CLUSTER_NAME$"; then
  echo "☸️ Creating Kind cluster: $CLUSTER_NAME..."
  kind create cluster --name "$CLUSTER_NAME" --config kind-config.yaml
else
  echo "✅ Cluster $CLUSTER_NAME already exists."
fi

# 2. Install Argo CD
echo "📦 Installing Argo CD..."
kubectl create namespace argocd || true
kubectl apply -n argocd -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml

# 3. Wait for Argo CD to be ready
echo "⏳ Waiting for Argo CD components to be ready..."
kubectl wait --for=condition=available --timeout=600s deployment/argocd-server -n argocd

echo "✅ Argo CD is installed and ready."

# 4. Apply the 'App of Apps' root
# This tells Argo CD to look at the 'clusters/management' folder for what else to install
echo "🔗 Applying Root GitOps Application..."
kubectl apply -f clusters/management/root-app.yaml

echo "🎉 Bootstrap Complete!"
echo "---------------------------------------------------"
echo "Argo CD UI password (run to retrieve):"
echo "kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath=\"{.data.password}\" | base64 -d; echo"
echo "---------------------------------------------------"
