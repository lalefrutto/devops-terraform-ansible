variable "libvirt_uri" {
  description = "Адрес libvirt (локальный или qemu+ssh://user@host/system)"
  type        = string
  default     = "qemu:///system"
}

variable "vm_name" {
  description = "Имя виртуальной машины"
  type        = string
  default     = "web1"
}

variable "vcpu" {
  type    = number
  default = 1
}

variable "memory_mb" {
  type    = number
  default = 1024
}

variable "disk_size_gb" {
  type    = number
  default = 10
}

variable "image_source" {
  description = "Cloud-образ Ubuntu: URL или путь к уже скачанному файлу"
  type        = string
  default     = "https://cloud-images.ubuntu.com/noble/current/noble-server-cloudimg-amd64.img"
}

variable "pool_path" {
  description = "Каталог для пула хранения libvirt"
  type        = string
  default     = "/var/lib/libvirt/images/tf-pool"
}

variable "ssh_user" {
  description = "Пользователь, которого cloud-init создаст в ВМ"
  type        = string
  default     = "ubuntu"
}

variable "ssh_public_key_path" {
  description = "Публичный SSH-ключ, который попадёт в ВМ"
  type        = string
  default     = "~/.ssh/id_ed25519.pub"
}
