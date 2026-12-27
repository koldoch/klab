# klab

**klab** is a clean, modular and reproducible homelab / self-hosted infrastructure template.

It packages the reusable parts of a real-world GitOps platform (Kubernetes, ArgoCD,
CI/CD, observability, security and local Docker development) into a sanitised,
public-ready repository. No real secrets, domains, IPs or personal data are included.

> Status: early scaffolding. Modules are being extracted and documented.

---

## ✨ What's inside

- **Kubernetes base** – namespaces, RBAC, network policies, storage classes.
- **Storage** – Longhorn distributed block storage and Velero backups.
- **GitOps** – ArgoCD root-app pattern, app-of-apps, environment overlays.
- **CI/CD** – Jenkins + GitHub Actions pipelines, image build/sign/scan.
- **Observability** – Prometheus, Grafana, Falco, probes and dashboards.
- **Security** – Kyverno policies, PSA, Vault integration, TLS automation.
- **Local dev** – Docker Compose stacks mirroring production services.
- **Scripts** – operational helpers, reconciliation and smoke tests.

---

## 📁 Repository layout

```text
klab/
├── docs/                  # Architecture, guides and runbooks
├── modules/               # Reusable infrastructure modules
│   ├── kubernetes/        # K8s manifests by concern
│   ├── gitops/            # ArgoCD apps and policies
│   ├── ci-cd/             # Pipelines
│   ├── docker/            # Local development stacks
│   └── scripts/           # Operational utilities
├── examples/              # Minimal end-to-end examples
├── templates/             # Starter templates (.env, manifests)
├── .github/               # Workflows and funding
└── .env.example           # Environment template (no secrets)
```

---

> Part of the klab ecosystem — see also [amalur-idp](https://github.com/koldoch/amalur-idp) (Backstage developer portal).

## 🚀 Quick start

### Minimal (recommended for beginners)

Follow [`docs/getting-started-minimal.md`](docs/getting-started-minimal.md) to get a
working cluster with monitoring in under an hour.

### Full

1. Clone the repository.
2. Copy `.env.example` to `.env` and adjust placeholders.
3. Read [`docs/getting-started.md`](docs/getting-started.md).
4. Pick a module from [`modules/`](modules/) and follow its README.

> **Note:** Modules marked 🟡 (example) or 🔴 (untested) may need adjustments.
> Start with ✅ (tested) modules only.

---

## 🔐 Security & sanitisation

This repository is designed to be **safe to publish**:

- No real secrets, tokens, SSH keys or passwords.
- No real domains, IPs or personal identifiers – only placeholders.
- Environment-specific values live in `.env` (gitignored) or Vault.
- See [`docs/security.md`](docs/security.md) and [`docs/sanitization.md`](docs/sanitization.md).

If you find a leaked secret, please open a private security report instead of a public issue.

---

## 🤝 Contributing

Contributions are welcome. Please:

1. Keep modules small and focused.
2. Document new modules in `docs/modules.md`.
3. Never commit real secrets or environment-specific values.
4. Add tests or validation steps where applicable.

---

## 💖 Support

klab is free and open-source. If it saves you time:

⭐ **Starring the repo** or sharing your setup in Discussions helps more than anything.

[![Ko-fi](https://img.shields.io/badge/Ko--fi-Support%20me-ff5e5b?logo=ko-fi)](https://ko-fi.com/koldoch)

Using it, sharing feedback, or opening issues is already a great contribution.
If you've found it useful and want to say thanks, a coffee is always appreciated. 🙏

### Cloud

I use **Hetzner Cloud** for external ingress, WireGuard relay and off-site backups
(Velero → Hetzner Object Storage). It's cheap and reliable.

---

## 📜 License

Released under the [MIT License](LICENSE).