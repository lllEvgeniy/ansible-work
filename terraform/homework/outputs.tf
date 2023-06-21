output "web_instance_id" {
  description = "ID of web VM"
  value       = yandex_compute_instance.web.id
}

output "api_instance_id" {
  description = "ID of api VM"
  value       = yandex_compute_instance.api.id
}

output "extra_disks" {
  description = "IDs of additional disks"
  value = {
    for disk in yandex_compute_disk.extra_disks :
    disk.name => disk.id
  }
}

