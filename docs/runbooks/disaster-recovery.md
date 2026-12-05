# Runbook: Disaster Recovery

## Scenario: Cluster loss

1. Provision new cluster.
2. Install ArgoCD: `kubectl apply -f modules/gitops/argocd/root-app.yaml`.
3. Restore secrets from Vault backup.
4. Restore data from Velero backup:
   ```bash
   velero restore create --from-backup <backup-name>
   ```
5. Verify all applications sync in ArgoCD.

## Scenario: Data corruption

1. Identify corrupted resource.
2. Restore from Velero backup:
   ```bash
   velero restore create --from-backup <backup-name> --include-resources <resource>
   ```
3. Verify application health.