#!/bin/bash

echo "Adding SMB Credentials for NAS Storage"

read -p "Enter username: " uservar
read -sp "Enter password: " passvar

kubectl create secret generic "nas-creds" --from-literal=username=$uservar --from-literal=password=$passvar