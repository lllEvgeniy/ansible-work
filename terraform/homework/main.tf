terraform {
  required_providers {
    yandex = {
      source  = "yandex-cloud/yandex"
      version = ">= 0.87.0"
    }
  }
  required_version = ">= 0.13"
}

data "yandex_vpc_subnet" "default_subnet" {
  name = "default-ru-central1-a"
}

resource "yandex_compute_disk" "extra_disks" {
  for_each = toset(var.extra_disk_names)
  
  name = "disk-${each.key}"
  type = var.extra_disk_type
  zone = var.zone
  size = var.extra_disk_size
}

resource "yandex_compute_instance" "web" {
  name = "web"
  
  zone = var.zone
  
  resources {
    cores  = var.vm_resources.cores
    memory = var.vm_resources.memory
  }

  boot_disk {
    initialize_params {
      image_id = var.image_id
    }
  }

  network_interface {
    subnet_id = data.yandex_vpc_subnet.default_subnet.id
    nat       = false
  }

  metadata = {
    ssh-keys = "ubuntu:${file("${pathexpand("~")}/.ssh/id_ed25519.pub")}"
  }

  allow_stopping_for_update = true
}

resource "yandex_compute_instance" "api" {
  name = "api"
  
  zone = var.zone
  
  resources {
    cores  = var.vm_resources.cores
    memory = var.vm_resources.memory
  }

  boot_disk {
    initialize_params {
      image_id = var.image_id
    }
  }

  dynamic "secondary_disk" {
    for_each = yandex_compute_disk.extra_disks
    content {
      disk_id = secondary_disk.value.id
    }
  }

  network_interface {
    subnet_id = data.yandex_vpc_subnet.default_subnet.id
    nat       = false
  }

  metadata = {
    ssh-keys = "ubuntu:${file("${pathexpand("~")}/.ssh/id_ed25519.pub")}"
  }

  allow_stopping_for_update = true
}

