#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

read -rp "Deploy environment — (d)ev or (p)rod? " choice

case "${choice,,}" in
  d|dev)
    env_file="${SCRIPT_DIR}/../argocd-apps/ApplicationSet-Dev.yaml"
    ;;
  p|prod)
    env_file="${SCRIPT_DIR}/../argocd-apps/ApplicationSet-Prod.yaml"
    ;;
  *)
    echo "Invalid choice: '$choice'. Enter 'd' for dev or 'p' for prod." >&2
    exit 1
    ;;
esac

echo "Applying ${env_file}..."
kubectl apply -f "${env_file}"
