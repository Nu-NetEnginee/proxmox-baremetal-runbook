#!/usr/bin/env bash
# Sanitized Reference Script: Hardened Ubuntu 24.04 Cloud-Init Template
set -euo pipefail

VMID="9000"
VM_NAME="tpl-ubuntu-2404"
STORAGE="local-lvm"
BRIDGE="vmbr1"
VLAN_TAG="50"
IMAGE_URL="https://cloud-images.ubuntu.com/noble/current/noble-server-cloudimg-amd64.img"
IMAGE_FILE="/tmp/noble-server-cloudimg-amd64.img"

apt-get update && apt-get install -y libguestfs-tools wget
wget -qO "${IMAGE_FILE}" "${IMAGE_URL}"

# Kustomisasi offline: pasang qemu-guest-agent & reset machine-id
virt-customize -a "${IMAGE_FILE}" \
  --install qemu-guest-agent \
  --truncate /etc/machine-id

qm create "${VMID}" --name "${VM_NAME}" --memory 2048 --cores 2 --cpu host \
  --ostype l26 --net0 "virtio,bridge=${BRIDGE},tag=${VLAN_TAG},firewall=1" \
  --agent enabled=1,fstrim_cloned_disks=1

qm importdisk "${VMID}" "${IMAGE_FILE}" "${STORAGE}"
qm set "${VMID}" --scsihw virtio-scsi-single \
  --scsi0 "${STORAGE}:vm-${VMID}-disk-0,discard=on,iothread=1" \
  --ide2 "${STORAGE}:cloudinit" --boot order=scsi0 --serial0 socket --vga serial0

qm disk resize "${VMID}" scsi0 20G
qm template "${VMID}"
rm -f "${IMAGE_FILE}"
