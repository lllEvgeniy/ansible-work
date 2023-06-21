variable "name" {
  description = "Name of VM"
  type        = string
  default     = "default-Name"
}

variable "vm_names" {
  type = list
  default = ["front"]
}

variable "boot_disk" {
  description = "ID of boot disk"
  type        = string
  default     = "fd845dr9j4h2aaq1m6ko"
}

variable "network_interface" {
  description = "ID of network interface"
  type        = string
  default     = "e2l1j5h8sk3g1ga45gog"
}


variable "vm_size" {
  description = "Configuration {cores, memory}"
  type = object({
    cores  = number
    memory = number
  })

  default = {
    cores = 2
    memory = 2
  }

  validation {
    condition = contains([
        { cores = 2, memory = 2 },
        { cores = 2, memory = 4 },
        { cores = 4, memory = 4 },
        { cores = 4, memory = 8 }], { cores = var.vm_size.cores, memory = var.vm_size.memory })
    error_message = "Acceptable options: 2×2, 2×4, 4×4, 4×8."
  }
}