terraform {
  required_providers {
    yandex = {
      source = "yandex-cloud/yandex"
      version = ">= 0.87.0"
    }
  }
  required_version = ">= 0.13"
}

# Зона доступности, где по умолчанию будут создаваться все ресурсы.
provider "yandex" {
  zone                   = "ru-central1-b"
  service_account_key_file = "authorized_key.json" 
  cloud_id               = "b1g3jddf4nv5e9okle7p"
  folder_id              = "b1glmnphnsku5u7ag1am"
}

resource "yandex_compute_instance" "vm-1" {
    for_each = toset(var.vm_names)
    name = "lesson-terraform-test-${each.key}"
    resources {
        cores  = var.vm_size.cores
        memory = var.vm_size.memory
    }

    scheduling_policy {
        preemptible = true
    }

    boot_disk {
        initialize_params {
            image_id = var.boot_disk
        }
    }

    network_interface {
        subnet_id = var.network_interface
        nat       = true
    }

    metadata = {
        ssh-keys = "ubuntu:${file("${pathexpand("~")}/.ssh/id_ed25519.pub")}"
    }
    
    allow_stopping_for_update = true
}