variable "extra_disk_names" {
  description = "List of additional disks to attach to api VM"
  type        = list(string)
  default     = ["logs", "backup"]
}

variable "extra_disk_type" {
  description = "Type of additional disks (network-hdd or network-ssd)"
  type        = string
  default     = "network-hdd"

  validation {
    condition     = contains(["network-hdd", "network-ssd"], var.extra_disk_type)
    error_message = "extra_disk_type must be either 'network-hdd' or 'network-ssd'."
  }
}

variable "extra_disk_size" {
  description = "Size of additional disks in GB"
  type        = number
  default     = 20
}

variable "zone" {
  description = "Availability zone for resources"
  type        = string
  default     = "ru-central1-a"
}

variable "image_id" {
  description = "Image ID for VMs"
  type        = string
  default     = "fd845dr9j4h2aaq1m6ko"
}

variable "vm_resources" {
  description = "Resources configuration for VMs"
  type = object({
    cores  = number
    memory = number
  })
  default = {
    cores  = 2
    memory = 2
  }
}

