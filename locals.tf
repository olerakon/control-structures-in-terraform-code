locals {
  ssh_public_key = file(pathexpand("~/.ssh/id_ed25519_netology_km.pub"))
  vm_metadata = {
    ssh-keys = "ubuntu:${local.ssh_public_key}"
  }
}