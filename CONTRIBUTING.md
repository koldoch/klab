# Contributing to klab

Thanks for your interest. Please follow these rules:

> **Note:** This repository is mirrored from an internal Gitea instance.
> Pull requests opened on GitHub are welcome and will be reviewed and
> synced to the internal instance. Please be patient with review times.

1. Keep modules small and focused.
2. Document every new module in `docs/modules.md`.
3. Never commit real secrets, domains, IPs or personal data.
4. Run the sanitisation checks before opening a PR:
   ```bash
   grep -RniE "token|password|secret|api[_-]?key" . --exclude-dir=.git || true
   ```
5. Prefer placeholders (`example.com`, `replace-me`) and `.env` for values.
6. Add tests/validation steps where applicable.