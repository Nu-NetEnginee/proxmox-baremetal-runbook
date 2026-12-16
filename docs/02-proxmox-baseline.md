# 02. Instalasi & Baseline Proxmox VE 9 (`pve-node-01`)

## Penyesuaian Repositori Paket (Debian Trixie / DEB822)
- Nonaktifkan repositori enterprise berbayar (`pve-enterprise.sources` dan `ceph.sources`) dengan menambahkan parameter `Enabled: false`.
- Aktifkan repositori `pve-no-subscription.sources` yang mengarah ke mirror resmi Proxmox (`download.proxmox.com/debian/pve` suite `trixie`).
- Jalankan `apt update && apt install -y net-tools` untuk memasang utilitas jaringan yang dibutuhkan installer PCNS.
