# Observability module

> Status: ✅ Tested (Prometheus, Grafana, node-exporter, kube-state-metrics, blackbox) | 🟡 Example (Loki, Tempo, Promtail, alerting, dashboards, Mimir)

Minimal Prometheus + Grafana stack. Falco/Trivy optional.

- `prometheus-*.yaml` – Prometheus server and config.
- `grafana-*.yaml` – Grafana deployment and service.
- `node-exporter-*.yaml` – node metrics.
- `kube-state-metrics-*.yaml` – cluster state metrics.

Secrets (Grafana admin password) come from a Secret named `grafana-admin`
created out-of-band or via Vault.