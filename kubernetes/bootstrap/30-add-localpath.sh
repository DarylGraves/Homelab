#!/usr/bin/env bash
set -euo pipefail

kubectl apply -f https://raw.githubusercontent.com/rancher/local-path-provisioner/master/deploy/local-path-storage.yaml

# Allow Talos to use local-path-storage (it's disabled by default)
kubectl label namespace local-path-storage pod-security.kubernetes.io/enforce=privileged --overwrite

# Use a writable path on Talos instead of read-only /opt
kubectl patch configmap local-path-config -n local-path-storage --type merge -p '{
  "data": {
    "config.json": "{\n  \"nodePathMap\": [\n    {\n      \"node\": \"DEFAULT_PATH_FOR_NON_LISTED_NODES\",\n      \"paths\": [\"/var/local-path-provisioner\"]\n    }\n  ]\n}"
  }
}'

# Set local-path as the cluster default StorageClass
kubectl patch storageclass local-path -p '{"metadata": {"annotations":{"storageclass.kubernetes.io/is-default-class":"true"}}}'
