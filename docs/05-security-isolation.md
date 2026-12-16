# 05. Arsitektur Isolasi High-Risk DMZ & Hypervisor Firewall

## Segmentasi Jaringan (Zero Lateral Movement)
- **Management Plane (`vmbr0` — `10.10.10.0/24`):** Khusus Dell iDRAC, Proxmox Web UI, dan APC UPS NMC.
- **High-Risk DMZ Plane (`vmbr1` / VLAN 50 — `172.16.50.0/24`):** Khusus trafik VM VPS. Bridge `vmbr1` tidak memiliki IP di sisi host Proxmox.

## Kebijakan Proxmox Firewall
- **Inbound Host:** Hanya mengizinkan port manajemen (`8006`, `6547`) dari IP Admin/Bastion serta `UDP 3052` dari UPS NMC.
- **Outbound VM (Egress Filtering):** Memblokir akses keluar VM ke blok IP privat (`10.0.0.0/8`, `172.16.0.0/12`, `192.168.0.0/16`) dan port `TCP 25` (SMTP).
- **Interface Hardening:** Mengaktifkan *MAC Filter* dan *Network Rate Limit* pada tiap *virtual NIC* VM.
