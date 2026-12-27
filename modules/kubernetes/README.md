# Kubernetes module

> Status: ✅ Tested (base) | 🟡 Example (others)

Base Kubernetes manifests grouped by concern.

Subfolders:

- `base/` – namespaces, RBAC, storage classes.
- `networking/` – CNI, gateway, ingress, network policies.
- `storage/` – Longhorn, PVCs, storage classes, Velero.
- `security/` – Kyverno policies, PSA, Falco.
- `observability/` – Prometheus, Grafana, exporters.

Each subfolder contains a README and placeholder manifests. Replace placeholders
before applying.