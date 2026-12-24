#!/usr/bin/bash
# https://github.com/kubernetes-csi/csi-driver-smb

curl -skSL https://raw.githubusercontent.com/kubernetes-csi/csi-driver-smb/v1.20.4/deploy/install-driver.sh | bash -s v1.20.4 --

echo -e "\nTo add a secret, run:\n\t\e[33mkubectl create secret generic <SECRET_NAME> --from-literal=username='<USERNAME>' --from-literal=password='<PASSWORD>'\e[0m"