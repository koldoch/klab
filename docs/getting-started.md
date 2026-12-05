# Getting started

## Prerequisites

- A Kubernetes cluster (k3s, kind, or managed) or Docker for local dev.
- `kubectl`, `helm`, `argocd` CLI (optional).
- A container registry (Harbor, GHCR, etc.).
- Vault or another secret store for production.

## Steps

1. **Clone** the repository.
2. **Configure environment**: `cp .env.example .env` and edit placeholders.
3. **Bootstrap cluster**: apply `modules/kubernetes/base/`.
4. **Install ArgoCD**: apply `modules/gitops/argocd/`.
5. **Register apps**: point ArgoCD at `modules/gitops/apps/`.
6. **Set up CI/CD**: configure `modules/ci-cd/`.
7. **Observability**: apply `modules/kubernetes/observability/`.

## Validation

- `kubectl get nodes` – cluster reachable.
- `kubectl get applications -n argocd` – apps syncing.
- Grafana reachable on its ingress host.

> Note: manifests in this repo are templates. Replace placeholders
> (`example.com`, `replace-me`) with your own values before applying.