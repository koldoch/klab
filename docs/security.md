# Security

## Secrets

- Never commit secrets. Use Vault, Sealed Secrets or SOPS.
- `.env` files are gitignored; only `.env.example` is tracked.
- Rotate any credential that was ever committed, even in history.

## Network

- Default-deny ingress/egress where possible.
- Expose services only via the gateway / VPN.
- Use network policies per namespace.

## Pod security

- Enforce Pod Security Admission (baseline/restricted) per namespace.
- Run workloads as non-root where feasible.
- Use read-only root filesystems and drop capabilities.

## Supply chain

- Sign images (Cosign) and scan them (Trivy).
- Pin image digests in production overlays.