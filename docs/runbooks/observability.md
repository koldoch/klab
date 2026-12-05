# Runbook: Observability

## Prometheus

- Check targets: http://prometheus:9090/targets
- Check alerts: http://prometheus:9090/alerts

## Grafana

- Dashboards: http://grafana:3000
- Default user: admin (password from secret `grafana-admin`)

## Loki

- Query logs: http://loki:3100
- Use Grafana Explore with Loki datasource.

## Tempo

- Query traces: http://tempo:3200
- Use Grafana Explore with Tempo datasource.

## Alertmanager

- Check alerts: http://alertmanager:9093
- Configure receivers in `alertmanager-config.yaml`.