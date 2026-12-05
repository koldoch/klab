#!/usr/bin/env bash
# Publish klab as a PRIVATE repo to a Gitea instance.
# Usage:
#   GITEA_URL=https://gitea.example.com GITEA_TOKEN=xxx GITEA_OWNER=your-gitea-user ./scripts/publish-private.sh
set -euo pipefail

: "${GITEA_URL:?GITEA_URL required}"
: "${GITEA_TOKEN:?GITEA_TOKEN required}"
: "${GITEA_OWNER:=your-gitea-user}"

API="${GITEA_URL%/}/api/v1"

echo "==> Creating private repo 'klab' under ${GITEA_OWNER}"
curl -sS -X POST "${API}/user/repos" \
  -H "Authorization: token ${GITEA_TOKEN}" \
  -H "Content-Type: application/json" \
  -d "{\"name\":\"klab\",\"private\":true,\"description\":\"Modular homelab infrastructure template\"}" || true

REMOTE="${GITEA_URL%/}/${GITEA_OWNER}/klab.git"
if ! git remote get-url origin >/dev/null 2>&1; then
  git remote add origin "${REMOTE}"
else
  git remote set-url origin "${REMOTE}"
fi

echo "==> Pushing main (private)"
git push -u origin main