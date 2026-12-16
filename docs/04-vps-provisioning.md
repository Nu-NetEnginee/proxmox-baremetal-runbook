# 04. SOP Provisioning VPS & Log Inventaris

## Standar Operasional
1. **Clean Rebuild Only:** Dilarang memindahkan *snapshot* atau *disk image* dari lingkungan lama yang pernah tercemar; bangun ulang dari VM Template bersih.
2. **KVM Isolation:** Gunakan KVM Virtual Machine penuh (bukan LXC) agar *kernel* guest terisolasi dari host hypervisor.
3. **Graceful Shutdown Sync:** Atur **Start/Shutdown Order** pada setiap VM agar selaras dengan timer PCNS.

## Log Alokasi VPS (`pve-node-01`)
| VMID | Hostname | OS | vCPU | RAM | Storage | Segmen | Layanan | Tanggal |
| :--- | :--- | :--- | :---: | :---: | :---: | :--- | :--- | :--- |
| `9000` | `tpl-ubuntu-2404` | Ubuntu 24.04 | 2 | 2 GB | 20 GB | VLAN 50 | Cloud-Init Base Template | *(Next Task)* |
