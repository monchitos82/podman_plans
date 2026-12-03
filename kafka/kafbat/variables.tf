variable "volume_base_path" {
  description = "Base path for container volumes"
  type        = string
  default     = "/home/mon/.local/share/containers/storage/volumes"
}

variable "kafbat_ports" {
  description = "Ports to expose (host:container)"
  type        = map
  default     = {
    "28088" = "8080"
  }
}
