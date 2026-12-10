#!/bin/bash

####vmlinuz-virt requires 6.12.119-0-virt version

root_dir=$(realpath ..)

docker run --rm \
  -v "$(root_dir)/scripts/init_custom:/init_custom:ro" \
  -v "$(root_dir)/output:/output" \
root_dir  sh -c "
    apk add --no-cache mkinitfs wget busybox-extras linux-virt &&
    cp /boot/vmlinuz-virt /output
    cp /init_custom /usr/share/mkinitfs/initramfs-init &&
    chmod +x /usr/share/mkinitfs/initramfs-init &&
    mkdir -p /boot &&
    mkinitfs -k 6.12.119-0-virt -F 'base dhcp busybox https virtio qemu-img' -l &&
    cp /boot/initramfs-virt /output/initramfs-custom
  "
