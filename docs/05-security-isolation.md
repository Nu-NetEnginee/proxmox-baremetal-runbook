# 05. Konfigurasi Jaringan, Firewall, & Storage Backup

## 1. Baseline Jaringan Host & Segmentasi VLAN Per-Node
- **Host Bridge:** `vmbr0` pada `nic0` (`bridge-stp off`, `bridge-fd 0`), antarmuka `nic1` berstatus `manual`.
- **Segmentasi Guest:** Setiap *hypervisor node* menggunakan **VLAN ID dan subnet `/22` terpisah** melalui `vmbr0` (`firewall=1`):
  - `pve-node-01`: VLAN `110` (`10.10.40.0/22`)
  - `pve-node-02`: VLAN `111` (`10.10.44.0/22`)

## 2. Kebijakan Proxmox Firewall (`cluster.fw`)
- Mengaktifkan firewall di level *cluster* (`enable: 1`) tanpa aturan tambahan pada `host.fw`.
- **Inbound Rules:** Mengizinkan `TCP 6547` & `UDP 3052` (PCNS UPS) serta membatasi akses Web UI (`TCP 8006`) hanya dari subnet Management dan VPN.

## 3. Shared Backup Storage (NFS)
- Menghubungkan *shared NFS storage* (`content: backup`) ke seluruh node dengan kebijakan retensi `keep-last=14`.
