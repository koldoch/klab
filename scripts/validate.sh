#!/usr/bin/env bash
set -euo pipefail

echo "==> Checking for secret-like patterns"
if grep -RniE "AKIA[0-9A-Z]{16}|-----BEGIN (RSA |EC |OPENSSH )?PRIVATE KEY-----" . --exclude-dir=.git; then
  echo "Potential secret detected" >&2
  exit 1
fi

echo "==> Checking for internal references"
if grep -RniE "vetterhq\.com|kefsoft\.com|local\.net|88\.14\.220|10\.1\.0\.|10\.8\.0\.|kmirena|gitea-app-http" . --exclude-dir=.git --exclude="validate.sh" --exclude="sanitize.yml"; then
  echo "Internal reference detected" >&2
  exit 1
fi

echo "==> Checking for real domains"
if grep -RnoE "[a-z0-9.-]+\.(com|net|org|io)" . --exclude-dir=.git \
  | grep -v "example.com" | grep -v "github.com" | grep -v "kubernetes.io" \
  | grep -v "registry.k8s.io" | grep -v "quay.io" | grep -v "prom/" \
  | grep -v "longhorn.io" | grep -v "\.io:" | grep -v "apiVersion" | grep -v "apiGroups" \
  | grep -viE "argoproj\.io|kyverno\.io|storage\.k8s\.io|networking\.k8s\.io|rbac\.authorization\.k8s\.io|kustomize\.config\.k8s\.io|velero\.io|rancher\.io|cilium\.io|cert-manager\.io|letsencrypt\.org|monitoring\.coreos\.com|img\.shields\.io|ko-fi\.com|buymeacoffee\.com|github\.com|hetzner\.cloud|hooks\.slack\.com|bitnami\.com|external-secrets\.io|get\.k3s\.io|raw\.githubusercontent\.com|vault\.hashicorp\.com|conventionalcommits\.org|contributor-covenant\.org"; then
  echo "Potential real domain detected" >&2
  exit 1
fi

echo "==> YAML syntax check"
if command -v yamllint >/dev/null 2>&1; then
  yamllint -d relaxed . || true
fi

echo "OK"