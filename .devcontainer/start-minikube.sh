#!/usr/bin/env bash
# Arranca minikube con el driver de Docker cuando el daemon está listo.
set -euo pipefail

echo "Esperando a que Docker esté listo..."
for i in $(seq 1 60); do
  if docker info >/dev/null 2>&1; then break; fi
  sleep 2
done

if minikube status >/dev/null 2>&1; then
  echo "minikube ya está corriendo."
else
  minikube start --driver=docker --cpus=2 --memory=4096
fi

kubectl get nodes
