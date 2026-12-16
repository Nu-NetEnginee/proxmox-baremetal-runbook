# 05. Konfigurasi Jaringan, Firewall, & Storage Backup

## 1. Baseline Jaringan Host (`vmbr0`)
- **Mode Bridge:** Menggunakan *standard Linux bridge* (`vlan_filtering 0`, `bridge-stp off`, `bridge-fd 0`) pada `nic0` tanpa mengaktifkan `bridge-vlan-aware`.
- **Antarmuka Cadangan:** `nic1` diset `manual` sebagai cadangan fisik.
- **Mekanisme VLAN Otomatis:** Proxmox otomatis membentuk *sub-interface* `nic0.<VLAN>` dan *bridge* internal `vmbr0v<VLAN>` saat antarmuka tamu (`net0`) diberi parameter `tag=<VLAN>`.

## 2. Segmentasi VLAN & Blok ID Per-Node (IPAM)
Setiap *hypervisor node* berada pada subnet manajemen yang sama, tetapi menggunakan **VLAN ID, subnet `/22` tamu, dan blok ID VM/CT terpisah**:

| Node | Management IP (`vmbr0`) | VLAN Tamu | Subnet Tamu (`/22`) | Gateway & DNS Tamu | Blok ID CT | Blok ID VM |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `pve-node-01` | `10.10.0.26/22` | `110` | `10.10.40.0/22` | `10.10.40.1` | `7001–7499` | `7500–7999` |
| `pve-node-02` | `10.10.0.28/22` | `111` | `10.10.44.0/22` | `10.10.44.1` | `8001–8499` | `8500–8999` |

- **Standar Antarmuka Tamu (`net0`):** Wajib mengaktifkan `firewall=1` dan mengarahkan `gw` serta `nameserver` ke alamat `.1` pada subnet VLAN masing-masing node.
- **Reservasi Template:** ID paling atas pada blok kontainer (`7499`, `8499`) dicadangkan untuk *base template* LXC.

## 3. Kebijakan Proxmox Firewall (`cluster.fw`)
- Mengaktifkan firewall di level *cluster* (`enable: 1`) tanpa aturan tambahan pada `host.fw`.
- **Inbound Rules:** Mengizinkan `TCP 6547` & `UDP 3052` (komunikasi agen UPS) serta membatasi akses Web UI (`TCP 8006`) hanya dari subnet Management dan VPN.

## 4. Shared Backup Storage (NFS)
- Menghubungkan *shared NFS storage* (`content: backup`) ke seluruh node setelah IP manajemen node di-whitelist pada server NFS, dengan kebijakan retensi `prune-backups: keep-last=14`.
