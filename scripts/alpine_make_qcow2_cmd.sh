#!/bin/sh

sudo ../alpine/alpine-make-vm-image/alpine-make-vm-image   --branch v3.21   --packages "cloud-init openrc zabbix-agent zabbix-agent-openrc python3 openssh"   --script-chroot   --image-format qcow2   --image-size 4G   --arch x86_64   --boot-mode UEFI   ../output/my-alpine-zabbix.qcow2   ./alpine_startup_services.sh
