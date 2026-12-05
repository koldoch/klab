# Runbook: Incident Response

## 1. Detect
- Check Grafana dashboards (CPU, memory, restarts).
- Check Prometheus alerts.
- Check Falco for security events.

## 2. Triage
- Identify affected namespace/service.
- Check pod logs: `kubectl logs -n <ns> <pod>`.
- Check events: `kubectl get events -n <ns>`.

## 3. Mitigate
- Restart deployment: `kubectl rollout restart deployment/<name> -n <ns>`.
- Rollback: `kubectl rollout undo deployment/<name> -n <ns>`.
- Scale up: `kubectl scale deployment/<name> --replicas=3 -n <ns>`.

## 4. Post-incident
- Write postmortem.
- Update runbooks.
- Add monitoring/alerting if missing.