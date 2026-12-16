# 01. Konfigurasi iDRAC & Bare-Metal (`pve-node-01`)

## Konfigurasi Utama
1. **Akses Out-of-Band (`idrac-node-01.oob.internal`)**: Mode NIC `Dedicated`, IP statis `10.10.10.11/24`, Gateway `10.10.10.1`.
2. **BIOS & Virtualisasi**: `VT-x / AMD-V` Enabled, `SR-IOV Global Enable` Enabled, System Profile `Performance`.
3. **Storage Controller**: Virtual Disk 0 (OS Hypervisor) & Virtual Disk 1 (VM Storage Pool).

## Verifikasi
- Web UI iDRAC (`https://10.10.10.11`) dan HTML5 Virtual Console dapat diakses untuk instalasi OS hypervisor.
