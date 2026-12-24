#!/bin/bash
kubectl create namespace argocd
kubectl apply -n argocd --server-side --force-conflicts -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml

echo -e "\nNext, run:\n\t\e[33mkubectl port-forward svc/argocd-server -n argocd 8080:443\e[0m"
echo -e "And then retrieve the password with:\n\t\e[33margocd admin initial-password -n argocd\e[0m"