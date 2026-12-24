#!/bin/bash
echo "Manual Steps:"
echo -e "- If running in Dev (Rancher-Desktop), disable the built in Traefik as Argo CD's deployment will conflict:\n\t\e[33mPreferences -> Kubernetes -> Uncheck Enable Traefik\e[0m"
echo -e "- Enable port forwarding for Argo CD to set up the admin credentials:\n\t\e[33mkubectl port-forward svc/argocd-server -n argocd 8080:443\e[0m"
echo -e "- Retrieve the default admin password for Argo CD:\n\t\e[33margocd admin initial-password -n argocd\e[0m"
echo -e "- Change the password in Argo CD:\n\t\e[33mUser Info -> Update Password (Not in settings!)\e[0m"