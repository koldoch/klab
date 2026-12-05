# Architecture

## Overview

klab follows a **modular GitOps** approach:

```
┌──────────────┐     ┌──────────────┐     ┌──────────────┐
│   Git repo   │────▶│   ArgoCD     │────▶│  Kubernetes  │
│  (klab)      │     │  (root-app)  │     │   cluster    │
└──────────────┘     └──────────────┘     └──────┬───────┘
                                                 │
                       ┌─────────────────────────┼────────────────────┐
                       ▼                         ▼                    ▼
               ┌──────────────┐         ┌──────────────┐     ┌──────────────┐
               │  Namespaces  │         │  Observability│     │   CI/CD      │
               │  & policies  │         │  (Prom/Graf)  │     │  (Jenkins)   │
               └──────────────┘         └──────────────┘     └──────────────┘
```

## Layers

1. **Cluster bootstrap** – CNI (Cilium), cert-manager, storage classes, RBAC.
2. **Platform services** – ingress/gateway, Vault, Keycloak, PostgreSQL, object storage.
3. **Application delivery** – ArgoCD apps, canary rollouts, image promotion.
4. **Observability & security** – metrics, logs, Falco, Kyverno, network policies.
5. **Local development** – Docker Compose mirrors of production services.

## Principles

- Declarative over imperative.
- Secrets never in git (Vault / sealed secrets).
- Environment values parameterised via `.env` / Helm values.
- Small, composable modules with their own README.