# Sanitisation checklist

Before publishing or contributing, verify:

- [ ] No real domains (use `example.com`).
- [ ] No real IPs (use `203.0.113.x` or placeholders).
- [ ] No tokens, passwords, SSH keys or kubeconfigs.
- [ ] No real email addresses or personal identifiers.
- [ ] No cluster-specific names that leak infrastructure.
- [ ] Secrets moved to Vault / `.env` (gitignored).
- [ ] History squashed if any secret was ever committed.

## Automated checks

Run these before pushing:

```bash
# search for common secret patterns
grep -RniE "token|password|secret|api[_-]?key|-----BEGIN" . --exclude-dir=.git || true

# search for real-looking domains/IPs (adjust to your own)
grep -RnoE "[a-z0-9.-]+\\.(com|net|org|io)" . | grep -v example.com || true
```