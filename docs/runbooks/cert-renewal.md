# Runbook: Certificate Renewal

## Automatic (cert-manager)

cert-manager renews certificates automatically before expiry. Check:

```bash
kubectl get certificates -A
kubectl describe certificate <name> -n <ns>
```

## Manual (Let's Encrypt)

1. Verify ClusterIssuer is ready:
   ```bash
   kubectl get clusterissuer
   ```
2. Force renewal:
   ```bash
   kubectl delete secret <tls-secret> -n <ns>
   ```
   cert-manager will re-issue.