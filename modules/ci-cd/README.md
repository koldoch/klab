# CI/CD module

Pipelines for building, testing, signing and promoting images.

- `jenkins/` – Jenkins controller (CasC), pipelines.
- `github-actions/` – reusable workflows.

Secrets are injected via Vault or repository secrets; never stored here.