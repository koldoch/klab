# Runbook: Backup & Restore

## Backup (Velero)

```bash
velero backup create daily-$(date +%F) --include-namespaces '*'
velero backup get
```

## Restore

```bash
velero restore create --from-backup daily-2026-01-01
velero restore get
```

## Verify

- `kubectl get pods -A` – all running.
- Application health endpoints return 200.