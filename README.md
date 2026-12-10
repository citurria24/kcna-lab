# KCNA Lab

Entorno listo para practicar Kubernetes para la certificación **KCNA** en GitHub Codespaces.
Trae Docker, minikube, kubectl y helm, y arranca minikube solo (`--driver=docker`).

## Cómo abrirlo

1. En este repo: **Code → Codespaces → ⋯ → New with options**.
2. Elegí la máquina de **4 cores** (el repo ya la pide como mínimo).
3. **Create codespace**. La primera vez tarda unos minutos: instala las herramientas y levanta minikube.
4. Cuando abra la terminal, chequeá con `kubectl get nodes` (tiene que aparecer `minikube` en `Ready`).

Si minikube no quedó arriba: `bash .devcontainer/start-minikube.sh`.

## Comandos básicos

```bash
# Cluster
minikube status
kubectl get nodes
kubectl get pods -A

# Primer deployment
kubectl create deployment hola --image=nginx
kubectl expose deployment hola --port=80 --type=NodePort
kubectl get pods,svc
minikube service hola --url        # URL para probarlo con curl

# Escalar y limpiar
kubectl scale deployment hola --replicas=3
kubectl delete deployment,svc hola

# Helm
helm repo add bitnami https://charts.bitnami.com/bitnami
helm install mi-redis bitnami/redis
helm list
helm uninstall mi-redis

# Explorar recursos
kubectl api-resources
kubectl explain pod.spec
```

## ⚠️ Apagá el codespace cuando termines

El plan gratis de GitHub da **120 horas-núcleo por mes**. Con 4 cores eso son **~30 horas de uso**.

- Para frenarlo: **Code → Codespaces → ⋯ → Stop codespace**, o desde https://github.com/codespaces.
- Por defecto se apaga solo tras 30 minutos sin actividad; podés bajarlo a 10 en
  https://github.com/settings/codespaces (**Default idle timeout**).
- El almacenamiento también cuenta (15 GB/mes gratis): borrá los codespaces que no uses.
