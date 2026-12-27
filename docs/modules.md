# Modules

Each module is self-contained with its own README, manifests and (where relevant)
Helm values. Modules are composed via ArgoCD app-of-apps or applied directly.

## Kubernetes (`modules/kubernetes/`)

Status: ✅ tested | 🟡 example | 🔴 untested

- `base/` – namespaces, RBAC, storage classes, PDB, quotas, limits. ✅
- `networking/` – CNI, gateway, ingress, network policies, Cilium. ✅
- `storage/` – Longhorn, PVCs, storage classes, Velero. ✅
- `security/` – Kyverno, PSA, Falco, cert-manager. ✅ | sealed/external secrets. 🟡
- `observability/` – Prometheus, Grafana, node-exporter, kube-state-metrics, blackbox. ✅ | Loki, Tempo, alerting, dashboards, Mimir. 🟡
- `argorollout/` – Canary rollout. ✅
- `overlays/` – Kustomize dev/prod overlays. 🟡
- `helm/` – example Helm values (Harbor). 🟡
- `terraform/` – example Terraform (Hetzner). 🟡

## GitOps (`modules/gitops/`)

- `argocd/` – ArgoCD server config and root-app.
- `apps/` – application manifests and overlays.

## CI/CD (`modules/ci-cd/`)

- `jenkins/` – Jenkins controller, CasC, pipelines.
- `github-actions/` – reusable workflows.

## Docker (`modules/docker/`)

- `compose/` – local development stacks.

## Scripts (`modules/scripts/`)

- Operational helpers, reconciliation and smoke tests.