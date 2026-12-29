#!/usr/bin/env bash
set -euo pipefail

CURRENT_CONTEXT=$(kubectl config current-context 2>/dev/null || echo "none")
echo "Current kubectl context: ${CURRENT_CONTEXT}"
read -r -p "Are you connected to a Talos cluster? [y/N]: " CONFIRM

if [[ ! "${CONFIRM}" =~ ^[Yy]$ ]]; then
  echo "Aborting MetalLB installation."
  exit 0
fi

echo "Preparing metallb-system namespace..."
kubectl create namespace metallb-system --dry-run=client -o yaml | kubectl apply -f -
kubectl label namespace metallb-system \
  pod-security.kubernetes.io/enforce=privileged \
  pod-security.kubernetes.io/audit=privileged \
  pod-security.kubernetes.io/warn=privileged \
  --overwrite

echo "Installing MetalLB..."
helm repo add metallb https://metallb.github.io/metallb || true
helm repo update

helm upgrade --install metallb metallb/metallb \
  --namespace metallb-system \
  --set speaker.ignoreExcludeLB=true \
  --wait

echo "Applying MetalLB IPAddressPool and L2Advertisement..."
kubectl apply -f - <<EOF
apiVersion: metallb.io/v1beta1
kind: IPAddressPool
metadata:
  name: default-pool
  namespace: metallb-system
spec:
  addresses:
    - 192.168.0.15/32
---
apiVersion: metallb.io/v1beta1
kind: L2Advertisement
metadata:
  name: default
  namespace: metallb-system
spec:
  ipAddressPools:
    - default-pool
EOF

echo "MetalLB installation complete."
