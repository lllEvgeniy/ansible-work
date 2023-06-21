terraform {
  required_version = ">= 0.13"
  
  backend "s3" {
    endpoints = {
      s3 = "https://storage.yandexcloud.net"
    }
    bucket = "b1glmnphnsku5u7ag1am-terraform"
    region = "ru-central1"
    key    = "state/terraform.tfstate"

    skip_region_validation      = true
    skip_credentials_validation = true
    skip_requesting_account_id  = true
    skip_s3_checksum            = true 
  }
}

module "tf-yc-instance" {
  source = "./modules/tf-yc-instance"
  name = "lesson-terraform-dm-vm"
  vm_size = {
    memory = 4
    cores  = 2
  }
  
  vm_names = ["front", "back", "db"]
}