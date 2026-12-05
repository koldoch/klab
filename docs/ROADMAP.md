# Roadmap

## Status legend

- ✅ Tested in production (homelab/Hetzner)
- 🟡 Example (based on experience, not yet validated)
- 🔴 Untested (theoretical)

## Current state (v0.2.0)

- [x] Repository created (private)
- [x] CI/CD (sanitize-check, security-scan, test)
- [x] Branch protection (Gitea)
- [x] Documentation (architecture, getting-started, minimal, modules, security, roadmap, runbooks)
- [x] Monetization (Ko-fi, discreet)
- [x] Cross-link to amalur-idp
- [ ] Release v0.2.0 (manual on GitHub — token lacks access)
- [ ] GitHub Topics (manual — token lacks access)
- [ ] GitHub Discussions (manual — token lacks access)

### Tested ✅
- [x] Kubernetes base (namespaces, RBAC, storage, quotas, limits, PDB)
- [x] Network policies
- [x] Cilium
- [x] Observability (Prometheus, Grafana, node-exporter, kube-state-metrics, blackbox)
- [x] GitOps (ArgoCD root-app, Argo Rollouts canary)
- [x] Security (Kyverno, Falco, cert-manager)
- [x] Storage (Velero schedules)
- [x] CI (sanitize-check, security-scan, test)

### Example 🟡
- [ ] Loki + Promtail
- [ ] Tempo (OTLP)
- [ ] Alertmanager
- [ ] Mimir (long-term storage)
- [ ] Kyverno (sealed/external secrets)
- [ ] Traefik IngressRoute
- [ ] Kustomize overlays (dev/prod)
- [ ] Terraform (Hetzner)
- [ ] Helm (Harbor values)

## v0.3.0

- [ ] Falco full ruleset (tested)
- [ ] Kyverno policy library (tested)
- [ ] Velero install + restore runbook (tested)
- [ ] ArgoCD notifications (tested)
- [ ] External Secrets Operator (tested)
- [ ] Sealed Secrets (tested)
- [ ] Loki/Tempo validated end-to-end
- [ ] Alertmanager validated end-to-end

## v0.4.0

- [ ] Terraform modules (Hetzner, AWS)
- [ ] Helm charts (common services)
- [ ] Argo Rollouts examples (blue/green)
- [ ] Observability stack (Loki, Tempo, Mimir) validated
- [ ] Backup/restore automation
- [ ] Multi-cluster support

## v1.0.0

- [ ] Full GitOps reference architecture
- [ ] Security hardening guide
- [ ] Complete runbook set
- [ ] All modules tested ✅
- [ ] Public release with documentation site