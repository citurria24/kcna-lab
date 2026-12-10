#!/usr/bin/env bash
# Instala kubectl, minikube y helm (se corre una sola vez al crear el codespace).
set -euo pipefail
ARCH=$(dpkg --print-architecture)   # amd64 / arm64
TMP=$(mktemp -d)
cd "$TMP"

if ! command -v kubectl >/dev/null; then
  KVER=$(curl -fsSL https://dl.k8s.io/release/stable.txt)
  curl -fsSLo kubectl "https://dl.k8s.io/release/${KVER}/bin/linux/${ARCH}/kubectl"
  sudo install -m 0755 kubectl /usr/local/bin/kubectl
fi

if ! command -v minikube >/dev/null; then
  curl -fsSLo minikube "https://storage.googleapis.com/minikube/releases/latest/minikube-linux-${ARCH}"
  sudo install -m 0755 minikube /usr/local/bin/minikube
fi

if ! command -v helm >/dev/null; then
  curl -fsSL https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3 | bash
fi

# Autocompletado y alias "k"
{
  echo 'source <(kubectl completion bash)'
  echo 'alias k=kubectl'
  echo 'complete -o default -F __start_kubectl k'
  echo 'source <(helm completion bash)'
  echo 'source <(minikube completion bash)'
} >> ~/.bashrc

kubectl version --client
minikube version
helm version
