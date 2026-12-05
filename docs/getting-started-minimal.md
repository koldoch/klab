# Getting started (minimal)

This guide gets you a working cluster with monitoring in under an hour.
It uses only **tested** modules.

## Prerequisites

- A single-node Kubernetes cluster (k3s recommended).
- `kubectl` and `helm` installed.
- 2 GB RAM minimum (4 GB recommended).

## Step 1: Bootstrap cluster (k3s)

```bash
curl -sfL https://get.k3s.io | sh -
```

## Step 2: Apply base manifests

```bash
kubectl apply -k modules/kubernetes/base/
```

This creates namespaces, RBAC, storage classes, quotas and limits.

## Step 3: Deploy Prometheus + Grafana

```bash
kubectl apply -f modules/kubernetes/observability/prometheus-config.yaml
kubectl apply -f modules/kubernetes/observability/prometheus-deployment.yaml
kubectl apply -f modules/kubernetes/observability/grafana-deployment.yaml
kubectl apply -f modules/kubernetes/observability/node-exporter-daemonset.yaml
kubectl apply -f modules/kubernetes/observability/kube-state-metrics.yaml
```

## Step 4: Access Grafana

```bash
kubectl port-forward -n observability svc/grafana 3000:3000
```

Open http://localhost:3000 (admin / password from secret `grafana-admin`).

## Step 5: Add ArgoCD (optional)

```bash
kubectl create namespace argocd
kubectl apply -n argocd -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml
kubectl apply -f modules/gitops/argocd/root-app.yaml
```

## Next steps

- Add Loki/Tempo when you need logs/traces (see `modules/kubernetes/observability/`).
- Add Kyverno policies when you want enforcement.
- Add Velero when you need backups.

> **Note:** Modules marked 🟡 (example) or 🔴 (untested) in `docs/modules.md`
> may need adjustments. Start with ✅ (tested) modules only.