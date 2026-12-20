# Terraform + Ansible

Terraform создаёт ВМ с Ubuntu 24.04 в libvirt/KVM, Ansible ставит в неё nginx с HTML-страницей.

## Terraform

Провайдер `dmacvicar/libvirt` 0.8.3, ресурсы в [terraform/main.tf](terraform/main.tf):

- **Пул** `tf-pool`: каталог для дисков.
- **Базовый образ**: cloud-образ Ubuntu 24.04.
- **Диск ВМ**: 10 ГБ поверх базового образа.
- **cloud-init**: пользователь `ubuntu` с SSH-ключом, вход по паролю выключен.
- **ВМ**: 1 vCPU, 1 ГБ RAM, сеть `default`.
- **inventory**: `ansible/inventory.ini` с IP созданной ВМ.

Параметры ВМ задаются в [terraform/variables.tf](terraform/variables.tf).

## Ansible

Плейбук [ansible/nginx.yml](ansible/nginx.yml) ждёт загрузки ВМ, ставит nginx и выкладывает страницу и конфиг сайта из шаблонов в [ansible/templates/](ansible/templates/).

## Запуск

Нужен Linux с KVM: `qemu-kvm`, `libvirt-daemon-system`, `genisoimage`, Terraform, Ansible и SSH-ключ `~/.ssh/id_ed25519.pub`.

```bash
cd terraform
terraform init
terraform apply

cd ../ansible
ansible-playbook nginx.yml

curl http://$(terraform -chdir=../terraform output -raw vm_ip)
```

Удалить ВМ: `terraform destroy`.
