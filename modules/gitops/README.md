# GitOps module

> Status: ✅ Tested (ArgoCD, Argo Rollouts) | 🟡 Example (ApplicationSet, notifications)

ArgoCD-based delivery.

- `argocd/` – ArgoCD server configuration and root-app.
- `apps/` – application manifests and environment overlays.

Pattern: a single root application points at `apps/`, which in turn manages
per-service applications (app-of-apps).