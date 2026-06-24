###cloud vars

variable "service_account_key_path" {
  type        = string
  description = "Path to json"
}

variable "cloud_id" {
  type        = string
  description = "https://cloud.yandex.ru/docs/resource-manager/operations/cloud/get-id"
}

variable "folder_id" {
  type        = string
  description = "https://cloud.yandex.ru/docs/resource-manager/operations/folder/get-id"
}

variable "default_zone" {
  type        = string
  default     = "ru-central1-a"
  description = "https://cloud.yandex.ru/docs/overview/concepts/geo-scope"
}
variable "default_cidr" {
  type        = list(string)
  default     = ["10.0.1.0/24"]
  description = "https://cloud.yandex.ru/docs/vpc/operations/subnet-create"
}

variable "vpc_name" {
  type        = string
  default     = "develop"
  description = "VPC network&subnet name"
}

### TASK 2

variable "vm_image_family" {
  type        = string
  default     = "ubuntu-2204-lts"
  description = "Yandex Cloud image family for all virtual machines"
}
variable "vm_ssh_user" {
  type        = string
  default     = "ubuntu"
  description = "Default SSH user for Ubuntu images"
}

variable "web_vm_count" {
  type        = number
  default     = 2
  description = "Number of WEB"
}

variable "web_vm_platform_id" {
  type        = string
  default     = "standard-v1"
}

variable "web_vm_resources" {
  type = object({ cores=number, memory=number, core_fraction=number, disk_volume=number, disk_type=string })
  default = { cores=2, memory=1, core_fraction=5, disk_volume=10, disk_type="network-hdd" }
}

variable "db_vm_platform_id" {
  type        = string
  default     = "standard-v3"
}

variable "db_vm_core_fraction" {
  type        = number
  default     = 20
}

variable "db_vm_disk_type" {
  type        = string
  default     = "network-hdd"
}

variable "each_vm" {
  type = list(object({ vm_name=string, cpu=number, ram=number, disk_volume=number }))
  default = [
    { vm_name="main", cpu=2, ram=2,disk_volume=10},
    { vm_name="replica", cpu=2, ram=4,disk_volume = 20}
  ]
}

### TASK 3

variable "storage_vm_name" {
  type        = string
  default     = "storage"
}

variable "storage_disk_count" {
  type        = number
  default     = 3
}

variable "storage_disk_size" {
  type        = number
  default     = 1
}

variable "storage_disk_type" {
  type        = string
  default     = "network-hdd"
}

variable "storage_vm_platform_id" {
  type        = string
  default     = "standard-v1"
}

variable "storage_vm_resources" {
  type = object({ cores=number, memory=number, core_fraction=number, disk_volume=number, disk_type=string })
  default = { cores=2, memory=1, core_fraction=5, disk_volume=10, disk_type="network-hdd" }
}
