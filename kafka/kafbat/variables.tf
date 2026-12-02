variable "volume_base_path" {
  description = "Base path for container volumes"
  type        = string
  default     = "/home/mon/.local/share/containers/storage/volumes"
}

variable "kafbat_container_port" {
  type    = number
  default = 8080
}

variable "kafbat_host_port" {
  type    = number
  default = 28088
}
