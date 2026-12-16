# 03. Integrasi UPS & PowerChute Network Shutdown (PCNS v5.2.0)

## Parameter & Instalasi
- **Installer:** `pcns520Linux_x64.tar.gz` (PCNS v5.2.0 + *bundled* OpenJDK 21.0.4 LTS)
- **Direktori & Port:** `/opt/APC/PowerChute` | `TCP 6547` (Web UI) & `UDP 3052` (UPS NMC)
- **Langkah:** Ekstrak di `/tmp`, jalankan `./install.sh`, hubungkan ke IP UPS NMC (`10.10.10.15`) hingga status **Communication Established**, lalu hapus arsip di `/tmp`.

## Troubleshooting
- **Single-Session Lock:** Jika muncul pesan *"Only one user is allowed at a time"* karena tab ditutup tanpa *Log Off*, jalankan `systemctl restart PowerChute` pada konsol host dan tunggu ~15 detik.
