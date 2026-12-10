qm create 900   --name alpine-pxe-test   --memory 1024   --cores 2   --ostype l26   --bios seabios --net0 virtio,bridge=vmbr1   --virtio0 local-lvm:32   --boot order=net0   --vga std   --serial0 socket && qm start 900

