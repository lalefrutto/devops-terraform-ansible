output "vm_ip" {
  description = "IP-адрес ВМ в сети libvirt"
  value       = libvirt_domain.vm.network_interface[0].addresses[0]
}

output "ssh" {
  value = "ssh ${var.ssh_user}@${libvirt_domain.vm.network_interface[0].addresses[0]}"
}
