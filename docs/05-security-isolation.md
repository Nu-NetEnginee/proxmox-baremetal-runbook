# 05. Konfigurasi Jaringan, Firewall, & Storage Backup

## 1. Baseline Jaringan Host & Guest
- **Host Bridge:** `vmbr0` pada `nic0` (`bridge-stp off`, `bridge-fd 0`), antarmuka `nic1` berstatus `manual`.
- **Segmentasi Guest:** Seluruh VM/CT menggunakan `vmbr0` dengan **VLAN Tag `110`** (`firewall=1`).

## 2. Kebijakan Proxmox Firewall (`cluster.fw`)
- Mengaktifkan firewall di level *cluster* (`enable: 1`) tanpa aturan tambahan pada `host.fw`.
- **Inbound Rules:** Mengizinkan `TCP 6547` & `UDP 3052` (PCNS UPS) serta membatasi akses Web UI (`TCP 8006`) hanya dari subnet Management dan VPN.

## 3. Shared Backup Storage (NFS)
- Menghubungkan *shared NFS storage* (`content: backup`) ke seluruh node dengan kebijakan retensi `keep-last=14`.
