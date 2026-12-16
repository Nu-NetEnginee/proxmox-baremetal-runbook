# Enterprise Bare-Metal Virtualization Runbook (`pve-node-01`)

Dokumentasi teknis dan SOP pengelolaan **Proxmox VE 9** pada server bare-metal **`pve-node-01`**, mencakup manajemen *out-of-band* (iDRAC), proteksi daya (APC UPS & PCNS v5.2.0), isolasi *high-risk* DMZ, serta panduan *provisioning* VPS berbasis Cloud-Init.

## Daftar Dokumentasi & SOP
- [x] **Tahap 1:** Konfigurasi BIOS, Storage RAID, & iDRAC (`docs/01-idrac-baremetal.md`)
- [x] **Tahap 2:** Instalasi Proxmox VE 9 & Repositori (`docs/02-proxmox-baseline.md`)
- [x] **Tahap 3:** Integrasi UPS & PCNS v5.2.0 (`docs/03-ups-pcns-setup.md`)
- [x] **Tahap 4:** Panduan Template Cloud-Init & Provisioning VPS (`docs/04-vps-provisioning.md` & `scripts/build-cloudinit-template.sh`)
- [x] **Tahap 5:** Arsitektur Isolasi High-Risk DMZ & Firewall (`docs/05-security-isolation.md`)
