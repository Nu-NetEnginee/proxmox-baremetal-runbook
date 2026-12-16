# 04. Panduan Pembuatan Template Cloud-Init & Provisioning VPS

Panduan langkah demi langkah membangun *base template* KVM berbasis **Ubuntu 24.04 LTS Cloud Image** secara bersih (*clean build*) dan melakukan *deployment* VPS pada segmen terisolasi.

## 1. Prasyarat Host Hypervisor
- Pastikan *storage pool* aktif (`pvesm status`, contoh: `local-lvm`).
- Pastikan *bridge* DMZ (`vmbr1` / VLAN 50) aktif sesuai `docs/05-security-isolation.md`.
- Instal utilitas *offline image* di host: `apt update && apt install -y libguestfs-tools wget`

## 2. Langkah Membangun Base Template (`VMID 9000`)
1. Unduh *cloud image* Ubuntu 24.04:
   `wget -O /tmp/noble-server-cloudimg-amd64.img https://cloud-images.ubuntu.com/noble/current/noble-server-cloudimg-amd64.img`
2. Pasang `qemu-guest-agent` & reset `machine-id`:
   `virt-customize -a /tmp/noble-server-cloudimg-amd64.img --install qemu-guest-agent --truncate /etc/machine-id`
3. Jalankan `scripts/build-cloudinit-template.sh` untuk membuat VM `9000`, impor disk ke `local-lvm`, pasang `cloudinit`, *resize* `20G`, lalu `qm template 9000`.

## 3. Langkah Provisioning (Clone) VPS Baru
1. *Clone* penuh dari template `9000` dan atur spesifikasi + Cloud-Init:
   `qm clone 9000 <NEW_VMID> --name "<VPS_HOSTNAME>" --full true`
   `qm set <NEW_VMID> --cores <VCPU> --memory <RAM_MB> --ciuser <USER> --sshkeys ~/.ssh/authorized_keys`
   `qm set <NEW_VMID> --ipconfig0 ip=172.16.50.<OCTET>/24,gw=172.16.50.1 && qm disk resize <NEW_VMID> scsi0 <DISK>G`
2. Atur **Options > Start/Shutdown Order** agar selaras dengan timer PCNS UPS, lalu jalankan `qm start <NEW_VMID>`.

## 4. Log Inventaris Alokasi VPS (`pve-node-01`)

| VMID | Hostname | OS | vCPU | RAM | Storage | Segmen | Peran | Status |
| :--- | :--- | :--- | :---: | :---: | :---: | :--- | :--- | :--- |
| `9000` | `tpl-ubuntu-2404` | Ubuntu 24.04 | 2 | 2 GB | 20 GB | VLAN 50 | Cloud-Init Base Template | Ready |
