# Publishing klab (private first)

## Create a private repository

### GitHub
1. Create a new **private** repo named `klab` on GitHub.
2. Add remote:
   ```bash
   git remote add origin https://github.com/<user>/klab.git
   git push -u origin main
   ```

### Gitea (homelab/Hetzner)
1. Create repo via web UI or API:
   ```bash
   curl -H "Authorization: token <TOKEN>" \
     -X POST https://<gitea-host>/api/v1/user/repos \
     -d '{"name":"klab","private":true}'
   ```
2. Push:
   ```bash
   git remote add origin https://<gitea-host>/<user>/klab.git
   git push -u origin main
   ```

## Current status

- **Gitea (private):** `your-gitea-user/klab` — complete, including CI workflow.
- **GitHub (private):** `koldoch/klab` — complete (including CI workflow).

## Validate before making public

- Run `./scripts/validate.sh`.
- Review `git log -p` for any leaked data.
- Enable branch protection on `main`.
- When ready, flip visibility to public.