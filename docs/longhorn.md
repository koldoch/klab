# Longhorn

Distributed block storage for Kubernetes, tested on k3s. The `longhorn`
StorageClass is used for new PVCs; existing `local-path` claims remain on their
original class and are not migrated automatically.

## Architecture

| Field | Value |
| :--- | :--- |
| Namespace | `longhorn-system` |
| ArgoCD Application | `longhorn-app` (optional, sync-wave 1) |
| Chart | `longhorn` `1.13.1` from `https://charts.longhorn.io` |
| Helm values | `modules/kubernetes/storage/longhorn-values.example.yaml` |
| Components | `longhorn-manager`, CSI plugin/attacher/provisioner/resizer/snapshotter, `longhorn-ui`, instance-manager |
| UI | ClusterIP `longhorn-frontend`; no HTTPRoute or public Ingress |

The UI is not published on the gateway. To open it:

```bash
kubectl -n longhorn-system port-forward svc/longhorn-frontend 8080:80
# http://localhost:8080
```

## Nodes and disks

Use a dedicated disk path on at least two schedulable nodes:

| Node | Scheduling | Disk | Use |
| :--- | :--- | :--- | :--- |
| `<worker-a>` | `allowScheduling: true` | `/var/lib/longhorn` | Longhorn replicas |
| `<worker-b>` | `allowScheduling: true` | `/var/lib/longhorn` | Longhorn replicas |
| `<optional-node>` | `allowScheduling: false` | none | No Longhorn replicas |

- Set `defaultDataPath` to `/var/lib/longhorn` on each schedulable node.
- Longhorn needs at least two nodes with disks to keep two replicas available.
- `node-drain-policy=block-if-contains-last-replica` blocks draining a node if
  it holds the last replica of a volume.

## StorageClasses

| StorageClass | Provisioner | Default | Binding | Reclaim | Expansion |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `longhorn` | `driver.longhorn.io` | yes (new PVCs) | `Immediate` | `Delete` | yes |
| `local-path` | `rancher.io/local-path` | legacy | `WaitForFirstConsumer` | `Delete` | no |
| `longhorn-static` | `driver.longhorn.io` | no | `Immediate` | `Delete` | yes |

Only one StorageClass should be the cluster default. Existing PVCs keep the
StorageClass they were created with, so switching the default does not move
existing data.

Main `longhorn` parameters from the example values:

- `defaultReplicaCount` / `defaultClassReplicaCount`: `2`.
- `defaultDataLocality`: `disabled`.
- `defaultFsType`: `ext4`.
- `volumeBindingMode: Immediate` and `allowVolumeExpansion: true`.
- `backupTargetName: default`.

## Volumes

Check that every Longhorn volume is `attached` and `healthy`, and that its
replicas are `running` across at least two schedulable nodes:

```bash
kubectl get volumes.longhorn.io -n longhorn-system
kubectl get replicas.longhorn.io -n longhorn-system -o wide
```

Stateful workloads that remain on `local-path` have no Longhorn replicas and
depend on the node where their volume lives. Migrate them by backing up the
data, recreating the PVC with `storageClassName: longhorn`, and restoring the
data during a controlled maintenance window.

## Settings

- `default-data-path=/var/lib/longhorn`.
- `default-replica-count={"v1":"2","v2":"2"}`.
- `replica-auto-balance=disabled`: replicas are not rebalanced automatically
  when capacity changes or nodes are added.
- `auto-salvage=true`: a degraded volume can attach automatically using the
  available replicas.
- `replica-soft-anti-affinity=false` and `replica-zone-soft-anti-affinity=true`.
- `node-drain-policy=block-if-contains-last-replica`.
- `storage-minimal-available-percentage=25`: below that free-space percentage
  the disk stops accepting new replicas.

## Backups and high availability

- No backup target is configured by default. The `default` `BackupTarget` is
  empty and no `BackupVolume` or `RecurringJob` exists.
- Replicas are not backups. Configure an external S3/NFS target and a
  `RecurringJob` before storing critical data.
- With `replica-auto-balance=disabled`, monitor free space and replica placement
  manually.
- With two replicas on two schedulable nodes, one node failure is tolerated.
  Increase both node count and replica count for higher availability.

## Operations

```bash
kubectl -n longhorn-system get pods
kubectl get nodes.longhorn.io -n longhorn-system
kubectl get volumes.longhorn.io -n longhorn-system
kubectl get replicas.longhorn.io -n longhorn-system -o wide
kubectl get storageclass longhorn -o yaml
```

Expected state:

- `longhorn-manager` and `longhorn-csi-plugin` pods Running on schedulable nodes.
- All volumes `attached` with robustness `healthy`.
- Replicas `running` distributed across the schedulable nodes.

## Changes and uninstall

- Change Longhorn values in Git and let Helm/ArgoCD reconcile them.
- Do not delete Longhorn while PVCs or volumes still exist.
- Before uninstalling, back up data and remove workloads/PVCs. Follow the
  official Longhorn uninstall procedure and confirm the uninstall flag; the
  pre-delete hook fails while `deleting-confirmation-flag=false` and can leave
  the Application stuck with finalizers.
- After a node reboot, verify that volumes return to `healthy` and that all
  replicas are `running` on the schedulable nodes.

Updated: 2026-12-27.
