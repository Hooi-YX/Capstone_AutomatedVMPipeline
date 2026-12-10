#!/bin/bash
# usage: ./myscript [-1] [-2] [-3]

set -eu

source ../.env

# ---- defaults ----
VMLINUZ="../capstone_kernel_initramfs/vmlinuz-virt"
INITRAMFS="../capstone_kernel_initramfs/initramfs-virt"
CUSTOM_IMAGE="../output/my-alpine-zabbix.qcow2"

# ---- default ----
# syncs all relevant files

help(){
    cat <<EOF
usage: $(basename "$0")

  1        sync all
  2        sync bootable kernel, custom userspace
  3        sync custom vm image

EOF
    exit 0
}

sync_vmlinuz_initramfs(){
    scp $VMLINUZ $INITRAMFS $HOST_USER@$HOST_IP:/root/
}

sync_qcow2(){
    scp $CUSTOM_IMAGE $HOST_USER@$HOST_IP:/var/lib/vz/template/iso/
}

sync_all(){
    sync_vmlinuz_initramfs
    sync_qcow2
}

if [ $# -eq 0 ]; then
    help
fi

# ---- main ----
# verify ssh connectivity
if ! ssh -o BatchMode=yes -o ConnectTimeout=5 "$HOST_USER@$HOST_IP" exit; then
    echo "SSH connectivity failed"
    exit 1
fi

# ---- parse options ----
while getopts ":123" opt; do
    case "$opt" in
        1) sync_all; exit 0;;
        2) sync_vmlinuz_initramfs; exit 0;;
        3) sync_qcow2; exit 0;;
        \?) echo "error: unknown option" >&2; help >&2; exit 2 ;;
    esac
done





