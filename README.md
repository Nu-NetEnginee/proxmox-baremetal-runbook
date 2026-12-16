# Enterprise Bare-Metal Virtualization Runbook (`pve-node-01`)

Dokumentasi teknis dan *Standard Operating Procedure* (SOP) pengelolaan infrastruktur virtualisasi **Proxmox VE 9** pada server bare-metal **`pve-node-01`**, mencakup manajemen *out-of-band* (iDRAC), otomasi proteksi daya (APC UPS & PCNS v5.2.0), isolasi segmen *high-risk* DMZ, serta *provisioning* VPS berbasis Cloud-Init.

## 1. Ringkasan Arsitektur (Sanitized)

| Komponen | Konfigurasi |
| :--- | :--- |
| **Hostname Hypervisor** | `pve-node-01.corp.internal` |
| **Service Tag** | `<REDACTED_SERVICE_TAG>` |
| **Out-of-Band (Dell iDRAC)** | `10.10.10.11/24` (Dedicated NIC) |
| **Hypervisor (Proxmox VE 9)** | `10.10.10.12/24` (`vmbr0` - Debian Trixie) |
| **Proteksi Daya (UPS NMC)** | `10.10.10.15/24` + PCNS v5.2.0 |
| **Segmen Workload VPS** | `172.16.50.0/24` (`vmbr1` / VLAN 50 Isolated DMZ) |

## 2. Progres Implementasi

- [x] **Tahap 1:** Konfigurasi BIOS, Storage RAID, & iDRAC (`docs/01-idrac-baremetal.md`)
- [x] **Tahap 2:** Instalasi Proxmox VE 9 & Konfigurasi Repositori (`docs/02-proxmox-baseline.md`)
- [x] **Tahap 3 (Task 1):** Integrasi UPS & PCNS v5.2.0 (`docs/03-ups-pcns-setup.md`)
- [x] **Arsitektur Keamanan:** Desain Isolasi High-Risk DMZ & Firewall (`docs/05-security-isolation.md`)
- [ ] **Tahap 4 (Task 2):** Template Cloud-Init & Log Provisioning VPS (`docs/04-vps-provisioning.md`)
