# ArgoCD module

Installs ArgoCD (via Helm or upstream manifests) and bootstraps a root
application that manages everything else (app-of-apps pattern).

## Files

- `root-app.yaml` – the single ArgoCD Application that points at `../apps/`.
- `values.yaml` – example Helm values for the ArgoCD chart (sanitised).

## Usage

1. Install ArgoCD in the `argocd` namespace.
2. `kubectl apply -f root-app.yaml`.
3. ArgoCD will sync `modules/gitops/apps/` and create child applications.

Secrets and cluster-specific config stay out of git.