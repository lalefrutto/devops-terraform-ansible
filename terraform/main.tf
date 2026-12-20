resource "libvirt_pool" "pool" {
  name = "tf-pool"
  type = "dir"

  target {
    path = var.pool_path
  }
}

resource "libvirt_volume" "base" {
  name   = "ubuntu-noble-base.qcow2"
  pool   = libvirt_pool.pool.name
  source = var.image_source
  format = "qcow2"
}

resource "libvirt_volume" "disk" {
  name           = "${var.vm_name}.qcow2"
  pool           = libvirt_pool.pool.name
  base_volume_id = libvirt_volume.base.id
  size           = var.disk_size_gb * 1024 * 1024 * 1024
}

resource "libvirt_cloudinit_disk" "init" {
  name = "${var.vm_name}-init.iso"
  pool = libvirt_pool.pool.name

  user_data = templatefile("${path.module}/templates/cloud-init.yaml.tftpl", {
    hostname = var.vm_name
    user     = var.ssh_user
    ssh_key  = trimspace(file(pathexpand(var.ssh_public_key_path)))
  })
}

resource "libvirt_domain" "vm" {
  name      = var.vm_name
  vcpu      = var.vcpu
  memory    = var.memory_mb
  cloudinit = libvirt_cloudinit_disk.init.id

  disk {
    volume_id = libvirt_volume.disk.id
  }

  network_interface {
    network_name   = "default"
    wait_for_lease = true
  }

  console {
    type        = "pty"
    target_type = "serial"
    target_port = "0"
  }
}

resource "local_file" "inventory" {
  filename        = "${path.module}/../ansible/inventory.ini"
  file_permission = "0644"

  content = templatefile("${path.module}/templates/inventory.ini.tftpl", {
    name = var.vm_name
    ip   = libvirt_domain.vm.network_interface[0].addresses[0]
    user = var.ssh_user
  })
}
