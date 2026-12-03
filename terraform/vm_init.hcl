resource "libvirt_volume" "target_disk" {
  name   = "alpine-zabbix.qcow2"
  pool   = "default"
  format = "qcow2"
  size   = 20 * 1024 * 1024 * 1024 # 20 GB, at least the size of your image
}

resource "libvirt_domain" "pxe_vm" {
  name   = "alpine-zabbix-pxe"
  memory = 512
  vcpu   = 1

  # 🔑 Crucial: boot from network first, then disk
  boot_device {
    dev = ["network", "hd"]
  }

  disk {
    volume_id = libvirt_volume.target_disk.id
  }

  network_interface {
    bridge         = "virbr0"
    mac            = "52:54:00:aa:bb:cc" # optional: pin a MAC for DHCP reservations
  }

  # Optional: ensure the VM starts only after the PXE server is ready
  depends_on = [null_resource.pxe_server_ready]
}
